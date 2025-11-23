const xml = AIrecommendation.data; // Replace with your AI action name

// --- Generic helper to extract a single tag ---
function getTag(xmlString, tag) {
  const regex = new RegExp(`<${tag}>([\\s\\S]*?)<\/${tag}>`, "i");
  const match = xmlString.match(regex);
  return match ? match[1].trim() : null;
}

// --- Helper for repeating nested tags (e.g. <alternative> blocks) ---
function getNestedList(xmlString, parentTag, itemTag, fields) {
  const parentContent = getTag(xmlString, parentTag);
  if (!parentContent) return [];

  const items = [];
  const itemRegex = new RegExp(`<${itemTag}>([\\s\\S]*?)<\/${itemTag}>`, "gi");
  let itemMatch;

  while ((itemMatch = itemRegex.exec(parentContent)) !== null) {
    const itemXML = itemMatch[1];
    const obj = {};

    fields.forEach((field) => {
      obj[field] = getTag(itemXML, field);
    });

    items.push(obj);
  }

  return items;
}

// --- Parse structured fields ---
return {
  recommendation_action: getTag(xml, "recommendation_action"),
  recommendation_summary: getTag(xml, "recommendation_human_summary"),
  rationale: getTag(xml, "rationale"),
  alternatives: getNestedList(xml, "alternatives", "alternative", ["label", "details"]),
  risk_flags: getTag(xml, "risk_flags"),
  policy_considerations: getTag(xml, "policy_considerations"),
  internal_notes: getTag(xml, "internal_notes"),
  customer_message: getTag(xml, "customer_message"),
  similar_case_pattern: getTag(xml, "similar_case_pattern"),
  uncertainties: getTag(xml, "uncertainties")
};
