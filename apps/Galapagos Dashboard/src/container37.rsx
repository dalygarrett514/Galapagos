<Container
  id="container37"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  hidden={'{{ !(table1.selectedRow.status == "Pending") }}'}
  hoistFetching={true}
  padding="12px"
  showBody={true}
  showFooter={true}
  showHeader={true}
  style={{ map: { boxShadow: "mediumElevation" } }}
>
  <Header>
    <Text
      id="containerTitle31"
      value="#### Refund Action"
      verticalAlign="center"
    />
    <Button
      id="button37"
      iconBefore="bold/image-flash-2-alternate"
      marginType="normal"
      style={{
        ordered: [{ border: "rgb(217, 217, 217)" }, { borderRadius: "24px" }],
      }}
      styleVariant="outline"
      text="AI Recommendation"
    >
      <Event
        event="click"
        method="trigger"
        params={{
          map: {
            options: {
              object: {
                onSuccess: null,
                onFailure: null,
                additionalScope: null,
              },
            },
          },
        }}
        pluginId="AIrecommendation"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        event="click"
        method="setHidden"
        params={{ map: { hidden: false } }}
        pluginId="image14"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <View id="00030" viewKey="View 1">
    <Image
      id="image14"
      fit="contain"
      hidden="true"
      horizontalAlign="center"
      src="https://media.tenor.com/iwlEtmR4BCcAAAAj/loading-gif.gif"
    />
    <Select
      id="recommendedActionSelect"
      allowDeselect={true}
      data="{{ [ { label: 'Full Refund', value: 'full_refund' }, { label: 'Partial Refund', value: 'partial_refund' }, { label: 'Discount Only', value: 'discount_only' }, { label: 'No Refund', value: 'no_refund' } ] }}"
      emptyMessage="No options"
      hidden="{{ AIrecommendation.isFetching }}"
      label="Recommended Action"
      labelPosition="top"
      labels="{{ item.label }}"
      overlayMaxHeight={375}
      placeholder="Select an action"
      searchMode="caseInsensitive"
      showClear={true}
      showSelectionIndicator={true}
      value=""
      values="{{ item.value }}"
    />
    <Divider id="divider4" hidden={'{{ uncertaintiesText.value == "" }}'} />
    <Text
      id="rationaleHeading"
      hidden={'{{ rationaleText.value == "" }}'}
      value="**Rationale**"
      verticalAlign="center"
    />
    <Text
      id="rationaleText"
      hidden={'{{ rationaleText.value == "" }}'}
      value="{{ AIparse.data.rationale || '' }}"
      verticalAlign="center"
    />
    <Text
      id="policyHeading"
      hidden={'{{ policyText.value == "" }}'}
      value="**Policy considerations**"
      verticalAlign="center"
    />
    <Text
      id="policyText"
      hidden={'{{ policyText.value == "" }}'}
      value="{{ AIparse.data.policy_considerations || '' }}"
      verticalAlign="center"
    />
    <Text
      id="riskHeading"
      hidden={'{{ riskText.value == "" }}'}
      value="**Risk flags**"
      verticalAlign="center"
    />
    <Text
      id="riskText"
      hidden={'{{ riskText.value == "" }}'}
      value="{{ AIparse.data.risk_flags || '' }}"
      verticalAlign="center"
    />
    <Text
      id="uncertaintiesHeading"
      hidden={'{{ uncertaintiesText.value == "" }}'}
      value="**Uncertainties**"
      verticalAlign="center"
    />
    <Text
      id="uncertaintiesText"
      hidden={'{{ uncertaintiesText.value == "" }}'}
      value="{{ AIparse.data.uncertainties || '' }}"
      verticalAlign="center"
    />
    <Divider id="divider5" hidden="{{ AIrecommendation.isFetching }}" />
    <TextArea
      id="internalNotesTextArea"
      autoResize={true}
      hidden="{{ AIrecommendation.isFetching }}"
      label="Internal Notes"
      labelPosition="top"
      minLines={2}
      placeholder="Add context for internal use only"
      value="{{ AIparse.data.internal_notes || '' }}"
    />
    <TextArea
      id="customerMessageTextArea"
      autoResize={true}
      hidden="{{ AIrecommendation.isFetching }}"
      label="Customer Message"
      labelPosition="top"
      minLines={2}
      placeholder="Edit the message to send to the customer"
      value="{{ AIparse.data.customer_message || '' }}"
    />
  </View>
  <Footer>
    <Button
      id="submitRecommendationButton"
      disabled="{{ isDecisionFormInvalid.value }}"
      text="Submit Decision"
    >
      <Event
        event="click"
        method="run"
        params={{
          map: {
            src: "saveRefundDecision.trigger({\n  onSuccess: () => {\n    utils.showNotification({ title: 'Saved', description: 'Decision saved successfully.', notificationType: 'success' });\n    getRefunds.trigger();\n  },\n  onFailure: () => {\n    utils.showNotification({ title: 'Error', description: 'Could not save decision.', notificationType: 'error' });\n  }\n});",
          },
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</Container>
