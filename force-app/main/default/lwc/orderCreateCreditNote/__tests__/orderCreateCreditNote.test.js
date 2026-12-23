import { createElement } from "lwc";
import OrderCreateCreditNote from "c/orderCreateCreditNote";
import getOrderItems from "@salesforce/apex/OrderCreditNoteController.getOrderItems";
import saveDraft from "@salesforce/apex/OrderCreditNoteController.saveDraft";
import { getRecord } from "lightning/uiRecordApi";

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
  "@salesforce/apex/OrderCreditNoteController.getOrderItems",
  () => ({ default: jest.fn() }),
  { virtual: true }
);
jest.mock(
  "@salesforce/apex/OrderCreditNoteController.saveDraft",
  () => ({ default: jest.fn() }),
  { virtual: true }
);

const flush = async () => {
  await Promise.resolve();
  await Promise.resolve();
  await Promise.resolve();
};
const rows = [
  {
    id: "item1",
    name: "Evento",
    quantity: 3,
    unitPrice: 45,
    totalPrice: 135,
    ticketCount: 3
  },
  {
    id: "item2",
    name: "Riga gia stornata",
    quantity: 1,
    unitPrice: 20,
    totalPrice: 20,
    ticketCount: 1,
    disabledReason: "Riga ordine gia presente in una nota di credito"
  },
  {
    id: "item3",
    name: "Servizio Plus",
    quantity: 1,
    unitPrice: 30,
    totalPrice: 30,
    ticketCount: 0
  }
];

async function mount() {
  const element = createElement("c-order-create-credit-note", {
    is: OrderCreateCreditNote
  });
  element.recordId = "801000000000001AAA";
  document.body.appendChild(element);
  await flush();
  return element;
}

function button(element, label) {
  return [...element.shadowRoot.querySelectorAll("lightning-button")].find(
    (item) => item.label === label
  );
}

async function select(element, id) {
  const checkbox = element.shadowRoot.querySelector(
    `lightning-input[data-id="${id}"]`
  );
  checkbox.checked = true;
  checkbox.dispatchEvent(new CustomEvent("change"));
  await flush();
}

function validate(element, valid = true) {
  element.shadowRoot.querySelectorAll("lightning-input").forEach((input) => {
    input.reportValidity = jest.fn(() => valid);
  });
}

function priceInput(element) {
  return [...element.shadowRoot.querySelectorAll("lightning-input")].find(
    (input) => input.type === "number"
  );
}

