const PREFIX = Object.freeze({
  doctor: "MSD",
  medicine_generic: "MSG",
  medicine_brand: "MSB",
  medicine_product: "MSP",
  hospital: "MSH",
  clinic: "MSC",
  diagnostic_center: "MSDC",
  diagnostic_test: "MST"
});

/**
 * Generate a permanent, collision-resistant MediSondhan ID for a master entity.
 * The ID is created before the source record is inserted; migration 0193's
 * AFTER INSERT triggers then register the same ID in master_data_identity.
 * Existing IDs are never rewritten.
 */
export function generateEntityId(entityType) {
  const prefix = PREFIX[entityType];
  if (!prefix) throw new TypeError("Unsupported MediSondhan entity type: " + entityType);
  return prefix + "-" + crypto.randomUUID().replace(/-/g, "").slice(0, 20).toUpperCase();
}

export function isMasterEntityType(entityType) {
  return Object.hasOwn(PREFIX, entityType);
}
