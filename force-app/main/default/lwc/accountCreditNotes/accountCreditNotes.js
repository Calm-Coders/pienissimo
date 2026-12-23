import { api, LightningElement } from "lwc";
import currency from "@salesforce/i18n/currency";
import getCreditNotes from "@salesforce/apex/AccountCreditNotesController.getCreditNotes";

const COLUMNS = [
  {
    label: "Nota di credito",
    fieldName: "noteUrl",
    type: "url",
    typeAttributes: { label: { fieldName: "name" } }
  },
  {
    label: "Ordine di origine",
    fieldName: "orderUrl",
    type: "url",
    typeAttributes: { label: { fieldName: "orderNumber" } }
  },
  { label: "Stato", fieldName: "status", type: "text" },
  {
    label: "Totale",
    fieldName: "total",
    type: "currency",
    typeAttributes: { currencyCode: currency }
  },
  {
    label: "Data creazione",
    fieldName: "createdDate",
    type: "date",
    typeAttributes: { day: "2-digit", month: "2-digit", year: "numeric" }
  }
];

export default class AccountCreditNotes extends LightningElement {
  _recordId;
  _requestId = 0;
  rows = [];
  columns = COLUMNS;
  isLoading = false;
  hasMore = false;
  errorMessage;

  @api
  get recordId() {
    return this._recordId;
  }

  set recordId(value) {
    if (value !== this._recordId) {
      this._recordId = value;
      if (this.isConnected) {
        this.loadNotes();
      }
    }
  }

  connectedCallback() {
    this.loadNotes();
  }

  disconnectedCallback() {
    // Ignore responses that arrive after navigation to another record.
    this._requestId += 1;
  }

  get title() {
    return `Note di Credito (${this.rows.length}${this.hasMore ? "+" : ""})`;
  }

  get hasRows() {
    return this.rows.length > 0;
  }

  get showEmpty() {
    return !this.isLoading && !this.errorMessage && !this.hasRows;
  }

  handleRefresh() {
    this.loadNotes();
  }

  handleLoadMore() {
    if (!this.isLoading && this.hasMore) {
      this.loadNotes(true);
    }
  }

  async loadNotes(append = false) {
    const requestId = ++this._requestId;
    const lastRow = append ? this.rows[this.rows.length - 1] : null;
    if (!append) {
      this.rows = [];
      this.hasMore = false;
    }
    this.errorMessage = undefined;
    this.isLoading = false;
    if (!this.recordId) {
      return;
    }
    this.isLoading = true;
    try {
      const page = await getCreditNotes({
        accountId: this.recordId,
        beforeCreatedDate: lastRow?.createdDate || null,
        beforeId: lastRow?.id || null
      });
      if (requestId !== this._requestId) {
        return;
      }
      const rows = page.records.map((note) => ({
        id: note.Id,
        name: note.Name,
        noteUrl: `/lightning/r/Nota_Credito__c/${note.Id}/view`,
        orderUrl: `/lightning/r/Order/${note.Ordine__c}/view`,
        orderNumber: note.Ordine__r?.OrderNumber || "",
        status: note.Stato__c,
        total: note.Totale__c,
        createdDate: note.CreatedDate
      }));
      this.rows = append ? [...this.rows, ...rows] : rows;
      this.hasMore = page.hasMore;
    } catch (error) {
      if (requestId === this._requestId) {
        this.errorMessage =
          error?.body?.message ||
          error?.message ||
          "Impossibile caricare le note di credito. Riprova con Aggiorna.";
      }
    } finally {
      if (requestId === this._requestId) {
        this.isLoading = false;
      }
    }
  }
}
