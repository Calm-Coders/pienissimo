public without sharing class MexalSearchCalloutService {
  private static final String DEFAULT_NAMED_CREDENTIAL = 'Mexal';
  private static final String COORDINATE_GESTIONALE_HEADER = 'Coordinate-Gestionale';
  private static final String CONTENT_TYPE_JSON = 'application/json';
  private static final String MEXAL_COMPANY = 'PIE';
  // Mexal keeps documents in one archive per accounting year: a backfill of a
  // prior year's invoices sets it, everything else uses the current year.
  public static Integer accountingYear;
  // The year the last read-only search was finally sent with. When
  // accountingYear is not set and Mexal has not opened the current year yet
  // (error 6001, "Data 01/01/yyyy non gestita"), the search is repeated once
  // with the previous year, so the nightly syncs keep working across New Year.
  public static Integer lastAccountingYearUsed;
  // For checks only: makes the "current year" a given one. Null in production.
  public static Integer currentYearOverride;
  private static final String CUSTOMER_SEARCH_ACTION = 'Mexal_Clienti_Ricerca';
  private static final String ARTICLE_SEARCH_ACTION = 'Mexal_Articoli_Ricerca';
  private static final String MOVEMENT_SEARCH_ACTION = 'Mexal_Movimenti_Magazzino_Ricerca';
  private static final String MOVEMENT_DETAIL_ACTION = 'Mexal_Movimenti_Magazzino_Dettaglio';
  private static final String SCADENZARIO_SEARCH_ACTION = 'Mexal_Scadenzario_Ricerca';
  private static final String CUSTOMER_CREATE_ACTION = 'Mexal_Clienti_Creazione';
  private static final String CUSTOMER_UPDATE_ACTION = 'Mexal_Clienti_Modifica';
  private static final String ORDER_CREATE_ACTION = 'Mexal_Ordini_Creazione';
  private static final String ORDER_DETAIL_ACTION = 'Mexal_Ordini_Dettaglio';
  private static final String CUSTOMER_DETAIL_ACTION = 'Mexal_Clienti_Dettaglio';
  private static final String ORDER_DETAIL_FIELDS = 'sigla,serie,numero,id_riga,tp_riga,codice_articolo,quantita';
  private static final String SHIPPING_ADDRESS_CREATE_ACTION = 'Mexal_Indirizzi_Spedizione_Creazione';
  private static final String CUSTOMER_SEARCH_FIELDS = 'codice,cod_alternativo,cod_paese,codice_fiscale,partita_iva,ragione_sociale,indirizzo,cap,localita,provincia,telefono,fax,email,pec,codice_sdi,cod_agente,tp_nazionalita,cod_listino,valuta,gest_fatt_el,cod_cat_sta';
  private static final String ARTICLE_SEARCH_FIELDS = 'codice,nr_record,tipologia,descrizione,descr_estesa,descrizione_agg,descr_completa,cod_alternativo,alq_iva,um_principale,dt_creazione,dt_mod,dt_mod_sistema,gest_precanc,gest_annullato,prz_listino,gest_attiva,data_ult_mod,cod_natura,cod_grp_merc,sigla_cat_sta,nr_cat_sta';
  private static final Set<String> READ_ONLY_ACTIONS = new Set<String>{
    CUSTOMER_SEARCH_ACTION,
    ARTICLE_SEARCH_ACTION,
    MOVEMENT_SEARCH_ACTION,
    MOVEMENT_DETAIL_ACTION,
    SCADENZARIO_SEARCH_ACTION
  };
  private static final Set<String> WRITE_ACTIONS = new Set<String>{
    CUSTOMER_CREATE_ACTION,
    CUSTOMER_UPDATE_ACTION,
    ORDER_CREATE_ACTION,
    SHIPPING_ADDRESS_CREATE_ACTION
  };

  // UAT testing (2026-10-06): true lets a sandbox create Mexal customers.
  private static final Boolean ALLOW_CREATION_IN_SANDBOX = true;

  private static final Boolean IS_SANDBOX = [
    SELECT IsSandbox
    FROM Organization
    LIMIT 1
  ]
  .IsSandbox;

  public class Result {
    @AuraEnabled
    public Boolean success;
    @AuraEnabled
    public Integer statusCode;
    @AuraEnabled
    public String body;
    @AuraEnabled
    public List<String> responseHeaders;
    @AuraEnabled
    public List<Integration_Log__c> integrationLogs;

    public Result() {
      success = false;
      responseHeaders = new List<String>();
      integrationLogs = new List<Integration_Log__c>();
    }
  }

  public class MexalSearchCalloutException extends Exception {
  }

  public static Result search(String actionName, Object requestBody) {
    return sendReadOnly(actionName, requestBody, true);
  }

  public static Result createCustomer(Object requestBody) {
    preventCreationInSandbox('cliente');
    return sendWrite(CUSTOMER_CREATE_ACTION, requestBody, true);
  }

  // Allowed in sandbox: MexalOrderSendService sends sandbox orders on serie 10,
  // the test lane agreed with Kreosoft.
  public static Result createOrder(Object requestBody) {
    return sendWrite(ORDER_CREATE_ACTION, requestBody, true);
  }

  public static Result createShippingAddress(Object requestBody) {
    return sendWrite(SHIPPING_ADDRESS_CREATE_ACTION, requestBody, true);
  }

  public static Result getMovementDetail(
    String sigla,
    Integer serie,
    Integer numero,
    String customerCode
  ) {
    return getMovementDetail(sigla, serie, numero, customerCode, true);
  }

  // insertLog false lets a caller chain several detail callouts in one
  // transaction and save the logs once, after the last callout.
  public static Result getMovementDetail(
    String sigla,
    Integer serie,
    Integer numero,
    String customerCode,
    Boolean insertLog
  ) {
    validateMovementDetailKey(sigla, serie, numero, customerCode);

    Integration_Configuration2__c config = resolveConfiguration(
      MOVEMENT_DETAIL_ACTION
    );
    validateMovementDetailConfiguration(MOVEMENT_DETAIL_ACTION, config);
    config.Endpoint_Path__c = replacePathParam(
      config.Endpoint_Path__c,
      'sigla',
      sigla.trim()
    );
    config.Endpoint_Path__c = replacePathParam(
      config.Endpoint_Path__c,
      'serie',
      String.valueOf(serie)
    );
    config.Endpoint_Path__c = replacePathParam(
      config.Endpoint_Path__c,
      'numero',
      String.valueOf(numero)
    );
    config.Endpoint_Path__c = replacePathParam(
      config.Endpoint_Path__c,
      'cod_conto',
      customerCode.trim()
    );
    return send(MOVEMENT_DETAIL_ACTION, config, null, insertLog);
  }

  public static Result getOrderDetail(
    String sigla,
    Integer serie,
    Integer numero
  ) {
    if (String.isBlank(sigla) || serie == null || numero == null) {
      throw new MexalSearchCalloutException(
        'Chiave documento ordine cliente Mexal incompleta.'
      );
    }

    Integration_Configuration2__c config = resolveConfiguration(
      ORDER_DETAIL_ACTION
    );
    validateOrderDetailConfiguration(ORDER_DETAIL_ACTION, config);
    config.Endpoint_Path__c = replacePathParam(
      config.Endpoint_Path__c,
      'sigla',
      sigla.trim()
    );
    config.Endpoint_Path__c = replacePathParam(
      config.Endpoint_Path__c,
      'serie',
      String.valueOf(serie)
    );
    config.Endpoint_Path__c = replacePathParam(
      config.Endpoint_Path__c,
      'numero',
      String.valueOf(numero)
    );
    return send(ORDER_DETAIL_ACTION, config, null, true);
  }

  // Read-only GET of one customer record (/clienti/{codice}). The SEPA mandate
  // fields are repeated fields, which clienti/ricerca rejects ("Campi non
  // validi"), so they can only be read here. It reuses the resource path and
  // named credential of Mexal_Clienti_Modifica but always sends GET, never a
  // body. insertLog false lets a caller chain reads and skip per-call logs.
  public static Result getCustomerDetail(
    String customerCode,
    Boolean insertLog
  ) {
    if (String.isBlank(customerCode)) {
      throw new MexalSearchCalloutException(
        'Il codice cliente Mexal e obbligatorio.'
      );
    }

    Integration_Configuration2__c config = resolveConfiguration(
      CUSTOMER_UPDATE_ACTION
    );
    if (config == null || String.isBlank(config.Endpoint_Path__c)) {
      throw new MexalSearchCalloutException(
        'Configurazione Mexal non trovata per azione: ' + CUSTOMER_UPDATE_ACTION
      );
    }
    String path = pathWithoutQueryString(config.Endpoint_Path__c);
    if (!path.endsWith('/clienti/{codice}')) {
      throw new MexalSearchCalloutException(
        'Endpoint dettaglio cliente Mexal non consentito.'
      );
    }
    config.Endpoint_Path__c = replacePathParam(
      path,
      'codice',
      EncodingUtil.urlEncode(customerCode.trim(), 'UTF-8')
    );
    config.HTTP_Method__c = 'GET';
    return send(CUSTOMER_DETAIL_ACTION, config, null, insertLog == true);
  }

  public static Result updateCustomer(String customerCode, Object requestBody) {
    if (String.isBlank(customerCode)) {
      throw new MexalSearchCalloutException(
        'Codice cliente Mexal obbligatorio per modifica cliente.'
      );
    }

    Integration_Configuration2__c config = resolveConfiguration(
      CUSTOMER_UPDATE_ACTION
    );
    validateWriteConfiguration(CUSTOMER_UPDATE_ACTION, config);
    config.Endpoint_Path__c = replacePathParam(
      config.Endpoint_Path__c,
      'codice',
      customerCode.trim()
    );
    return send(CUSTOMER_UPDATE_ACTION, config, requestBody, true);
  }

  public static Result sendReadOnly(
    String actionName,
    Object requestBody,
    Boolean insertLog
  ) {
    validateReadOnlyAction(actionName);

    Integration_Configuration2__c config = resolveConfiguration(actionName);
    validateReadOnlyConfiguration(actionName, config);

    String requestJson = requestBody == null
      ? '{}'
      : JSON.serialize(requestBody);
    Boolean automaticYear = accountingYear == null;
    Integer year = effectiveYear();
    HttpRequest request = buildRequest(actionName, config, requestJson, year);
    Integration_Log__c logRow = buildLog(actionName, request, requestJson);
    Result result = new Result();

    try {
      Long sentAt = DateTime.now().getTime();
      HttpResponse response = new Http().send(request);
      if (automaticYear && isYearNotManaged(response)) {
        // The new accounting year is not open in Mexal yet: ask the previous one.
        year = year - 1;
        request = buildRequest(actionName, config, requestJson, year);
        logRow = buildLog(actionName, request, requestJson);
        response = new Http().send(request);
      }
      Long receivedAt = DateTime.now().getTime();

      result.statusCode = response.getStatusCode();
      result.body = response.getBody();
      result.success = !isErrorStatusCode(result.statusCode);

      logRow.Response_State__c = String.valueOf(result.statusCode);
      logRow.Is_Error__c = !result.success;
      logRow.Response_Body__c = abbreviate(
        buildElapsedTime(sentAt, receivedAt) + '************' + result.body
      );
    } catch (Exception error) {
      logRow.Is_Error__c = true;
      logRow.Exception_Message__c = abbreviate(
        error.getTypeName() + '\n' + error.getMessage()
      );
      logRow.Exception_StackTrace__c = abbreviate(error.getStackTraceString());
    }

    lastAccountingYearUsed = year;
    saveLog(logRow, result, insertLog);
    return result;
  }

  // The accounting year a search uses when none is set explicitly.
  public static Integer currentYear() {
    return currentYearOverride != null
      ? currentYearOverride
      : Date.today().year();
  }

  private static Integer effectiveYear() {
    return accountingYear != null ? accountingYear : currentYear();
  }

  // 400 "6001 - errore gestionale [Non e' possibile aprire l'azienda ...
  // Data 01/01/yyyy non gestita]": the accounting year is not open in Mexal.
  private static Boolean isYearNotManaged(HttpResponse response) {
    if (response == null || response.getStatusCode() != 400) {
      return false;
    }
    String body = response.getBody();
    return body != null &&
      body.contains('6001') &&
      body.toLowerCase().contains('non gestita');
  }

  private static void preventCreationInSandbox(String recordType) {
    if (
      IS_SANDBOX &&
      ALLOW_CREATION_IN_SANDBOX != true &&
      !Test.isRunningTest()
    ) {
      throw new MexalSearchCalloutException(
        'Creazione ' + recordType + ' Mexal non consentita in sandbox.'
      );
    }
  }

  public static Result sendWrite(
    String actionName,
    Object requestBody,
    Boolean insertLog
  ) {
    validateWriteAction(actionName);

    Integration_Configuration2__c config = resolveConfiguration(actionName);
    validateWriteConfiguration(actionName, config);

    return send(actionName, config, requestBody, insertLog);
  }

  private static Result send(
    String actionName,
    Integration_Configuration2__c config,
    Object requestBody,
    Boolean insertLog
  ) {
    String requestJson = requestBody == null
      ? '{}'
      : JSON.serialize(requestBody);
    HttpRequest request = buildRequest(actionName, config, requestJson);
    Integration_Log__c logRow = buildLog(actionName, request, requestJson);
    Result result = new Result();

    try {
      Long sentAt = DateTime.now().getTime();
      HttpResponse response = new Http().send(request);
      Long receivedAt = DateTime.now().getTime();

      result.statusCode = response.getStatusCode();
      result.body = response.getBody();
      result.responseHeaders = collectResponseHeaders(response);
      result.success = !isErrorStatusCode(result.statusCode);

      logRow.Response_State__c = String.valueOf(result.statusCode);
      logRow.Is_Error__c = !result.success;
      logRow.Response_Body__c = abbreviate(
        buildElapsedTime(sentAt, receivedAt) +
          '************HEADERS: ' +
          String.join(result.responseHeaders, '\n') +
          '************BODY: ' +
          result.body
      );
    } catch (Exception error) {
      logRow.Is_Error__c = true;
      logRow.Exception_Message__c = abbreviate(
        error.getTypeName() + '\n' + error.getMessage()
      );
      logRow.Exception_StackTrace__c = abbreviate(error.getStackTraceString());
    }

    saveLog(logRow, result, insertLog);
    return result;
  }

  private static Integration_Configuration2__c resolveConfiguration(
    String actionName
  ) {
    List<Integration_Configuration2__c> configs = [
      SELECT
        Azione__c,
        Content_Type_JSON__c,
        Endpoint_Path__c,
        HTTP_Method__c,
        Name,
        Named_Credential_Prod__c,
        Named_Credential_Sandbox__c,
        Timeout__c
      FROM Integration_Configuration2__c
      WHERE Azione__c = :actionName
      ORDER BY Name
      LIMIT 1
    ];

    return configs.isEmpty() ? null : configs[0];
  }

  private static void validateReadOnlyAction(String actionName) {
    if (!READ_ONLY_ACTIONS.contains(actionName)) {
      throw new MexalSearchCalloutException(
        'Azione Mexal non consentita in modalita sola lettura: ' + actionName
      );
    }
  }

  private static void validateWriteAction(String actionName) {
    if (!WRITE_ACTIONS.contains(actionName)) {
      throw new MexalSearchCalloutException(
        'Azione Mexal non consentita in modalita scrittura: ' + actionName
      );
    }
  }

  private static void validateReadOnlyConfiguration(
    String actionName,
    Integration_Configuration2__c config
  ) {
    if (config == null) {
      throw new MexalSearchCalloutException(
        'Configurazione Mexal non trovata per azione: ' + actionName
      );
    }
    if (String.isBlank(config.Endpoint_Path__c)) {
      throw new MexalSearchCalloutException(
        'Endpoint Path obbligatorio per azione Mexal: ' + actionName
      );
    }
    if (!pathWithoutQueryString(config.Endpoint_Path__c).endsWith('/ricerca')) {
      throw new MexalSearchCalloutException(
        'Sono consentiti solo endpoint Mexal /ricerca.'
      );
    }
    if (getHttpMethod(config) != 'POST') {
      throw new MexalSearchCalloutException(
        'Le ricerche Mexal devono usare HTTP POST.'
      );
    }
  }

  private static void validateMovementDetailKey(
    String sigla,
    Integer serie,
    Integer numero,
    String customerCode
  ) {
    if (
      String.isBlank(sigla) ||
      serie == null ||
      numero == null ||
      String.isBlank(customerCode)
    ) {
      throw new MexalSearchCalloutException(
        'Chiave documento movimenti magazzino Mexal incompleta.'
      );
    }
  }

  private static void validateOrderDetailConfiguration(
    String actionName,
    Integration_Configuration2__c config
  ) {
    if (config == null) {
      throw new MexalSearchCalloutException(
        'Configurazione Mexal non trovata per azione: ' + actionName
      );
    }
    if (String.isBlank(config.Endpoint_Path__c)) {
      throw new MexalSearchCalloutException(
        'Endpoint Path obbligatorio per azione Mexal: ' + actionName
      );
    }
    String path = pathWithoutQueryString(config.Endpoint_Path__c);
    if (
      !path.startsWith('/webapi/risorse/documenti/ordini-clienti/') ||
      path.endsWith('/ricerca')
    ) {
      throw new MexalSearchCalloutException(
        'Endpoint dettaglio ordine cliente Mexal non consentito.'
      );
    }
    if (getHttpMethod(config) != 'GET') {
      throw new MexalSearchCalloutException(
        'Il dettaglio ordine cliente Mexal deve usare HTTP GET.'
      );
    }
  }

  private static void validateMovementDetailConfiguration(
    String actionName,
    Integration_Configuration2__c config
  ) {
    if (config == null) {
      throw new MexalSearchCalloutException(
        'Configurazione Mexal non trovata per azione: ' + actionName
      );
    }
    if (String.isBlank(config.Endpoint_Path__c)) {
      throw new MexalSearchCalloutException(
        'Endpoint Path obbligatorio per azione Mexal: ' + actionName
      );
    }
    if (
      !pathWithoutQueryString(config.Endpoint_Path__c)
        .startsWith('/webapi/risorse/documenti/movimenti-magazzino/')
    ) {
      throw new MexalSearchCalloutException(
        'Endpoint dettaglio movimenti magazzino Mexal non consentito.'
      );
    }
    if (pathWithoutQueryString(config.Endpoint_Path__c).endsWith('/ricerca')) {
      throw new MexalSearchCalloutException(
        'Il dettaglio movimenti magazzino Mexal non deve usare /ricerca.'
      );
    }
    if (getHttpMethod(config) != 'GET') {
      throw new MexalSearchCalloutException(
        'Il dettaglio movimenti magazzino Mexal deve usare HTTP GET.'
      );
    }
  }

  private static void validateWriteConfiguration(
    String actionName,
    Integration_Configuration2__c config
  ) {
    if (config == null) {
      throw new MexalSearchCalloutException(
        'Configurazione Mexal non trovata per azione: ' + actionName
      );
    }
    if (String.isBlank(config.Endpoint_Path__c)) {
      throw new MexalSearchCalloutException(
        'Endpoint Path obbligatorio per azione Mexal: ' + actionName
      );
    }
    if (pathWithoutQueryString(config.Endpoint_Path__c).endsWith('/ricerca')) {
      throw new MexalSearchCalloutException(
        'Gli endpoint Mexal /ricerca non sono consentiti in scrittura.'
      );
    }
    if (
      actionName == CUSTOMER_CREATE_ACTION &&
      getHttpMethod(config) != 'POST'
    ) {
      throw new MexalSearchCalloutException(
        'La creazione cliente Mexal deve usare HTTP POST.'
      );
    }
    if (
      actionName == CUSTOMER_UPDATE_ACTION &&
      getHttpMethod(config) != 'PUT'
    ) {
      throw new MexalSearchCalloutException(
        'La modifica cliente Mexal deve usare HTTP PUT.'
      );
    }
    if (actionName == ORDER_CREATE_ACTION && getHttpMethod(config) != 'POST') {
      throw new MexalSearchCalloutException(
        'La creazione ordine Mexal deve usare HTTP POST.'
      );
    }
    if (
      actionName == SHIPPING_ADDRESS_CREATE_ACTION &&
      getHttpMethod(config) != 'POST'
    ) {
      throw new MexalSearchCalloutException(
        'La creazione indirizzo di spedizione Mexal deve usare HTTP POST.'
      );
    }
  }

  private static HttpRequest buildRequest(
    String actionName,
    Integration_Configuration2__c config,
    String requestJson
  ) {
    return buildRequest(actionName, config, requestJson, effectiveYear());
  }

  private static HttpRequest buildRequest(
    String actionName,
    Integration_Configuration2__c config,
    String requestJson,
    Integer year
  ) {
    HttpRequest request = new HttpRequest();
    String httpMethod = getHttpMethod(config);
    request.setEndpoint(buildEndpoint(actionName, config));
    request.setMethod(httpMethod);
    request.setTimeout(getTimeout(config));
    request.setHeader('Content-Type', CONTENT_TYPE_JSON);
    request.setHeader(
      COORDINATE_GESTIONALE_HEADER,
      'Azienda=' + MEXAL_COMPANY + ' Anno=' + String.valueOf(year)
    );
    if (httpMethod != 'GET') {
      request.setBody(requestJson);
    }
    return request;
  }

  private static String buildEndpoint(
    String actionName,
    Integration_Configuration2__c config
  ) {
    String namedCredential = IS_SANDBOX
      ? config.Named_Credential_Sandbox__c
      : config.Named_Credential_Prod__c;

    if (String.isBlank(namedCredential)) {
      namedCredential = DEFAULT_NAMED_CREDENTIAL;
    }

    return 'callout:' +
      namedCredential +
      appendActionQueryParameters(actionName, config.Endpoint_Path__c);
  }

  private static String appendActionQueryParameters(
    String actionName,
    String endpointPath
  ) {
    if (endpointPath.contains('fields=')) {
      return endpointPath;
    }

    String fields = null;
    if (actionName == CUSTOMER_SEARCH_ACTION) {
      fields = CUSTOMER_SEARCH_FIELDS;
    } else if (actionName == ARTICLE_SEARCH_ACTION) {
      fields = ARTICLE_SEARCH_FIELDS;
    } else if (actionName == ORDER_DETAIL_ACTION) {
      fields = ORDER_DETAIL_FIELDS;
    }

    if (String.isBlank(fields)) {
      return endpointPath;
    }

    return endpointPath +
      (endpointPath.contains('?') ? '&' : '?') +
      'fields=' +
      fields;
  }

  private static String pathWithoutQueryString(String endpointPath) {
    Integer queryIndex = endpointPath.indexOf('?');
    return queryIndex < 0
      ? endpointPath
      : endpointPath.substring(0, queryIndex);
  }

  private static String replacePathParam(
    String endpointPath,
    String paramName,
    String paramValue
  ) {
    if (String.isBlank(endpointPath)) {
      return endpointPath;
    }

    return endpointPath.replace(
      '{' + paramName + '}',
      EncodingUtil.urlEncode(paramValue, 'UTF-8').replace('+', '%20')
    );
  }

  private static String getHttpMethod(Integration_Configuration2__c config) {
    return String.isBlank(config.HTTP_Method__c)
      ? null
      : config.HTTP_Method__c.trim().toUpperCase();
  }

  private static Integer getTimeout(Integration_Configuration2__c config) {
    return config.Timeout__c == null ? 120000 : config.Timeout__c.intValue();
  }

  private static Integration_Log__c buildLog(
    String actionName,
    HttpRequest request,
    String requestJson
  ) {
    return new Integration_Log__c(
      Flow_Name__c = actionName,
      Inbound_Outbound__c = 'Outbound',
      Request_Body__c = abbreviate(requestJson),
      Request_Endpoint__c = abbreviate(request.getEndpoint()),
      Request_Headers__c = abbreviate(
        'Content-Type=' +
          CONTENT_TYPE_JSON +
          '\n' +
          COORDINATE_GESTIONALE_HEADER +
          '=' +
          request.getHeader(COORDINATE_GESTIONALE_HEADER) +
          '\nAuthorization=<managed by Named Credential>'
      )
    );
  }

  private static Boolean isErrorStatusCode(Integer statusCode) {
    return statusCode == null || statusCode < 200 || statusCode >= 300;
  }

  private static List<String> collectResponseHeaders(HttpResponse response) {
    List<String> headers = new List<String>();
    for (String headerName : response.getHeaderKeys()) {
      headers.add(headerName + '=' + response.getHeader(headerName));
    }
    headers.sort();
    return headers;
  }

  private static void saveLog(
    Integration_Log__c logRow,
    Result result,
    Boolean insertLog
  ) {
    if (insertLog) {
      insert logRow;
    }
    result.integrationLogs.add(logRow);
  }

  private static String buildElapsedTime(Long sentAt, Long receivedAt) {
    return 'Timestamp invio richiesta: ' +
      String.valueOf(sentAt) +
      ' ; Timestamp ricezione risposta: ' +
      String.valueOf(receivedAt) +
      ' ; ELAPSED TIME: ' +
      String.valueOf(receivedAt - sentAt) +
      ' ms .';
  }

  private static String abbreviate(String value) {
    return value == null ? null : value.abbreviate(131072);
  }
}
