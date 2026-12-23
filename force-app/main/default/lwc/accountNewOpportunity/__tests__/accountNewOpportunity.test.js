import { createElement } from "lwc";
import AccountNewOpportunity from "c/accountNewOpportunity";
import { getObjectInfo } from "lightning/uiObjectInfoApi";
import { getRecord } from "lightning/uiRecordApi";

jest.mock(
  "lightning/actions",
  () => ({ CloseActionScreenEvent: class extends CustomEvent {} }),
  { virtual: true }
);

const MASTER = "012000000000000AAA";
const STANDARD = "012000000000001AAA";
const PLUS = "012000000000002AAA";
const WOOCOMMERCE = "012000000000003AAA";
const ACCOUNT_ID = "001000000000001AAA";
const metadata = {
  defaultRecordTypeId: MASTER,
  recordTypeInfos: {
    [MASTER]: {
      name: "Master",
      recordTypeId: MASTER,
      available: true,
      master: true
    },
    [STANDARD]: {
      name: "Vendita Standard",
      recordTypeId: STANDARD,
      available: true,
      master: false
    },
    [PLUS]: {
      name: "Performance Plus",
      recordTypeId: PLUS,
      available: true,
      master: false
    }
  }
};
const flush = async () => {
  await Promise.resolve();
  await Promise.resolve();
};

async function mount(info = metadata) {
  const element = createElement("c-account-new-opportunity", {
    is: AccountNewOpportunity
  });
  element.recordId = ACCOUNT_ID;
  document.body.appendChild(element);
  getRecord.emit({ fields: { Name: { value: "Test Account" } } });
  getObjectInfo.emit(info);
  await flush();
  const selector = element.shadowRoot.querySelector("lightning-combobox");
  selector.setCustomValidity = jest.fn();
  selector.reportValidity = jest.fn();
  selector.focus = jest.fn();
  const form = element.shadowRoot.querySelector("lightning-record-edit-form");
  form.submit = jest.fn();
  const save = [
    ...element.shadowRoot.querySelectorAll("lightning-button")
  ].find((button) => button.label === "Salva");
  return { element, selector, form, save };
}

describe("c-account-new-opportunity record type selection", () => {
  it.each([PLUS, WOOCOMMERCE])(
    "shows Iniziativa cliente only for Vendita Standard, hiding it for %s",
    async (otherRecordType) => {
      const { element, selector } = await mount({
        ...metadata,
        recordTypeInfos: {
          ...metadata.recordTypeInfos,
          [WOOCOMMERCE]: {
            name: "WooCommerce",
            recordTypeId: WOOCOMMERCE,
            available: true,
            master: false
          }
        }
      });
      const checkbox = () =>
        [...element.shadowRoot.querySelectorAll("lightning-input-field")].find(
          (field) => field.fieldName === "Iniziativa_Cliente__c"
        );
      expect(checkbox()).toBeUndefined();
      selector.dispatchEvent(
        new CustomEvent("change", { detail: { value: STANDARD } })
      );
      await flush();
      expect(checkbox()).toBeDefined();
      expect(checkbox().required).toBeFalsy();
      selector.dispatchEvent(
        new CustomEvent("change", { detail: { value: otherRecordType } })
      );
      await flush();
      expect(checkbox()).toBeUndefined();
    }
  );

  it("saves the customer-initiative checkbox on a Vendita Standard opportunity", async () => {
    const { selector, form } = await mount();
    selector.dispatchEvent(
      new CustomEvent("change", { detail: { value: STANDARD } })
    );
    await flush();
    form.dispatchEvent(
      new CustomEvent("submit", {
        cancelable: true,
        detail: {
          fields: { Name: "Customer sale", Iniziativa_Cliente__c: true }
        }
      })
    );
    expect(form.submit).toHaveBeenCalledWith(
      expect.objectContaining({
        RecordTypeId: STANDARD,
        Iniziativa_Cliente__c: true
      })
    );
  });

  it("does not submit a stale checkbox value for other record types", async () => {
    const { selector, form } = await mount();
    selector.dispatchEvent(
      new CustomEvent("change", { detail: { value: STANDARD } })
    );
    await flush();
    selector.dispatchEvent(
      new CustomEvent("change", { detail: { value: PLUS } })
    );
    await flush();
    form.dispatchEvent(
      new CustomEvent("submit", {
        cancelable: true,
        detail: { fields: { Name: "Other sale", Iniziativa_Cliente__c: true } }
      })
    );
    expect(form.submit).toHaveBeenCalled();
    expect(form.submit.mock.calls[0][0]).not.toHaveProperty(
      "Iniziativa_Cliente__c"
    );
  });

  afterEach(() => {
    document.body.replaceChildren();
    jest.clearAllMocks();
  });

  it.each([MASTER, STANDARD])(
    "requires an explicit choice even when the default is %s",
    async (defaultRecordTypeId) => {
      const { selector, form, save } = await mount({
        ...metadata,
        defaultRecordTypeId
      });
      expect(selector.value).toBeUndefined();
      expect(form.recordTypeId).toBeUndefined();
      expect(selector.options.map((option) => option.value)).toEqual([
        STANDARD,
        PLUS
      ]);
      expect(save.disabled).toBe(false);
    }
  );

  it("shows the requested error and cancels Save without a choice", async () => {
    const { selector, form, save } = await mount();
    const click = new MouseEvent("click", { cancelable: true });
    save.dispatchEvent(click);
    expect(click.defaultPrevented).toBe(true);
    expect(selector.setCustomValidity).toHaveBeenCalledWith(
      "Seleziona un tipo record prima di salvare."
    );
    expect(selector.reportValidity).toHaveBeenCalled();
    expect(selector.focus).toHaveBeenCalled();
    expect(form.submit).not.toHaveBeenCalled();
  });

  it("also blocks form submission without a valid selectable record type", async () => {
    const { selector, form } = await mount();
    selector.dispatchEvent(
      new CustomEvent("change", { detail: { value: MASTER } })
    );
    form.dispatchEvent(
      new CustomEvent("submit", {
        cancelable: true,
        detail: { fields: { Name: "Test" } }
      })
    );
    expect(form.submit).not.toHaveBeenCalled();
    expect(selector.setCustomValidity).toHaveBeenLastCalledWith(
      "Seleziona un tipo record prima di salvare."
    );
  });

  it("clears the error after a valid choice and submits that type with the Account", async () => {
    const { selector, form, save } = await mount();
    save.click();
    selector.dispatchEvent(
      new CustomEvent("change", { detail: { value: STANDARD } })
    );
    await flush();
    expect(selector.setCustomValidity).toHaveBeenLastCalledWith("");
    form.dispatchEvent(
      new CustomEvent("submit", {
        cancelable: true,
        detail: { fields: { Name: "Test" } }
      })
    );
    expect(form.submit).toHaveBeenCalledWith(
      expect.objectContaining({
        Name: "Test",
        AccountId: ACCOUNT_ID,
        RecordTypeId: STANDARD,
        StageName: "Qualificato",
        Tipo_Opportunita__c: "Vendita da tutor"
      })
    );
  });

  it("lets the user choose explicitly when only one custom type is available", async () => {
    const { selector } = await mount({
      ...metadata,
      recordTypeInfos: {
        [MASTER]: metadata.recordTypeInfos[MASTER],
        [STANDARD]: metadata.recordTypeInfos[STANDARD]
      }
    });
    expect(selector.value).toBeUndefined();
    expect(selector.options).toHaveLength(1);
  });
});
