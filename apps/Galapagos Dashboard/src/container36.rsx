<Container
  id="container36"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  padding="12px"
  showBody={true}
  showHeader={true}
  style={{ map: { boxShadow: "mediumElevation" } }}
>
  <Header>
    <Text id="text115" value="## Refund Requests" verticalAlign="center" />
    <Button
      id="button36"
      iconBefore="bold/interface-text-formatting-filter-2-alternate"
      marginType="normal"
      style={{
        ordered: [{ border: "rgb(217, 217, 217)" }, { borderRadius: "24px" }],
      }}
      styleVariant="outline"
      text="Clear Filters"
    >
      <Event
        event="click"
        method="clearValue"
        params={{}}
        pluginId="date1"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        event="click"
        method="clearValue"
        params={{}}
        pluginId="multiselect1"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        event="click"
        method="clearValue"
        params={{}}
        pluginId="textInput1"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <View id="00030" viewKey="View 1">
    <Multiselect
      id="multiselect1"
      emptyMessage="{{ i18n.default('multiselect_no_options') }}"
      itemMode="static"
      label="Refund Status"
      labelPosition="top"
      overlayMaxHeight={375}
      placeholder="{{ i18n.default('multiselect_placeholder') }}"
      showSelectionIndicator={true}
      wrapTags={true}
    >
      <Option id="00030" value="Completed" />
      <Option id="00031" value="Pending" />
      <Option id="00032" value="Rejected" />
    </Multiselect>
    <TextInput
      id="textInput1"
      label="Search"
      labelPosition="top"
      placeholder="{{ i18n.default('text_input_placeholder') }}"
    />
    <Date
      id="date1"
      dateFormat="MMM d, yyyy"
      datePlaceholder="{{ self.dateFormat.toUpperCase() }}"
      iconBefore="bold/interface-calendar"
      label="Refund Date"
      labelPosition="top"
    />
    <Table
      id="table1"
      autoColumnWidth={true}
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ getRefunds.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: "0" }}
      emptyMessage="{{ i18n.default('no_rows_found') }}"
      enableSaveActions={true}
      primaryKeyColumnId="41739"
      rowHeight="small"
      searchTerm="{{ textInput1.value }}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      toolbarPosition="bottom"
    >
      <Column
        id="41739"
        alignment="right"
        editable={false}
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="id"
        label="ID"
        placeholder="Enter value"
        position="center"
        size={30.890625}
        summaryAggregationMode="none"
      />
      <Column
        id="43cd4"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        key="refund_id"
        label="Refund ID"
        placeholder="Enter value"
        position="center"
        size={71.53125}
        summaryAggregationMode="none"
      />
      <Column
        id="e3464"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        key="order_id"
        label="Order ID"
        placeholder="Enter value"
        position="center"
        size={63.46875}
        summaryAggregationMode="none"
      />
      <Column
        id="03f6a"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="customer_id"
        label="Customer ID"
        placeholder="Enter value"
        position="center"
        size={86.484375}
        summaryAggregationMode="none"
      />
      <Column
        id="26acb"
        alignment="left"
        format="date"
        groupAggregationMode="none"
        key="refund_date"
        label="Refund date"
        placeholder="Enter value"
        position="center"
        size={92.734375}
        summaryAggregationMode="none"
      />
      <Column
        id="9368e"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="currency"
        formatOptions={{
          currency: "USD",
          currencySign: "standard",
          notation: "standard",
          showSeparators: true,
          currencyDisplay: "symbol",
        }}
        groupAggregationMode="sum"
        key="refund_amount"
        label="Refund amount"
        placeholder="Enter value"
        position="center"
        size={102.453125}
        summaryAggregationMode="none"
      />
      <Column
        id="803b3"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        key="reason"
        label="Reason"
        placeholder="Enter value"
        position="center"
        size={240.984375}
        summaryAggregationMode="none"
      />
      <Column
        id="94d7f"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="agent_id"
        label="Agent ID"
        placeholder="Enter value"
        position="center"
        size={64.96875}
        summaryAggregationMode="none"
      />
      <Column
        id="cce5a"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="agent_name"
        label="Agent name"
        placeholder="Enter value"
        position="center"
        size={114.453125}
        summaryAggregationMode="none"
      />
      <Column
        id="b48bf"
        alignment="left"
        format="tag"
        formatOptions={{
          automaticColors: false,
          color:
            '{{\n  item === "Completed"\n    ? "#18572e"      // base green\n    : item === "Pending"\n    ? "#67a07b"      // lighter green\n    : item === "Rejected"\n    ? "#4a6b55"      // muted dark green\n    : "#18572e"      // default fallback\n}}',
        }}
        groupAggregationMode="none"
        key="status"
        label="Status"
        placeholder="Select option"
        position="center"
        referenceId="status"
        size={94.203125}
        summaryAggregationMode="none"
        valueOverride="{{ item }}"
      />
      <Column
        id="cf44a"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        hidden="true"
        key="ai_recommendation"
        label="Ai recommendation"
        placeholder="Select option"
        position="center"
        size={188.234375}
        summaryAggregationMode="none"
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="09ba4"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        hidden="true"
        key="final_action"
        label="Final action"
        placeholder="Select option"
        position="center"
        size={175.203125}
        summaryAggregationMode="none"
        valueOverride="{{ _.startCase(item) }}"
      />
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="{{ i18n.default('filter') }}"
        type="filter"
      />
      <ToolbarButton
        id="3c"
        icon="bold/interface-download-button-2"
        label="{{ i18n.default('download') }}"
        type="custom"
      >
        <Event
          event="clickToolbar"
          method="exportData"
          pluginId="table1"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <ToolbarButton
        id="4d"
        icon="bold/interface-arrows-round-left"
        label="{{ i18n.default('refresh') }}"
        type="custom"
      >
        <Event
          event="clickToolbar"
          method="refresh"
          pluginId="table1"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <Event
        event="selectRow"
        method="run"
        params={{ map: { src: "clearRecommendationForm.trigger();" } }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        event="selectRow"
        method="setHidden"
        params={{}}
        pluginId="image14"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Table>
  </View>
</Container>
