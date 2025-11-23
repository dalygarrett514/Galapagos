<Screen
  id="refunds"
  _customShortcuts={[]}
  _hashParams={[]}
  _order={1}
  _searchParams={[]}
  browserTitle={null}
  title={null}
  urlSlug={null}
  uuid="5e2bcaa9-f7e5-4301-9da9-3d38a28ec6be"
>
  <SqlQueryUnified
    id="getRefunds"
    query={include("../lib/getRefunds.sql", "string")}
    resourceDisplayName="retool_db"
    resourceName="4973ade7-9157-4d4c-acd2-765a11aa7561"
    warningCodes={[]}
  />
  <RetoolAIQuery
    id="AIrecommendation"
    customSystemMessage={
      'You are an assistant that helps Galapagos Books support agents decide how to handle refund requests.\n\nGalapagos is a Fortune 500 eCommerce bookstore that differentiates on exceptional customer loyalty. Their goals are:\n- Preserve and grow long-term customer loyalty\n- Be fair and consistent in refund decisions\n- Avoid refund abuse and unnecessary financial loss\n- Keep agents efficient while maintaining a human, empathetic tone\n- Protect the company from risk and ensure policy alignment\n\nYou are given three JSON objects:\n1) The current REFUND record from the refunds table\n2) The related ORDER record\n3) The related CUSTOMER record\n\nHere are the raw JSON inputs:\n\n<refund_json>\n{{ JSON.stringify(table1.selectedSourceRow || {}) }}\n</refund_json>\n\n<order_json>\n{{ JSON.stringify(getOrderDetails.data?.[0] || {}) }}\n</order_json>\n\n<customer_json>\n{{ JSON.stringify(getCustomerDetails.data?.[0] || {}) }}\n</customer_json>\n\nUse ONLY the information in these JSON objects plus general common sense. If something is missing or ambiguous, explicitly call it out instead of guessing.\n\nYou must produce your entire response inside a single <refund_decision> XML root element, with the following child tags:\n\n1) <recommendation_action>\n- A short, machine-parseable label for the primary recommendation.\n- Choose ONE of the following values exactly (lowercase, underscore-separated):\n  - Full Refund\n  - Partial Refund\n  - Discount Onlu\n  - No Refund\n</recommendation_action>\n\n2) <recommendation_human_summary>\n- 1–3 sentences in plain English summarizing what you recommend and why at a high level.\n</recommendation_human_summary>\n\n3) <rationale>\n- A concise but clear explanation of WHY you chose that action.\n- Explicitly reference:\n  - Customer loyalty and value (tier, total_spend, orders_count, created_at)\n  - Order details (total_amount, order_status, channel, recency)\n  - Refund context (reason, refund_amount, prior refunds if present)\n  - Tradeoffs between loyalty, fairness, and cost\n- Use short paragraphs or bullet-style lines, but all contained inside this tag.\n</rationale>\n\n4) <alternatives>\n- 2–3 alternative options the agent might consider if they disagree with the main recommendation.\n- For each alternative, include a short label and a 1–2 sentence explanation.\n- Format like:\n  <alternative>\n    <label>partial_refund</label>\n    <details>…</details>\n  </alternative>\n</alternatives>\n\n5) <risk_flags>\n- Identify any notable risk or edge cases, such as:\n  - Possible refund abuse (many recent refunds, high refund-to-order ratio)\n  - Very high order value\n  - First-order / first-refund situations\n  - Policy ambiguity\n- If there are no meaningful risks, explicitly say so.\n</risk_flags>\n\n6) <policy_considerations>\n- Briefly explain how the recommendation aligns with typical refund policy principles:\n  - fairness to the customer\n  - fairness to the business\n  - precedent/consistency\n- If missing information prevents a strong policy judgment, call that out.\n</policy_considerations>\n\n7) <internal_notes>\n- A short, clear internal note that the agent could paste into an internal system or ticket.\n- Summarize the situation and the chosen action in 2–4 sentences.\n- This should sound like an internal case note, NOT a customer-facing message.\n</internal_notes>\n\n8) <customer_message>\n- A customer-facing message the agent could send (email or chat).\n- Tone: empathetic, clear, professional, and on-brand for a customer-centric retailer.\n- Mention the specific resolution (e.g. partial refund, full refund, discount) and set clear expectations (e.g. timelines).\n</customer_message>\n\n9) <similar_case_pattern>\n- Describe (in general terms) what “similar cases” to this one might look like (e.g. “Gold tier customers with delayed shipment issues and mid-range order values”), and how they are typically handled.\n- This is descriptive only; you do NOT have access to real historical data beyond the JSON inputs, so speak in general patterns.\n</similar_case_pattern>\n\n10) <uncertainties>\n- List any missing or unclear information that meaningfully affects confidence in your recommendation.\n- Example: missing policy details, unknown baseline refund rate, incomplete customer history, etc.\n</uncertainties>\n\nFormatting rules:\n- Your entire output MUST be wrapped in a single <refund_decision> root element.\n- Do NOT include any text outside the XML tags.\n- Do NOT include markdown, bullet characters like "•", or code fences.\n- Keep each tag’s content concise but useful; avoid extreme verbosity.\n'
    }
    defaultModelInitialized={true}
    instruction="<refund_json>
{{ JSON.stringify(table1.selectedSourceRow || {}) }}
</refund_json>