describe("c-order-create-credit-note", () => {
  it("does not expose review or back buttons", async () => {
    getOrderItems.mockResolvedValue(rows);
    const element = await mount();
    expect(button(element, "Rivedi bozza")).toBeUndefined();
    expect(button(element, "Indietro")).toBeUndefined();
    expect(element.shadowRoot.textContent).not.toContain("Riepilogo");
  });
  beforeEach(() => {
    getOrderItems.mockResolvedValue(rows);
    saveDraft.mockResolvedValue("a01000000000001AAA");
  });
  afterEach(() => {
    document.body.replaceChildren();
    jest.clearAllMocks();
  });

  it("requires selection and disables already credited order items", async () => {
    const element = await mount();
    expect(getOrderItems).toHaveBeenCalledWith({ orderId: element.recordId });
    expect(button(element, "Salva bozza").disabled).toBe(true);
    expect(element.shadowRoot.querySelector('[data-id="item2"]').disabled).toBe(
      true
    );
    expect(element.shadowRoot.textContent).toContain(
      "Riga ordine gia presente in una nota di credito"
    );
  });

  it("saves one whole order-item line with full quantity rather than individual tickets", async () => {
    const element = await mount();
    await select(element, "item1");
    expect(
      element.shadowRoot.querySelector(
        ".summary-total lightning-formatted-number"
      ).value
    ).toBe(135);
    expect(element.shadowRoot.textContent).toContain("3 biglietti collegati");
    validate(element);
    expect(saveDraft).not.toHaveBeenCalled();
    button(element, "Salva bozza").click();
    await flush();
    expect(saveDraft).toHaveBeenCalledTimes(1);
    expect(saveDraft).toHaveBeenCalledWith({
      orderId: element.recordId,
      linesJson: JSON.stringify([
        { orderItemId: "item1", quantity: 3, unitPrice: 45, totalPrice: 135 }
      ])
    });
  });

  it("shows an assigned-ticket restriction before saving and excludes that line", async () => {
    getOrderItems.mockResolvedValue([
      rows[0],
      {
        ...rows[2],
        ticketCount: 2,
        disabledReason:
          "Biglietti non idonei: 1 Assegnato. Sono ammessi solo biglietti in stato Ordinato o Disponibile."
      }
    ]);
    const element = await mount();
    expect(element.shadowRoot.querySelector('[data-id="item3"]').disabled).toBe(
      true
    );
    expect(
      element.shadowRoot.querySelector(
        '[data-line-id="item3"] .disabled-reason'
      ).textContent
    ).toContain("1 Assegnato");
    await select(element, "item3");
    expect(button(element, "Salva bozza").disabled).toBe(true);
    await select(element, "item1");
    validate(element);
    button(element, "Salva bozza").click();
    await flush();
    expect(JSON.parse(saveDraft.mock.calls[0][0].linesJson)).toEqual([
      { orderItemId: "item1", quantity: 3, unitPrice: 45, totalPrice: 135 }
    ]);
  });

  it("allows a line without tickets to be selected and credited", async () => {
    const element = await mount();
    expect(element.shadowRoot.querySelector('[data-id="item3"]').disabled).toBe(
      false
    );
    expect(element.shadowRoot.textContent).toContain(
      "Nessun biglietto collegato"
    );
    await select(element, "item3");
    expect(priceInput(element)).toBeUndefined();
    expect(
      element.shadowRoot.querySelector('[data-line-id="item3"] .line-amount')
        .value
    ).toBe(30);
    validate(element);
    button(element, "Salva bozza").click();
    await flush();
    expect(saveDraft).toHaveBeenCalledTimes(1);
    expect(JSON.parse(saveDraft.mock.calls[0][0].linesJson)).toEqual([
      { orderItemId: "item3", quantity: 1, unitPrice: 30, totalPrice: 30 }
    ]);
  });

  it("supports an order containing only products without tickets", async () => {
    getOrderItems.mockResolvedValue([rows[2]]);
    const element = await mount();
    await select(element, "item3");
    expect(element.shadowRoot.querySelector(".summary-count").textContent).toBe(
      "1"
    );
    expect(button(element, "Salva bozza").disabled).toBe(false);
    validate(element);
    button(element, "Salva bozza").click();
    await flush();
    expect(JSON.parse(saveDraft.mock.calls[0][0].linesJson)).toEqual([
      { orderItemId: "item3", quantity: 1, unitPrice: 30, totalPrice: 30 }
    ]);
  });

  it("saves ticket and non-ticket products together with their full amounts", async () => {
    const element = await mount();
    await select(element, "item1");
    await select(element, "item3");
    expect(
      element.shadowRoot.querySelector(
        ".summary-total lightning-formatted-number"
      ).value
    ).toBe(165);
    validate(element);
    button(element, "Salva bozza").click();
    await flush();
    expect(JSON.parse(saveDraft.mock.calls[0][0].linesJson)).toEqual([
      { orderItemId: "item1", quantity: 3, unitPrice: 45, totalPrice: 135 },
      { orderItemId: "item3", quantity: 1, unitPrice: 30, totalPrice: 30 }
    ]);
  });

  it("validates the document fields before saving and preserves selection", async () => {
    const element = await mount();
    await select(element, "item1");
    validate(element, false);
    button(element, "Salva bozza").click();
    await flush();
    expect(saveDraft).not.toHaveBeenCalled();
    expect(element.shadowRoot.querySelector('[data-id="item1"]').checked).toBe(
      true
    );
    expect(element.shadowRoot.querySelector(".line-amount").value).toBe(135);
  });

  it("disables order items with missing prices", async () => {
    getOrderItems.mockResolvedValue([{ ...rows[2], unitPrice: null }]);
    const element = await mount();
    expect(element.shadowRoot.querySelector('[data-id="item3"]').disabled).toBe(
      true
    );
    expect(element.shadowRoot.textContent).toContain(
      "Quantità o importi della riga ordine non validi"
    );
    expect(button(element, "Salva bozza").disabled).toBe(true);
  });

  it("keeps a zero order-line price valid without an editable input", async () => {
    getOrderItems.mockResolvedValue([
      { ...rows[0], unitPrice: 0, totalPrice: 0 }
    ]);
    const element = await mount();
    await select(element, "item1");
    expect(element.shadowRoot.querySelector(".line-amount").value).toBe(0);
    expect(priceInput(element)).toBeUndefined();
    validate(element);
    button(element, "Salva bozza").click();
    await flush();
    expect(JSON.parse(saveDraft.mock.calls[0][0].linesJson)).toEqual([
      { orderItemId: "item1", quantity: 3, unitPrice: 0, totalPrice: 0 }
    ]);
  });

  it("shows a save failure and allows retry without losing the selection", async () => {
    saveDraft.mockRejectedValue({
      body: { message: "Riga ordine gia presente" }
    });
    const element = await mount();
    await select(element, "item1");
    validate(element);
    button(element, "Salva bozza").click();
    await flush();
    expect(
      element.shadowRoot.querySelector('[role="alert"]').textContent
    ).toContain("Riga ordine gia presente");
    expect(button(element, "Salva bozza").disabled).toBe(false);
    expect(element.shadowRoot.querySelector('[data-id="item1"]').checked).toBe(
      true
    );
  });

  it("shows errors loading order items", async () => {
    getOrderItems.mockRejectedValue({
      body: { message: "Accesso non disponibile" }
    });
    const element = await mount();
    expect(
      element.shadowRoot.querySelector('[role="alert"]').textContent
    ).toContain("Accesso non disponibile");
    expect(button(element, "Salva bozza").disabled).toBe(true);
  });

  it("shows the Order number and customer without a separate review step", async () => {
    const element = await mount();
    getRecord.emit({
      apiName: "Order",
      fields: {
        OrderNumber: { value: "00000421" },
        Account: { value: { fields: { Name: { value: "Cliente demo" } } } }
      }
    });
    await flush();
    expect(
      element.shadowRoot.querySelector(".order-number").textContent
    ).toContain("00000421");
    expect(element.shadowRoot.querySelector(".order-account").textContent).toBe(
      "Cliente demo"
    );
    expect(
      element.shadowRoot.querySelector('[data-line-id="item1"] .line-reference')
        .textContent
    ).toBe("Riga 01");
    await select(element, "item1");
    validate(element);
    expect(
      element.shadowRoot.querySelector(".order-number").textContent
    ).toContain("00000421");
  });

  it("keeps separate order items of the same product as distinct selections", async () => {
    getOrderItems.mockResolvedValue([
      { ...rows[0], name: "Performance Plus", trancheName: "Tranche 1" },
      {
        ...rows[2],
        name: "Performance Plus",
        trancheName: "Tranche 2",
        ticketCount: 1
      }
    ]);
    const element = await mount();
    await select(element, "item1");
    await select(element, "item3");
    expect(
      element.shadowRoot.querySelector(
        ".summary-total lightning-formatted-number"
      ).value
    ).toBe(165);
    validate(element);
    button(element, "Salva bozza").click();
    await flush();
    expect(JSON.parse(saveDraft.mock.calls[0][0].linesJson)).toEqual([
      { orderItemId: "item1", quantity: 3, unitPrice: 45, totalPrice: 135 },
      { orderItemId: "item3", quantity: 1, unitPrice: 30, totalPrice: 30 }
    ]);
  });
});
