// Documentation:
//   Collects the current recommendation decision values for submission, gathering data from the selected refund,
//   user inputs, and AI analysis results into a structured payload object.
// Returns:
//   {
//     refund_id: number | null // The ID of the selected refund
//     order_id: number | null // The ID of the associated order
//     customer_id: number | null // The ID of the customer
//     recommendation_action: string | null // The recommended action selected by the user
//     internal_notes: string // Internal notes entered by the user
//     customer_message: string // Customer-facing message entered by the user
//     ai_rationale: string // AI-generated rationale for the recommendation
//     ai_policy_considerations: string // AI-identified policy considerations
//     ai_risk_flags: string // AI-identified risk flags
//     ai_uncertainties: string // AI-identified uncertainties
//   }

const payload = {
  refund_id: table1.selectedSourceRow?.refund_id || null,
  order_id: table1.selectedSourceRow?.order_id || null,
  customer_id: table1.selectedSourceRow?.customer_id || null,
  recommendation_action: recommendedActionSelect.value || null,
  internal_notes: internalNotesTextArea.value || '',
  customer_message: customerMessageTextArea.value || '',
  ai_rationale: AIparse.data?.rationale || '',
  ai_policy_considerations: AIparse.data?.policy_considerations || '',
  ai_risk_flags: AIparse.data?.risk_flags || '',
  ai_uncertainties: AIparse.data?.uncertainties || '' };


return payload;