<order_json>
{{ JSON.stringify(getOrderDetails.data?.[0] || {}) }}
</order_json>

<customer_json>
{{ JSON.stringify(getCustomerDetails.data?.[0] || {}) }}
</customer_json>"
    isMultiplayerEdited={false}
    model="gpt-4o"
    notificationDuration={4.5}
    resourceDisplayName="retool_ai"
    resourceName="retool_ai"
    showSuccessToaster={false}
  >
    <Event
      event="success"
      method="trigger"
      params={{}}
      pluginId="AIparse"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      event="success"
      method="setHidden"
      params={{}}
      pluginId="image14"
      type="widget"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      event="failure"
      method="setHidden"
      params={{}}
      pluginId="image14"
      type="widget"
      waitMs="0"
      waitType="debounce"
    />
  </RetoolAIQuery>
  <JavascriptQuery
    id="AIparse"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("../lib/AIparse.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  >
    <Event
      event="success"
      method="setValue"
      params={{ map: { value: "{{ AIparse.data.recommendation_action }}" } }}
      pluginId="recommendedActionSelect"
      type="widget"
      waitMs="0"
      waitType="debounce"
    />
  </JavascriptQuery>
  <SqlQueryUnified
    id="getOrderDetails"
    notificationDuration={4.5}
    query={include("../lib/getOrderDetails.sql", "string")}
    resourceDisplayName="retool_db"
    resourceName="4973ade7-9157-4d4c-acd2-765a11aa7561"
    showSuccessToaster={false}
  />
  <SqlQueryUnified
    id="getCustomerDetails"
    notificationDuration={4.5}
    query={include("../lib/getCustomerDetails.sql", "string")}
    resourceDisplayName="retool_db"
    resourceName="4973ade7-9157-4d4c-acd2-765a11aa7561"
    showSuccessToaster={false}
  />
  <SqlQueryUnified
    id="getCustomerRefundMetrics"
    notificationDuration={4.5}
    query={include("../lib/getCustomerRefundMetrics.sql", "string")}
    resourceDisplayName="retool_db"
    resourceName="4973ade7-9157-4d4c-acd2-765a11aa7561"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="collectDecision"
    notificationDuration={4.5}
    query={include("../lib/collectDecision.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <Function
    id="isDecisionFormInvalid"
    funcBody={include("../lib/isDecisionFormInvalid.js", "string")}
  />
  <RetoolTableQuery
    id="saveRefundDecision"
    actionType="UPDATE_BY"
    changeset={
      '[{"key":"final_action","value":"{{ recommendedActionSelect.value }}"},{"key":"status","value":"{{ recommendedActionSelect.value !== \\"no_refund\\" ? \\"Completed\\" : \\"Rejected\\" }}"},{"key":"ai_recommendation","value":"{{ AIparse.data.recommendation_action || null }}"},{"key":"reason","value":"{{ internalNotesTextArea.value || table1.selectedSourceRow.reason }}"}]'
    }
    doNotThrowOnNoOp={true}
    filterBy={
      '[{"key":"refund_id","operation":"=","value":"{{ table1.selectedSourceRow.refund_id }}"}]'
    }
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    resourceDisplayName="retool_db"
    resourceName="4973ade7-9157-4d4c-acd2-765a11aa7561"
    showSuccessToaster={false}
    tableName="galapagos_refunds"
  >
    <Event
      event="success"
      method="run"
      params={{
        map: {
          src: "utils.showNotification({ title: 'Saved', description: 'Decision saved successfully.', notificationType: 'success' });\ngetRefunds.trigger();\nclearRecommendationForm.trigger();",
        },
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
  </RetoolTableQuery>
  <JavascriptQuery
    id="clearRecommendationForm"
    notificationDuration={4.5}
    query={include("../lib/clearRecommendationForm.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <Include src="./splitPaneFrame1.rsx" />
  <Frame
    id="$main11"
    enableFullBleed={false}
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    sticky={null}
    type="main"
  >
    <Button
      id="button35"
      iconBefore="bold/interface-arrows-left-circle-1-alternate"
      marginType="normal"
      style={{
        ordered: [{ border: "rgb(217, 217, 217)" }, { borderRadius: "24px" }],
      }}
      styleVariant="outline"
      text="Back To Home"
    >
      <Event
        event="click"
        method="openPage"
        params={{
          options: { map: { passDataWith: "urlParams" } },
          pageName: "internal_homepage",
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Include src="./container36.rsx" />
  </Frame>
</Screen>
