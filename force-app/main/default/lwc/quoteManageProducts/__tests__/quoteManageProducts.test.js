import { createElement } from "lwc";
import QuoteManageProducts from "c/quoteManageProducts";
import getContext from "@salesforce/apex/QuoteManageProductsController.getContext";
import searchProducts from "@salesforce/apex/QuoteManageProductsController.searchProducts";
import saveProducts from "@salesforce/apex/QuoteManageProductsController.saveProducts";
import updateItemLine from "@salesforce/apex/QuoteManageProductsController.updateItemLine";
import { loadStyle } from "lightning/platformResourceLoader";
import deleteLine from "@salesforce/apex/QuoteLineItemsController.deleteLine";
import deleteBundle from "@salesforce/apex/QuoteLineItemsController.deleteBundle";
import LightningConfirm from "lightning/confirm";

jest.mock("lightning/confirm", () => ({
  __esModule: true,
  default: { open: jest.fn() }
}));

jest.mock(
  "@salesforce/apex/QuoteLineItemsController.deleteBundle",
  () => ({ default: jest.fn() }),
  { virtual: true }
);

jest.mock(
  "@salesforce/apex/QuoteLineItemsController.deleteLine",
  () => ({ default: jest.fn() }),
  { virtual: true }
);

jest.mock("lightning/platformResourceLoader", () => ({
  loadStyle: jest.fn()
}));

beforeEach(() => {
  loadStyle.mockResolvedValue();
});

jest.mock(
  "@salesforce/apex/QuoteManageProductsController.updateItemLine",
  () => ({ default: jest.fn() }),
  { virtual: true }
);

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
  "@salesforce/apex/QuoteManageProductsController.getContext",
  () => ({ default: jest.fn() }),
  { virtual: true }
);
jest.mock(
  "@salesforce/apex/QuoteManageProductsController.searchProducts",
  () => ({ default: jest.fn() }),
  { virtual: true }
);
jest.mock(
  "@salesforce/apex/QuoteManageProductsController.saveProducts",
  () => ({ default: jest.fn() }),
  { virtual: true }
);
jest.mock(
  "@salesforce/messageChannel/QuoteProductsChanged__c",
  () => ({ default: "QuoteProductsChanged" }),
  { virtual: true }
);

// eslint-disable-next-line @lwc/lwc/no-async-operation
const flush = () => new Promise((resolve) => setTimeout(resolve, 0));
const item = (id, price = 200) => ({
  pricebookEntryId: id,
  productName: id,
  productType: "Item",
  unitPrice: price,
  trancheCount: 2
});
const queryInput = (element, label, id = "item1") =>
  [...element.shadowRoot.querySelectorAll("lightning-input")].find(
    (input) => input.label === label && input.dataset.id === id
  );
const button = (element, label) =>
  [...element.shadowRoot.querySelectorAll("lightning-button")].find(
    (candidate) => candidate.label === label
  );
async function change(input, value) {
  input.value = value;
  input.dispatchEvent(new CustomEvent("change"));
  await flush();
}
async function mount(
  recordType = "Vendita_Standard",
  products = [item("item1"), item("item2", 80)],
  existingLines = []
) {
  getContext.mockResolvedValue({
    isEditable: true,
    opportunityRecordTypeDeveloperName: recordType,
    existingLines
  });
  searchProducts.mockResolvedValue(products);
  const element = createElement("c-quote-manage-products", {
    is: QuoteManageProducts
  });
  element.recordId = "quote1";
  document.body.appendChild(element);
  await flush();
  button(element, "Aggiungi prodotti").click();
  await flush();
  element.shadowRoot
    .querySelector(`button[data-id="${products[0].pricebookEntryId}"]`)
    .click();
  await flush();
  return element;
}

