<Frame
  id="$header"
  enableFullBleed={null}
  isHiddenOnDesktop={false}
  isHiddenOnMobile={true}
  padding="8px 12px"
  sticky={true}
  style={{ map: { "primary-surface": "tokens/42bd107c" } }}
  type="header"
>
  <Image
    id="image1"
    fit="contain"
    heightType="fixed"
    retoolStorageFileId="83fb1c54-0d68-4754-b91f-ca189d8b716d"
    src="https://picsum.photos/id/1025/800/600"
    srcType="retoolStorageFileId"
  />
  <Container
    id="container17"
    footerPadding="4px 12px"
    footerPaddingType="normal"
    headerPadding="4px 12px"
    headerPaddingType="normal"
    margin="0"
    marginType="none"
    padding="0"
    paddingType="none"
    showBody={true}
    showBorder={false}
    style={{ map: { background: "tokens/42bd107c" } }}
  >
    <View id="5cefa" viewKey="View 1">
      <Button
        id="button32"
        iconBefore="bold/interface-alert-alarm-bell-1-alternate"
        marginType="normal"
        style={{
          ordered: [{ border: "rgb(217, 217, 217)" }, { borderRadius: "24px" }],
        }}
        styleVariant="outline"
      />
      <Image
        id="circularImage1"
        aspectRatio={1}
        fit="contain"
        heightType="fixed"
        horizontalAlign="center"
        retoolStorageDynamicInput={true}
        retoolStorageFileId={
          '{{ switch1.value == true ? "cbf71604-f5dc-4651-b2de-4afa0ad2ee8b" : "43c951a6-d2ef-4564-b0de-60e630a63ced" }}'
        }
        src="https://picsum.photos/id/1062/800/800"
        srcType="retoolStorageFileId"
        style={{ borderRadius: "50%", borderColor: "primary" }}
      >
        <Event
          event="click"
          method="toggle"
          params={{}}
          pluginId="switch1"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </Image>
      <Button
        id="button33"
        iconBefore="bold/interface-content-book-open-alternate"
        marginType="normal"
        style={{
          ordered: [{ border: "rgb(217, 217, 217)" }, { borderRadius: "24px" }],
        }}
        styleVariant="outline"
      />
      <Button
        id="button34"
        iconBefore="bold/mail-chat-bubble-square-question-alternate"
        marginType="normal"
        style={{
          ordered: [{ border: "rgb(217, 217, 217)" }, { borderRadius: "24px" }],
        }}
        styleVariant="outline"
        text="{{ _.upperFirst(i18n.t('support'))}}"
      />
    </View>
  </Container>
  <Switch id="switch1" hidden="true" label="Persona" />
</Frame>
