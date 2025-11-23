<Container
  id="container32"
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
      id="containerTitle27"
      value="#### Container title"
      verticalAlign="center"
    />
  </Header>
  <View id="34394" viewKey="View 1">
    <Text id="text105" value="## Refund Manager" verticalAlign="center" />
    <Icon
      id="icon1"
      horizontalAlign="center"
      icon="bold/interface-alert-information-circle-alternate"
      margin="12px 12px"
      style={{ ordered: [] }}
    />
    <Text
      id="text4"
      heightType="fixed"
      overflowType="hidden"
      value="**A unified tool to quickly resolve refund requests with standardized workflows, automated data lookup, and AI-assisted recommendations.**"
      verticalAlign="center"
    />
    <Spacer id="spacer22" />
    <Image
      id="image7"
      fit="contain"
      heightType="fixed"
      horizontalAlign="center"
      retoolStorageFileId="29a3a5ca-199b-4cb1-afba-21e30f5a5278"
      src="https://picsum.photos/id/1025/800/600"
      srcType="retoolStorageFileId"
    />
  </View>
  <Event
    event="click"
    method="openPage"
    params={{
      ordered: [
        { options: { ordered: [{ passDataWith: "urlParams" }] } },
        { pageName: "refunds" },
      ],
    }}
    pluginId=""
    type="util"
    waitMs="0"
    waitType="debounce"
  />
</Container>