describe("Standard Item pricing", () => {
  async function mountExisting(overrides = {}) {
    getContext.mockResolvedValue({
      isEditable: true,
      quoteStatus: "Bozza",
      opportunityRecordTypeDeveloperName: "Vendita_Standard",
      existingLines: [
        {
          quoteLineItemId: "line1",
          pricebookEntryId: "entry1",
          productName: "Item",
          productType: "Item",
          canEditItem: true,
          quantity: 2,
          listPrice: 200,
          unitPrice: 180,
          discountPercent: 10
        }
      ],
      ...overrides
    });
    const element = createElement("c-quote-manage-products", {
      is: QuoteManageProducts
    });
    element.recordId = "quote1";
    document.body.appendChild(element);
    await flush();
    return element;
  }

  it("formats edited prices and calculated net amounts without changing their numeric values", async () => {
    const element = await mountExisting();
    [...element.shadowRoot.querySelectorAll("lightning-button-icon")]
      .find((icon) => icon.iconName === "utility:edit")
      .click();
    await flush();
    const priceInput = element.shadowRoot.querySelector(
      'lightning-input[data-field="newPrice"]'
    );
    expect(priceInput.formatter).toBe("currency");
    expect(priceInput.value).toBe(180);
    await change(priceInput, "1234.56");
    expect(priceInput.value).toBe(1234.56);
    expect(
      element.shadowRoot.querySelector('input[aria-label="Importo netto"]')
        .value
    ).toBe("2.469,12\u00a0\u20ac");
    expect(
      element.shadowRoot.querySelector(".item-editor").textContent
    ).toContain("200,00\u00a0\u20ac");
  });

  it("confirms deletion of the whole bundle and reloads the empty quote", async () => {
    const element = await mountExisting({
      existingBundleLine: {
        quoteLineItemId: "bundleLine",
        productName: "Bundle demo"
      }
    });
    LightningConfirm.open.mockResolvedValue(true);
    deleteBundle.mockResolvedValue({});
    getContext.mockResolvedValue({
      isEditable: true,
      quoteStatus: "Bozza",
      opportunityRecordTypeDeveloperName: "Vendita_Standard",
      existingLines: []
    });
    button(element, "Elimina bundle").click();
    await flush();
    expect(LightningConfirm.open).toHaveBeenCalledWith(
      expect.objectContaining({
        message: expect.stringContaining("tutti i suoi componenti")
      })
    );
    expect(deleteBundle).toHaveBeenCalledWith({
      quoteId: "quote1",
      bundleName: "Bundle demo"
    });
    expect(deleteLine).not.toHaveBeenCalled();
    expect(button(element, "Elimina bundle")).toBeUndefined();
    expect(button(element, "Aggiungi prodotti").disabled).toBe(false);
  });

  it("keeps a bundle after cancellation or a server rejection", async () => {
    const element = await mountExisting({
      existingBundleLine: {
        quoteLineItemId: "bundleLine",
        productName: "Bundle demo"
      }
    });
    LightningConfirm.open.mockResolvedValue(false);
    button(element, "Elimina bundle").click();
    await flush();
    expect(deleteBundle).not.toHaveBeenCalled();
    LightningConfirm.open.mockResolvedValue(true);
    deleteBundle.mockRejectedValue({
      body: { message: "Eliminazione non consentita" }
    });
    button(element, "Elimina bundle").click();
    await flush();
    expect(button(element, "Elimina bundle").disabled).toBe(false);
    expect(element.shadowRoot.querySelector(".existing-box")).not.toBeNull();
  });

  it("does not offer bundle deletion on an accepted quote", async () => {
    const element = await mountExisting({
      quoteStatus: "Accettato",
      existingBundleLine: {
        quoteLineItemId: "bundleLine",
        productName: "Bundle demo"
      }
    });
    expect(button(element, "Elimina bundle")).toBeUndefined();
  });

  it("deletes a saved Item only after confirmation and reloads the quote", async () => {
    const element = await mountExisting();
    LightningConfirm.open.mockResolvedValue(true);
    deleteLine.mockResolvedValue({});
    getContext.mockResolvedValue({
      isEditable: true,
      quoteStatus: "Bozza",
      opportunityRecordTypeDeveloperName: "Vendita_Standard",
      existingLines: []
    });
    element.shadowRoot
      .querySelector('lightning-button-icon[title="Elimina prodotto"]')
      .click();
    await flush();
    expect(deleteLine).toHaveBeenCalledWith({
      quoteId: "quote1",
      lineId: "line1"
    });
    expect(
      element.shadowRoot.querySelector(
        'lightning-button-icon[title="Elimina prodotto"]'
      )
    ).toBeNull();
  });

  it("keeps the saved product when deletion is cancelled or fails", async () => {
    const element = await mountExisting();
    const remove = element.shadowRoot.querySelector(
      'lightning-button-icon[title="Elimina prodotto"]'
    );
    LightningConfirm.open.mockResolvedValue(false);
    remove.click();
    await flush();
    expect(deleteLine).not.toHaveBeenCalled();
    LightningConfirm.open.mockResolvedValue(true);
    deleteLine.mockRejectedValue({
      body: { message: "Eliminazione non consentita" }
    });
    remove.click();
    await flush();
    expect(
      element.shadowRoot.querySelector(".existing-product-row")
    ).not.toBeNull();
    expect(remove.disabled).toBe(false);
  });

  it("does not offer deletion on an accepted quote", async () => {
    const element = await mountExisting({ quoteStatus: "Accettato" });
    expect(
      element.shadowRoot.querySelector(
        'lightning-button-icon[title="Elimina prodotto"]'
      )
    ).toBeNull();
  });

  it("edits a Plus tranche discount and price while keeping quantity fixed at one", async () => {
    const element = await mountExisting({
      opportunityRecordTypeDeveloperName: "Plus_Attivazione_Rinnovo",
      hasPlusLine: true,
      existingLines: [
        {
          ...item("entry1"),
          quoteLineItemId: "plus1",
          canEditItem: true,
          quantity: 1,
          listPrice: 200,
          unitPrice: 180,
          discountPercent: 10,
          trancheId: "tranche1",
          trancheDueDate: "2099-01-01",
          trancheSequence: 1,
          trancheAmount: 180
        },
        {
          ...item("entry1"),
          quoteLineItemId: "plus2",
          canEditItem: true,
          quantity: 1,
          listPrice: 200,
          unitPrice: 200,
          discountPercent: 0,
          trancheId: "tranche2",
          trancheSequence: 2,
          trancheAmount: 200
        }
      ]
    });
    [...element.shadowRoot.querySelectorAll("lightning-button-icon")]
      .find((icon) => icon.iconName === "utility:edit")
      .click();
    await flush();
    const input = (name) =>
      element.shadowRoot.querySelector(`lightning-input[data-field="${name}"]`);
    expect(input("quantity").disabled).toBe(true);
    expect(input("quantity").value).toBe(1);
    expect(input("trancheDueDate").value).toBe("2099-01-01");
    expect(input("trancheDueDate").required).toBe(true);
    await change(input("trancheDueDate"), "2099-02-01");
    await change(input("discountPercent"), "25");
    expect(input("newPrice").value).toBe(150);
    await change(input("newPrice"), "160");
    expect(input("discountPercent").value).toBe(20);
    [
      ...element.shadowRoot.querySelectorAll(".item-editor lightning-input")
    ].forEach((field) => {
      field.reportValidity = jest.fn(() => true);
    });
    updateItemLine.mockResolvedValue();
    button(element, "Salva modifica").click();
    await flush();
    expect(updateItemLine).toHaveBeenCalledWith({
      quoteId: "quote1",
      lineId: "plus1",
      quantity: 1,
      discountPercent: 20,
      newPrice: 160,
      dueDate: "2099-02-01"
    });
    expect(saveProducts).not.toHaveBeenCalled();
  });

  it("edits an existing Item without inserting another line and refreshes the overview", async () => {
    const element = await mountExisting();
    [...element.shadowRoot.querySelectorAll("lightning-button-icon")]
      .find((icon) => icon.iconName === "utility:edit")
      .click();
    await flush();
    const input = (field) =>
      element.shadowRoot.querySelector(
        `lightning-input[data-field="${field}"]`
      );
    expect(input("quantity").value).toBe(2);
    expect(input("newPrice").value).toBe(180);
    await change(input("discountPercent"), "25");
    expect(input("newPrice").value).toBe(150);
    await change(input("newPrice"), "160");
    expect(input("discountPercent").value).toBe(20);
    await change(input("quantity"), "3");
    for (const field of ["quantity", "discountPercent", "newPrice"]) {
      input(field).reportValidity = jest.fn(() => true);
    }
    updateItemLine.mockResolvedValue();
    button(element, "Salva modifica").click();
    await flush();
    expect(updateItemLine).toHaveBeenCalledWith({
      quoteId: "quote1",
      lineId: "line1",
      quantity: 3,
      discountPercent: 20,
      newPrice: 160
    });
    expect(saveProducts).not.toHaveBeenCalled();
    expect(element.shadowRoot.querySelector(".item-editor")).toBeNull();
    expect(getContext).toHaveBeenCalledTimes(2);
  });

  it("cancels an Item edit without saving and does not offer edits for accepted quotes", async () => {
    const element = await mountExisting();
    [...element.shadowRoot.querySelectorAll("lightning-button-icon")]
      .find((icon) => icon.iconName === "utility:edit")
      .click();
    await flush();
    button(element, "Annulla modifica").click();
    await flush();
    expect(element.shadowRoot.querySelector(".item-editor")).toBeNull();
    expect(updateItemLine).not.toHaveBeenCalled();
    document.body.replaceChildren();
    const accepted = await mountExisting({ quoteStatus: "Accettato" });
    expect(
      [...accepted.shadowRoot.querySelectorAll("lightning-button-icon")].find(
        (icon) => icon.iconName === "utility:edit"
      )
    ).toBeUndefined();
  });

  it("keeps the Item draft after a server error and blocks invalid input", async () => {
    const element = await mountExisting();
    [...element.shadowRoot.querySelectorAll("lightning-button-icon")]
      .find((icon) => icon.iconName === "utility:edit")
      .click();
    await flush();
    const inputs = [
      ...element.shadowRoot.querySelectorAll(".item-editor lightning-input")
    ];
    inputs.forEach((input) => {
      input.reportValidity = jest.fn(() => false);
    });
    button(element, "Salva modifica").click();
    await flush();
    expect(updateItemLine).not.toHaveBeenCalled();
    inputs.forEach((input) => input.reportValidity.mockReturnValue(true));
    updateItemLine.mockRejectedValue({ body: { message: "Cannot update" } });
    button(element, "Salva modifica").click();
    await flush();
    expect(element.shadowRoot.querySelector(".item-editor")).not.toBeNull();
    expect(button(element, "Salva modifica").disabled).toBe(false);
  });
  afterEach(() => {
    document.body.replaceChildren();
    jest.resetAllMocks();
  });

  it("updates each Item independently and preserves pricing outside the picker", async () => {
    const element = await mount();
    element.shadowRoot.querySelector('button[data-id="item2"]').click();
    await flush();
    await change(queryInput(element, "Sconto %"), "12.5");
    expect(queryInput(element, "Prezzo netto").value).toBe(175);
    await change(queryInput(element, "Quantita"), "3");
    expect(element.shadowRoot.querySelector(".net-amount input").value).toBe(
      "525,00\u00a0\u20ac"
    );
    expect(queryInput(element, "Prezzo netto", "item2").value).toBe(80);
    button(element, "Torna indietro").click();
    await flush();
    expect(queryInput(element, "Sconto %").value).toBe(12.5);
    await change(queryInput(element, "Prezzo netto"), "150");
    expect(queryInput(element, "Sconto %").value).toBe(25);
    expect(element.shadowRoot.querySelector(".net-amount input").value).toBe(
      "450,00\u00a0\u20ac"
    );
    await change(queryInput(element, "Quantita"), "1");
    [...element.shadowRoot.querySelectorAll("lightning-input")].forEach(
      (input) => {
        input.reportValidity = jest.fn(() => true);
      }
    );
    saveProducts.mockRejectedValue({ body: { message: "Test save" } });
    button(element, "Salva").click();
    await flush();
    expect(saveProducts).toHaveBeenCalledWith({
      quoteId: "quote1",
      products: [
        {
          pricebookEntryId: "item1",
          quantity: 1,
          trancheId: null,
          discountPercent: 25,
          newPrice: 150
        },
        {
          pricebookEntryId: "item2",
          quantity: 1,
          trancheId: null,
          discountPercent: 0,
          newPrice: 80
        }
      ],
      tranches: null
    });
  });

  it("saves discounted Items with their selected existing tranche and quantity", async () => {
    const element = await mount(
      "Vendita_Standard",
      [item("item1")],
      [
        {
          pricebookEntryId: "existing1",
          quoteLineItemId: "line1",
          productType: "Item",
          trancheId: "tranche1",
          trancheName: "T1",
          trancheSequence: 1,
          trancheDueDate: "2026-12-01",
          trancheAmount: 200
        }
      ]
    );
    await change(queryInput(element, "Sconto %"), "10");
    await change(queryInput(element, "Quantita"), "3");
    expect(button(element, "Salva").disabled).toBe(true);
    element.shadowRoot
      .querySelector('button[data-tranche-id="tranche1"]')
      .click();
    await flush();
    expect(button(element, "Salva").disabled).toBe(false);
    [...element.shadowRoot.querySelectorAll("lightning-input")].forEach(
      (input) => {
        input.reportValidity = jest.fn(() => true);
      }
    );
    saveProducts.mockRejectedValue({ body: { message: "Test save" } });
    button(element, "Salva").click();
    await flush();
    expect(saveProducts).toHaveBeenCalledWith({
      quoteId: "quote1",
      products: [
        {
          pricebookEntryId: "item1",
          quantity: 3,
          trancheId: "tranche1",
          discountPercent: 10,
          newPrice: 180
        }
      ],
      tranches: null
    });
  });

  it("keeps repeated Standard Items separate with independent pricing and payment tranches", async () => {
    const element = await mount(
      "Vendita_Standard",
      [item("item1")],
      [
        {
          pricebookEntryId: "item1",
          quoteLineItemId: "existingLine1",
          productType: "Item",
          trancheId: "tranche1",
          trancheSequence: 1,
          trancheDueDate: "2099-02-28",
          trancheAmount: 200
        },
        {
          pricebookEntryId: "item2",
          quoteLineItemId: "existingLine2",
          productType: "Item",
          trancheId: "tranche2",
          trancheSequence: 2,
          trancheDueDate: "2099-03-31",
          trancheAmount: 200
        }
      ]
    );
    element.shadowRoot.querySelector('button[data-id="item1"]').click();
    await flush();
    const draftInputs = (label) =>
      [...element.shadowRoot.querySelectorAll("lightning-input")].filter(
        (input) => input.label === label && input.dataset.id === "item1"
      );
    expect(draftInputs("Quantita")).toHaveLength(2);
    expect(draftInputs("Quantita")[0].dataset.rowKey).not.toBe(
      draftInputs("Quantita")[1].dataset.rowKey
    );
    await change(draftInputs("Quantita")[1], "2");
    await change(draftInputs("Prezzo netto")[0], "150");
    expect(draftInputs("Quantita").map((input) => Number(input.value))).toEqual(
      [1, 2]
    );
    expect(
      draftInputs("Prezzo netto").map((input) => Number(input.value))
    ).toEqual([150, 200]);
    const rowKeys = draftInputs("Quantita").map(
      (input) => input.dataset.rowKey
    );
    element.shadowRoot
      .querySelector(
        `button[data-row-key="${rowKeys[0]}"][data-tranche-id="tranche1"]`
      )
      .click();
    await flush();
    expect(button(element, "Salva").disabled).toBe(true);
    element.shadowRoot
      .querySelector(
        `button[data-row-key="${rowKeys[1]}"][data-tranche-id="tranche2"]`
      )
      .click();
    await flush();
    expect(button(element, "Salva").disabled).toBe(false);
    [...element.shadowRoot.querySelectorAll("lightning-input")].forEach(
      (input) => {
        input.reportValidity = jest.fn(() => true);
      }
    );
    saveProducts.mockRejectedValue({
      body: { message: "Keep draft for inspection" }
    });
    button(element, "Salva").click();
    await flush();
    expect(saveProducts).toHaveBeenCalledWith({
      quoteId: "quote1",
      products: [
        {
          pricebookEntryId: "item1",
          quantity: 1,
          trancheId: "tranche1",
          discountPercent: 25,
          newPrice: 150
        },
        {
          pricebookEntryId: "item1",
          quantity: 2,
          trancheId: "tranche2",
          discountPercent: 0,
          newPrice: 200
        }
      ],
      tranches: null
    });
    const removeButton = [
      ...element.shadowRoot.querySelectorAll("lightning-button-icon")
    ].find(
      (icon) => icon.title === "Rimuovi" && icon.dataset.rowKey === rowKeys[0]
    );
    removeButton.click();
    await flush();
    expect(draftInputs("Quantita")).toHaveLength(1);
    expect(Number(draftInputs("Quantita")[0].value)).toBe(2);
    expect(draftInputs("Quantita")[0].dataset.rowKey).toBe(rowKeys[1]);
  });

  it("preserves the selection toggle outside Standard sales and for bundles", async () => {
    const standardBundle = await mount("Vendita_Standard", [
      { ...item("bundle1"), productType: "Bundle" }
    ]);
    standardBundle.shadowRoot
      .querySelector('button[data-id="bundle1"]')
      .click();
    await flush();
    expect(button(standardBundle, "Salva").disabled).toBe(true);
    document.body.replaceChildren();
    const otherSale = await mount("WooCommerce", [item("item1")]);
    otherSale.shadowRoot.querySelector('button[data-id="item1"]').click();
    await flush();
    expect(button(otherSale, "Salva").disabled).toBe(true);
  });

  it("blocks blank, excessive and negative pricing", async () => {
    const element = await mount();
    await change(queryInput(element, "Sconto %"), "");
    expect(button(element, "Salva").disabled).toBe(true);
    await change(queryInput(element, "Sconto %"), "101");
    expect(button(element, "Salva").disabled).toBe(true);
    await change(queryInput(element, "Prezzo netto"), "-1");
    expect(button(element, "Salva").disabled).toBe(true);
    await change(queryInput(element, "Prezzo netto"), "0");
    expect(queryInput(element, "Sconto %").value).toBe(100);
    expect(button(element, "Salva").disabled).toBe(false);
  });

  it("handles a zero catalogue price without invalid percentages", async () => {
    const element = await mount("Vendita_Standard", [item("item1", 0)]);
    await change(queryInput(element, "Prezzo netto"), "10");
    expect(queryInput(element, "Sconto %").value).toBe(0);
    expect(button(element, "Salva").disabled).toBe(false);
  });

  it("does not add Item pricing to Standard bundles", async () => {
    const element = await mount("Vendita_Standard", [
      { ...item("bundle1"), productType: "Bundle" }
    ]);
    expect(queryInput(element, "Sconto %", "bundle1")).toBeUndefined();
  });

  it("keeps Plus pricing on its tranche inputs", async () => {
    const element = await mount("Plus_Attivazione_Rinnovo");
    expect(queryInput(element, "Sconto %")).toBeUndefined();
    const discounts = [
      ...element.shadowRoot.querySelectorAll("lightning-input")
    ].filter((input) => input.label === "Sconto %");
    expect(discounts).toHaveLength(2);
    expect(discounts[0].dataset.index).toBe("0");
  });
});
