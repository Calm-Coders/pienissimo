import { createElement } from "lwc";
import CreditNoteConfirm from "c/creditNoteConfirm";
import getSummary from "@salesforce/apex/CreditNoteConfirmationController.getSummary";
import confirmNote from "@salesforce/apex/CreditNoteConfirmationController.confirmNote";
import { notifyRecordUpdateAvailable } from "lightning/uiRecordApi";

jest.mock(
  "lightning/actions",
  () => ({
    CloseActionScreenEvent: class extends CustomEvent {
      constructor() {
        super("closeactionscreen");
      }
    }
  }),
  { virtual: true }
);
jest.mock(
  "@salesforce/apex/CreditNoteConfirmationController.getSummary",
  () => ({ default: jest.fn() }),
  { virtual: true }
);
jest.mock(
  "@salesforce/apex/CreditNoteConfirmationController.confirmNote",
  () => ({ default: jest.fn() }),
  { virtual: true }
);

const summary = {
  noteNumber: "NC-000001",
  orderNumber: "00000421",
  total: 135,
  ticketCount: 3,
  canConfirm: true,
  problems: [],
  lines: [
    {
      orderItemId: "802000000000001AAA",
      productName: "Evento",
      quantity: 3,
      amount: 135,
      ticketCount: 3,
      blockedCount: 0
    }
  ]
};
const flush = async () => {
  await Promise.resolve();
  await Promise.resolve();
  await Promise.resolve();
};
const button = (element, label) =>
  [...element.shadowRoot.querySelectorAll("lightning-button")].find(
    (item) => item.label === label
  );
async function mount() {
  const element = createElement("c-credit-note-confirm", {
    is: CreditNoteConfirm
  });
  element.recordId = "a0D000000000001AAA";
  document.body.appendChild(element);
  await flush();
  return element;
}
async function acknowledge(element) {
  const checkbox = element.shadowRoot.querySelector("lightning-input");
  checkbox.checked = true;
  checkbox.dispatchEvent(new CustomEvent("change"));
  await flush();
}

describe("c-credit-note-confirm", () => {
  beforeEach(() => {
    getSummary.mockResolvedValue(summary);
    confirmNote.mockResolvedValue(undefined);
    notifyRecordUpdateAvailable.mockResolvedValue(undefined);
  });
  afterEach(() => {
    document.body.replaceChildren();
    jest.clearAllMocks();
  });

  it("shows the full line quantity and ticket count and requires acknowledgement", async () => {
    const element = await mount();
    expect(getSummary).toHaveBeenCalledWith({ noteId: element.recordId });
    expect(element.shadowRoot.textContent).toContain("NC-000001");
    expect(element.shadowRoot.textContent).toContain("3 biglietti collegati");
    expect(button(element, "Conferma nota di credito").disabled).toBe(true);
    expect(confirmNote).not.toHaveBeenCalled();
    await acknowledge(element);
    expect(button(element, "Conferma nota di credito").disabled).toBe(false);
  });

  it("prevents confirmation when the server reports tickets outside Ordinato or Disponibile", async () => {
    getSummary.mockResolvedValue({
      ...summary,
      canConfirm: false,
      problems: [
        "1 biglietti non in stato Ordinato o Disponibile. Conferma bloccata."
      ]
    });
    const element = await mount();
    expect(element.shadowRoot.querySelector("lightning-input").disabled).toBe(
      true
    );
    expect(
      element.shadowRoot.querySelector('[role="alert"]').textContent
    ).toContain("Conferma bloccata");
    await acknowledge(element);
    button(element, "Conferma nota di credito").click();
    await flush();
    expect(confirmNote).not.toHaveBeenCalled();
  });

  it("confirms a credit note containing only a product without tickets", async () => {
    getSummary.mockResolvedValue({
      ...summary,
      ticketCount: 0,
      lines: [{ ...summary.lines[0], ticketCount: 0 }]
    });
    const element = await mount();
    expect(button(element, "Conferma nota di credito").disabled).toBe(true);
    expect(element.shadowRoot.textContent).toContain("anche");
    expect(element.shadowRoot.textContent).toContain("quelle senza biglietti");
    await acknowledge(element);
    expect(button(element, "Conferma nota di credito").disabled).toBe(false);
    button(element, "Conferma nota di credito").click();
    await flush();
    expect(confirmNote).toHaveBeenCalledWith({ noteId: element.recordId });
  });

  it("confirms once, refreshes the note and closes on success", async () => {
    const element = await mount();
    const closed = jest.fn();
    element.addEventListener("closeactionscreen", closed);
    await acknowledge(element);
    button(element, "Conferma nota di credito").click();
    button(element, "Conferma nota di credito").click();
    await flush();
    expect(confirmNote).toHaveBeenCalledTimes(1);
    expect(confirmNote).toHaveBeenCalledWith({ noteId: element.recordId });
    expect(notifyRecordUpdateAvailable).toHaveBeenCalledWith([
      { recordId: element.recordId }
    ]);
    expect(closed).toHaveBeenCalledTimes(1);
  });

  it("keeps the dialog open and requires acknowledgement again after a server failure", async () => {
    confirmNote.mockRejectedValue({
      body: { message: "Un biglietto e stato utilizzato. Conferma bloccata." }
    });
    const element = await mount();
    const closed = jest.fn();
    element.addEventListener("closeactionscreen", closed);
    await acknowledge(element);
    button(element, "Conferma nota di credito").click();
    await flush();
    expect(
      element.shadowRoot.querySelector('[role="alert"]').textContent
    ).toContain("Conferma bloccata");
    expect(button(element, "Conferma nota di credito").disabled).toBe(true);
    expect(element.shadowRoot.querySelector("lightning-input").checked).toBe(
      false
    );
    expect(closed).not.toHaveBeenCalled();
  });

  it("cancels without making any server changes", async () => {
    const element = await mount();
    const closed = jest.fn();
    element.addEventListener("closeactionscreen", closed);
    button(element, "Annulla").click();
    expect(closed).toHaveBeenCalledTimes(1);
    expect(confirmNote).not.toHaveBeenCalled();
  });

  it("shows a load failure and keeps confirmation disabled", async () => {
    getSummary.mockRejectedValue({ body: { message: "Nota non trovata" } });
    const element = await mount();
    expect(
      element.shadowRoot.querySelector('[role="alert"]').textContent
    ).toContain("Nota non trovata");
    expect(button(element, "Conferma nota di credito").disabled).toBe(true);
  });
});
