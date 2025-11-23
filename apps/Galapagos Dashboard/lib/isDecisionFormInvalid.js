const action = {{ recommendedActionSelect.value }};
const message = {{ customerMessageTextArea.value }}?.trim() || '';
const missingAction = !action;
const needsMessage = action && action !== 'No Refund' && message.length === 0;
return missingAction || needsMessage;