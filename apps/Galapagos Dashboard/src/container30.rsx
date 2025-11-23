<Container
  id="container30"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  heightType="fixed"
  margin="4px 28px"
  overflowType="hidden"
  padding="20px"
  showBody={true}
>
  <Header>
    <Text
      id="containerTitle25"
      value="#### Container title"
      verticalAlign="center"
    />
  </Header>
  <View id="34394" viewKey="View 1">
    <Text id="text106" value="## Order Investigation" verticalAlign="center" />
    <Icon
      id="icon11"
      horizontalAlign="center"
      icon="bold/interface-alert-information-circle-alternate"
      margin="12px 12px"
    >
      <Event
        event="click"
        method="show"
        params={{ ordered: [] }}
        pluginId="modalFrame5"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Icon>
    <Text
      id="text107"
      heightType="fixed"
      overflowType="hidden"
      value="**A centralized tool to quickly investigate suspicious orders, customer history, and delivery anomalies in one place.**"
      verticalAlign="center"
    />
    <Spacer id="spacer23" />
    <Image
      id="image12"
      fit="contain"
      heightType="fixed"
      horizontalAlign="center"
      retoolStorageFileId="297f5322-d88e-4ab7-afe9-45e944343252"
      src="https://picsum.photos/id/1025/800/600"
      srcType="retoolStorageFileId"
    />
  </View>
</Container>
