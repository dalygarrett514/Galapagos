<Container
  id="orderDetailsContainer"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  heightType="fixed"
  padding="12px"
  showBody={true}
  showHeader={true}
  style={{ map: { boxShadow: "mediumElevation" } }}
>
  <Header>
    <Text
      id="orderDetailsTitle"
      value="### Order Details"
      verticalAlign="center"
    />
  </Header>
  <View id="00030" viewKey="View 1">
    <Statistic
      id="orderTotalStatistic"
      currency="USD"
      decimalPlaces={2}
      formattingStyle="currency"
      label="Total Amount"
      labelCaption="Order Amount"
      positiveTrend="{{ self.value >= 0 }}"
      secondaryCurrency="USD"
      secondaryDecimalPlaces={0}
      secondaryFormattingStyle="percent"
      secondaryPositiveTrend="{{ self.secondaryValue >= 0 }}"
      secondaryShowSeparators={true}
      secondarySignDisplay="trendArrows"
      secondaryValue=""
      showSeparators={true}
      value="{{ Number(_.get(formatDataAsArray(getOrderDetails.data)[0] || {}, 'total_amount') || 0) }}"
    />
    <Statistic
      id="itemCountStatistic"
      currency="USD"
      decimalPlaces={0}
      label="Item Count"
      labelCaption="Order Items"
      positiveTrend="{{ self.value >= 0 }}"
      secondaryCurrency="USD"
      secondaryDecimalPlaces={0}
      secondaryFormattingStyle="percent"
      secondaryPositiveTrend="{{ self.secondaryValue >= 0 }}"
      secondaryShowSeparators={true}
      secondarySignDisplay="trendArrows"
      secondaryValue=""
      showSeparators={true}
      value="{{ Number(_.get(formatDataAsArray(getOrderDetails.data)[0] || {}, 'item_count') || 0) }}"
    />
    <Divider id="divider1" />
    <KeyValue
      id="orderDetailsKeyValue"
      data="{{ (() => { const o = formatDataAsArray(getOrderDetails.data)[0] || {}; const high = Number(o.total_amount || 0) > 200; return { 'Order date': o.order_date, 'Total amount': o.total_amount, 'Item count': o.item_count, 'Status': o.order_status, 'Channel': o.channel, 'Payment method': o.payment_method, 'High value order': high ? 'Yes' : 'No' }; })() }}"
      editIcon="bold/interface-edit-pencil"
      enableSaveActions={true}
      groupLayout="singleColumn"
      itemLabelPosition="top"
      labelWrap={true}
    >
      <Property
        id="Order date"
        editable="false"
        editableOptions={{}}
        format="date"
        formatOptions={{}}
        hidden="false"
        label="Order Date"
      />
      <Property
        id="Total amount"
        editable="false"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        hidden="true"
        label="Total amount"
      />
      <Property
        id="Item count"
        editable="false"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        hidden="true"
        label="Item count"
      />
      <Property
        id="Status"
        editable="false"
        editableOptions={{ spellCheck: false }}
        format="string"
        formatOptions={{}}
        hidden="false"
        label="Status"
      />
      <Property
        id="Channel"
        editable="false"
        editableOptions={{ spellCheck: false }}
        format="string"
        formatOptions={{}}
        hidden="false"
        label="Channel"
      />
      <Property
        id="Payment method"
        editable="false"
        editableOptions={{ spellCheck: false }}
        format="string"
        formatOptions={{}}
        hidden="false"
        label="Payment Method"
      />
      <Property
        id="High value order"
        editable="false"
        editableOptions={{ spellCheck: false }}
        format="string"
        formatOptions={{}}
        hidden="false"
        label="High Value Order"
      />
    </KeyValue>
    <Divider id="divider2" />
    <Text id="text116" value="**Status**" verticalAlign="center" />
    <Status
      id="highValueBadge"
      itemMode="static"
      value="{{table1.selectedRow.status}}"
    >
      <Option
        id="00030"
        color="{{ theme.success }}"
        icon="bold/interface-validation-check-circle"
        label="{{ i18n.default('Completed') }}"
        value="Completed"
      />
      <Option
        id="00031"
        color="{{ theme.warning }}"
        icon="bold/interface-alert-warning-circle"
        label="{{ i18n.default('Pending') }}"
        value="Pending"
      />
      <Option
        id="00032"
        color="{{ theme.danger }}"
        icon="bold/interface-delete-circle"
        label="{{ i18n.default('Rejected') }}"
        value="Rejected"
      />
    </Status>
  </View>
</Container>
