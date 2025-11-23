<Container
  id="customerDetailsContainer"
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
      id="customerDetailsTitle"
      value="### Customer Details"
      verticalAlign="center"
    />
  </Header>
  <View id="00030" viewKey="View 1">
    <Statistic
      id="totalRefundsStatistic"
      currency="USD"
      decimalPlaces={0}
      label="Total Refunds"
      labelCaption="To Date"
      positiveTrend="{{ self.value >= 0 }}"
      secondaryCurrency="USD"
      secondaryDecimalPlaces={0}
      secondaryFormattingStyle="percent"
      secondaryPositiveTrend="{{ self.secondaryValue >= 0 }}"
      secondaryShowSeparators={true}
      secondaryValue=""
      showSeparators={true}
      value="{{ Number((getCustomerRefundMetrics.data.total_refunds || [0])[0]) }}"
    />
    <Statistic
      id="refundRateStatistic"
      currency="USD"
      decimalPlaces={2}
      enableTrend={true}
      formattingStyle="percent"
      label="Refund Rate"
      labelCaption="Share of Orders Refunded"
      positiveTrend="{{ self.value*100 < 10 }}"
      secondaryCurrency="USD"
      secondaryDecimalPlaces={2}
      secondaryEnableTrend={true}
      secondaryFormattingStyle="percent"
      secondaryPositiveTrend="{{ self.secondaryValue >= 0 }}"
      secondaryShowSeparators={true}
      secondarySignDisplay="trendArrows"
      secondaryValue="{{ (() => { const refunded = Number((getCustomerRefundMetrics.data.prev_refunded_orders_distinct || [0])[0]); const total = Number((getCustomerRefundMetrics.data.prev_total_orders || [0])[0]); if (!total) return null; return (refunded / total); })() }}"
      showSeparators={true}
      value="{{ (() => { const refunded = Number((getCustomerRefundMetrics.data.refunded_orders_distinct || [0])[0]); const total = Number((getCustomerRefundMetrics.data.total_orders || [0])[0]); if (!total) return 0; return (refunded / total); })() }}"
    />
    <Divider id="divider3" />
    <KeyValue
      id="customerDetailsKeyValue"
      data="{{ (() => { const c = formatDataAsArray(getCustomerDetails.data)[0] || {}; const name = [c.first_name, c.last_name].filter(Boolean).join(' '); const cityState = [c.city, c.state].filter(Boolean).join(', '); return { 'Name': name, 'Email': c.email, 'Loyalty tier': c.loyalty_tier, 'City/State': cityState, 'Total spend': c.total_spend, 'Orders count': c.orders_count, 'Customer since': c.created_at }; })() }}"
      editIcon="bold/interface-edit-pencil"
      enableSaveActions={true}
      groupLayout="singleColumn"
      itemLabelPosition="top"
      labelWrap={true}
    >
      <Property
        id="Name"
        editable="false"
        editableOptions={{ spellCheck: false }}
        format="string"
        formatOptions={{}}
        hidden="false"
        label="Name"
      />
      <Property
        id="Email"
        editable="false"
        editableOptions={{}}
        format="link"
        formatOptions={{ showUnderline: "hover" }}
        hidden="false"
        label="Email"
      />
      <Property
        id="City/State"
        editable="false"
        editableOptions={{ spellCheck: false }}
        format="string"
        formatOptions={{}}
        hidden="false"
        label="Location"
      />
      <Property
        id="Loyalty tier"
        editable="false"
        editableOptions={{ spellCheck: false }}
        format="string"
        formatOptions={{}}
        hidden="false"
        label="Loyalty Tier"
      />
      <Property
        id="Total spend"
        editable="false"
        editableOptions={{ showStepper: true }}
        format="currency"
        formatOptions={{
          currency: "USD",
          currencySign: "standard",
          notation: "standard",
          showSeparators: true,
          currencyDisplay: "symbol",
        }}
        hidden="false"
        label="Total Spend"
      />
      <Property
        id="Orders count"
        editable="false"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        hidden="false"
        label="Orders Count"
      />
      <Property
        id="Customer since"
        editable="false"
        editableOptions={{}}
        format="date"
        formatOptions={{}}
        hidden="false"
        label="Customer Since"
      />
    </KeyValue>
  </View>
</Container>
