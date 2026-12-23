import { createElement } from "lwc";
import AccountCreditNotes from "c/accountCreditNotes";
import getCreditNotes from "@salesforce/apex/AccountCreditNotesController.getCreditNotes";

jest.mock(
  "@salesforce/apex/AccountCreditNotesController.getCreditNotes",
  () => ({ default: jest.fn() }),
  { virtual: true }
);

const ACCOUNT_ID = "001000000000001AAA";
const NOTE = {
  Id: "a0D000000000001AAA",
  Name: "NC-000001",
  Ordine__c: "801000000000001AAA",
  Ordine__r: { OrderNumber: "00000001" },
  Stato__c: "Bozza",
  Totale__c: 125,
  CreatedDate: "2026-12-23T10:00:00.000Z"
};
const flush = async () => {
  await Promise.resolve();
  await Promise.resolve();
  await Promise.resolve();
};

async function mount(recordId = ACCOUNT_ID) {
  const element = createElement("c-account-credit-notes", {
    is: AccountCreditNotes
  });
  element.recordId = recordId;
  document.body.appendChild(element);
  await flush();
  return element;
}

describe("c-account-credit-notes", () => {
  beforeEach(() => {
    getCreditNotes.mockResolvedValue({ records: [NOTE], hasMore: false });
  });

  afterEach(() => {
    document.body.replaceChildren();
    jest.resetAllMocks();
  });

  it("loads the current Account and links each note to its originating order", async () => {
    const element = await mount();
    expect(getCreditNotes).toHaveBeenCalledWith({
      accountId: ACCOUNT_ID,
      beforeCreatedDate: null,
      beforeId: null
    });
    const table = element.shadowRoot.querySelector("lightning-datatable");
    expect(table.data).toEqual([
      expect.objectContaining({
        id: NOTE.Id,
        name: NOTE.Name,
        noteUrl: `/lightning/r/Nota_Credito__c/${NOTE.Id}/view`,
        orderUrl: `/lightning/r/Order/${NOTE.Ordine__c}/view`,
        orderNumber: "00000001",
        status: "Bozza",
        total: 125
      })
    ]);
  });

  it("shows an empty state without a table when no notes are accessible", async () => {
    getCreditNotes.mockResolvedValue({ records: [], hasMore: false });
    const element = await mount();
    expect(element.shadowRoot.textContent).toContain("Nessuna nota di credito");
    expect(element.shadowRoot.querySelector("lightning-datatable")).toBeNull();
  });

  it("shows permission errors and lets the user retry with refresh", async () => {
    getCreditNotes.mockRejectedValueOnce({
      body: { message: "Accesso negato" }
    });
    const element = await mount();
    expect(element.shadowRoot.querySelector('[role="alert"]').textContent).toBe(
      "Accesso negato"
    );
    expect(element.shadowRoot.textContent).not.toContain(
      "Nessuna nota di credito"
    );
    element.shadowRoot.querySelector("lightning-button-icon").click();
    await flush();
    expect(element.shadowRoot.querySelector('[role="alert"]')).toBeNull();
    expect(
      element.shadowRoot.querySelector("lightning-datatable").data
    ).toHaveLength(1);
  });

  it("appends the next page using the last note as the cursor and resets on refresh", async () => {
    getCreditNotes.mockResolvedValueOnce({ records: [NOTE], hasMore: true });
    const element = await mount();
    const secondNote = { ...NOTE, Id: "a0D000000000002AAA" };
    getCreditNotes.mockResolvedValueOnce({
      records: [secondNote],
      hasMore: false
    });
    element.shadowRoot.querySelector("lightning-button").click();
    await flush();
    expect(getCreditNotes).toHaveBeenLastCalledWith({
      accountId: ACCOUNT_ID,
      beforeCreatedDate: NOTE.CreatedDate,
      beforeId: NOTE.Id
    });
    expect(
      element.shadowRoot.querySelector("lightning-datatable").data
    ).toHaveLength(2);
    expect(element.shadowRoot.querySelector("lightning-button")).toBeNull();
    element.shadowRoot.querySelector("lightning-button-icon").click();
    await flush();
    expect(getCreditNotes).toHaveBeenLastCalledWith({
      accountId: ACCOUNT_ID,
      beforeCreatedDate: null,
      beforeId: null
    });
    expect(
      element.shadowRoot.querySelector("lightning-datatable").data
    ).toHaveLength(1);
  });

  it("keeps the loaded rows and cursor when loading the next page fails", async () => {
    getCreditNotes.mockResolvedValueOnce({ records: [NOTE], hasMore: true });
    const element = await mount();
    getCreditNotes.mockRejectedValueOnce(new Error("Riprova"));
    element.shadowRoot.querySelector("lightning-button").click();
    await flush();
    expect(
      element.shadowRoot.querySelector("lightning-datatable").data
    ).toHaveLength(1);
    expect(element.shadowRoot.querySelector('[role="alert"]').textContent).toBe(
      "Riprova"
    );
    expect(element.shadowRoot.querySelector("lightning-button").disabled).toBe(
      false
    );
  });

  it("ignores a previous Account response after navigating to another Account", async () => {
    let resolveFirst;
    getCreditNotes.mockReturnValueOnce(
      new Promise((resolve) => {
        resolveFirst = resolve;
      })
    );
    const element = await mount();
    element.recordId = "001000000000002AAA";
    await flush();
    resolveFirst({
      records: [{ ...NOTE, Name: "Old Account note" }],
      hasMore: false
    });
    await flush();
    expect(
      element.shadowRoot.querySelector("lightning-datatable").data[0].name
    ).toBe(NOTE.Name);
  });

  it("does not query without an Account record ID", async () => {
    const element = await mount(null);
    expect(getCreditNotes).not.toHaveBeenCalled();
    expect(element.shadowRoot.querySelector("lightning-spinner")).toBeNull();
  });
});
