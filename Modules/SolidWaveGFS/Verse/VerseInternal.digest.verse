<#
Copyright Epic Games, Inc. All Rights Reserved.
#################################################
Generated Digest of Verse API
DO NOT modify this manually!
Generated from build: ++Fortnite+Release-44.10-CL-61568780
#################################################
#>

AgentGroup<public> := module {
  @available { MinUploadedAtFNVersion := 4400 }
  SignalTeamEventInternal<epic_internal><native>(
    Event: event(agent_group_interface(member_info_interface)),
    Team: agent_group_interface(member_info_interface)
  )<transacts>: void

  @available { MinUploadedAtFNVersion := 4000 }
  # Base class for all errors returned from agent_group.AddMember.
  add_member_error<public><native> := class<computes> {}

  @available { MinUploadedAtFNVersion := 4000 }
  # An agent group is defined as a set of agents that share a common ownership.
  # This class stores agents and specific information about each member via the
  # member_info type provided.
  agent_group<public><native>(member_info: subtype(member_info_interface)) := class<unique>(
    agent_group_interface(member_info)
  ) {
    # Adds `Agent` to this agent group with `MemberInfo`, and signals
    # `AddMemberEvent`. If `Agent` is already a member, replaces its member info
    # with `MemberInfo` and signals `MemberInfoChangeEvent`. Returns `void` if
    # the add or replacement is successful, or an error if it fails.
    AddMember<public>(Agent: agent, MemberInfo: member_info)<transacts>: result(void, add_member_error) = external {}

    # Signalled whenever an agent successfully joins this agent group. Passes in
    # the agent that joined along with their member_info.
    AddMemberEvent<final><override><native>: listenable(tuple(agent, member_info)) = external {}

    AddMemberInternal<epic_internal><final><native_callable>(
      Agent: agent,
      MemberInfo: member_info
    )<transacts>: result(void, add_member_error) = external {}

    (/Verse.org/AgentGroup/agent_group:)AgentGroup_agent_group_Variance<private>(
      : member_info,
      : member_info,
      : member_info,
      : member_info,
      : member_info
    ): tuple(member_info, member_info, member_info, member_info) = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    (/Verse.org/AgentGroup/agent_group:)AgentGroup_agent_group_Variance_Inherited<private>(): tuple(
      member_info,
      member_info,
      member_info,
      member_info
    ) = external {}

    # Get the members of this agent group with their member info
    GetMemberMap<override><native_callable>()<reads>: [agent]member_info = external {}

    # Signalled whenever the MemberInfo class is re-instantiated for a given
    # agent. Passes in the agent that was updated along with their
    # new member_info.
    MemberInfoChangeEvent<final><override><native>: listenable(tuple(agent, member_info)) = external {}

    # Attempt to remove the given agent from this agent group. This function
    # returns a result that will either succeed or return an error.
    RemoveMember<public>(Agent: agent)<transacts>: result(void, remove_member_error) = external {}

    # Signalled whenever an agent successfully leaves this agent group. Passes
    # in the agent that left along with their member_info.
    RemoveMemberEvent<final><override><native>: listenable(tuple(agent, member_info)) = external {}

    RemoveMemberInternal<epic_internal><final><native_callable>(
      Agent: agent
    )<transacts>: result(void, remove_member_error) = external {}

    var (/Verse.org/AgentGroup/agent_group:)AgentGroup_agent_group_VarVariance<private>: ?tuple(
      member_info
    ) = external {}

    var<private> MemberMap<epic_internal><native>: [agent]member_info = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # Interface that defines a class as providing an agent group.
  agent_group_interface<public><native>(member_info: subtype(member_info_interface)) := interface<unique> {
    # Signalled whenever an agent successfully joins this agent group. Passes in
    # the agent that joined along with their member_info.
    AddMemberEvent<public>: listenable(tuple(agent, member_info))

    (/Verse.org/AgentGroup/agent_group_interface:)AgentGroup_agent_group_interface_Variance<private>(): tuple(
      member_info,
      member_info,
      member_info,
      member_info
    ) = external {}

    # Get the members of this agent group with their member info
    GetMemberMap<public><native_callable>()<reads>: [agent]member_info

    # Signalled whenever the MemberInfo class is re-instantiated for a given
    # agent. Passes in the agent that was updated along with their
    # new member_info.
    MemberInfoChangeEvent<public>: listenable(tuple(agent, member_info))

    # Signalled whenever an agent successfully leaves this agent group. Passes
    # in the agent that left along with their member_info.
    RemoveMemberEvent<public>: listenable(tuple(agent, member_info))
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # An event sent up the scene graph to find the teams that own this entity,
  # directly or through its ancestors.
  find_owning_teams_event<epic_internal><native> := class(scene_event) {
    # Adds `Team` to the event, unless it was already added, so a team that owns
    # more than one entity in the hierarchy is listed once. Called by each
    # entity that replies.
    Add<public>(Team: agent_group_interface(member_info_interface)): void = external {}

    # Owning teams found by the event.
    var<private> OwningTeams<public><native>: []agent_group_interface(member_info_interface) = external {}
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # An event sent up the scene graph to find team collections. Each
  # `team_collection` that receives the event replies with `Add`.
  find_team_collection_event<epic_internal> := class(scene_event) {
    # Adds `TeamCollection` to the event, unless it was already added, so each
    # collection is listed once. Called by each entity that replies.
    Add<public>(TeamCollection: team_collection): void = external {}

    # Team collections found by the event.
    var<private> TeamCollections<public>: []team_collection = external {}
  }

  using { /Verse.org/Native }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  # Verse path: /Verse.org/AgentGroup
  @available { MinUploadedAtFNVersion := 4000 }
  # Interface that defines a class as being usable as member info in an
  # agent group
  member_info_interface<public><native> := interface {}

  @available { MinUploadedAtFNVersion := 4400 }
  # An event sent down the scene graph when an entity's owning team changes.
  # Receivers should send `find_owning_teams_event` to get their current owning
  # teams, which may be unchanged. Entities and components are not sent this
  # event when they are added to the scene, so they should also send
  # `find_owning_teams_event` then.
  owning_team_changed_event<epic_internal><native> := class(scene_event) {}

  @available { MinUploadedAtFNVersion := 4000 }
  # Base class for all errors returned from agent_group.RemoveMember.
  remove_member_error<public><native> := class<computes> {}

  @available { MinUploadedAtFNVersion := 4400 }
  # A collection of `agent_group_interface` implementors. Implement this to
  # define a set of related teams. A team can belong to more than
  # one collection.
  team_collection<epic_internal><native> := interface<unique> {
    # Adds `Team` to this collection. Returns `void` if the add is successful,
    # or an error if it fails, such as when `Team` is already in
    # this collection.
    AddTeam<public>(
      Team: agent_group_interface(member_info_interface)
    )<transacts>: result(void, team_collection_add_error)

    # Signalled whenever a team is successfully added to this collection. The
    # event contains the team that was added.
    AddTeamEvent<public><final>: listenable(agent_group_interface(member_info_interface)) = external {}

    GetTeamsInternal<epic_internal><final><native_callable>()<reads>: []agent_group_interface(
      member_info_interface
    ) = external {}

    # Removes `Team` from this collection. Returns `void` if the remove is
    # successful, or an error if it fails, such as when `Team` is not in
    # this collection.
    RemoveTeam<public>(
      Team: agent_group_interface(member_info_interface)
    )<transacts>: result(void, team_collection_remove_error)

    # Signalled whenever a team is successfully removed from this collection.
    # The event contains the team that was removed.
    RemoveTeamEvent<public><final>: listenable(agent_group_interface(member_info_interface)) = external {}

    # Signals `AddTeamEvent` with `Team`. Implementers call this after `Team` is
    # successfully added to this collection. Listeners are signalled when the
    # calling transaction commits, so an add that is rolled back is
    # never signalled.
    SignalAddTeamEvent<protected><final>(
      Team: agent_group_interface(member_info_interface)
    )<transacts>: void = external {}

    # Signals `RemoveTeamEvent` with `Team`. Implementers call this after `Team`
    # is successfully removed from this collection. Listeners are signalled when
    # the calling transaction commits, so a remove that is rolled back is
    # never signalled.
    SignalRemoveTeamEvent<protected><final>(
      Team: agent_group_interface(member_info_interface)
    )<transacts>: void = external {}

    SignalableAddTeamEvent<epic_internal><final>: event(agent_group_interface(member_info_interface)) = external {}

    SignalableRemoveTeamEvent<epic_internal><final>: event(agent_group_interface(member_info_interface)) = external {}

    # The related `agent_group_interface` teams.
    var<protected> Teams<public>: []agent_group_interface(member_info_interface)
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # Returned by `team_collection.AddTeam` when a team could not be added to
  # the collection.
  team_collection_add_error<epic_internal> := class<computes> {}

  @available { MinUploadedAtFNVersion := 4400 }
  # A team collection that lives on an entity.
  team_collection_component<epic_internal><native> := class<final_super>(component, team_collection) {
    # Adds `Team` to this collection. Override to limit which teams the
    # collection accepts, such as capping it at two teams.
    AddTeam<override>(
      Team: agent_group_interface(member_info_interface)
    )<transacts>: result(void, team_collection_add_error) = external {}

    # Replies to `find_team_collection_event` by adding this collection. Does
    # not consume the event, so collections higher in the hierarchy can
    # also reply.
    OnReceive<override>(SceneEvent: scene_event): logic = external {}

    # Removes `Team` from this collection.
    RemoveTeam<override>(
      Team: agent_group_interface(member_info_interface)
    )<transacts>: result(void, team_collection_remove_error) = external {}

    var Teams<override>: []agent_group_interface(member_info_interface) = external {}
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # Returned by `team_collection.RemoveTeam` when a team could not be removed
  # from the collection.
  team_collection_remove_error<epic_internal> := class<computes> {}

  @available { MinUploadedAtFNVersion := 4400 }
  # Returned by `team_ownership_component.AddTeam` when the entity could not be
  # owned by a team.
  team_ownership_add_error<epic_internal> := class<computes> {}

  @available { MinUploadedAtFNVersion := 4400 }
  # Tracks which teams an entity is owned by. Ownership is intended to be
  # one-way, the `agent_group_interface` does not know the entities it owns. If
  # a team needs to reference an entity, store the entity on the team itself.
  team_ownership_component<epic_internal><native> := class<final_super>(component) {
    # Adds `Team` to this entity's owners. Returns `void` if the add is
    # successful, or an error if it fails.
    AddTeam<public>(
      Team: agent_group_interface(member_info_interface)
    )<transacts>: result(void, team_ownership_add_error) = external {}

    OnAddedToSceneInternal<native><override>(): void

    # Replies to `find_owning_teams_event` by adding this component's teams.
    # Does not consume the event, so components higher in the hierarchy can
    # also reply.
    OnReceive<override>(SceneEvent: scene_event): logic = external {}

    OnRemovingFromSceneInternal<native><override>(): void

    # Removes `Team` from this entity's owners. Returns `void` if the remove is
    # successful, or an error if it fails.
    RemoveTeam<public>(
      Team: agent_group_interface(member_info_interface)
    )<transacts>: result(void, team_ownership_remove_error) = external {}

    # The teams this component's entity is owned by.
    var<protected> Teams<public><native>: []agent_group_interface(member_info_interface) = external {}
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # Returned by `team_ownership_component.RemoveTeam` when the entity's owning
  # team could not be removed.
  team_ownership_remove_error<epic_internal> := class<computes> {}
}

# Verse path: /Verse.org
# Module import path: /Verse.org/Assets
Assets<public> := module {
  # Create an asset reference to the given internal asset path
  MakeAsset<epic_internal><native>(asset_type: subtype(asset), AssetPath: string)<converges>: asset_type

  # Create a texture asset reference with dimensions sourced at
  # manifest-generation time
  MakeTextureAsset<epic_internal><native>(AssetPath: string, Width: float, Height: float)<converges>: texture

  animation_asset<epic_internal><native> := interface<epic_internal><computes> {}

  @predicts_compatible
  animation_sequence<public><native> := class<epic_internal><final><computes>(asset, animation_asset) {}

  @predicts_compatible
  asset<epic_internal><native> := class<epic_internal><computes> {
    GetAssetType<epic_internal><native>()<transacts><decides>: subtype(asset)

    InitializeNetworkReplication<epic_internal><native>()<transacts>: void

    SetPath<epic_internal><native>(InPath: string)<transacts>: void
  }

  @attribscope_class
  @attribscope_struct
  @attribscope_data
  asset_locus<epic_internal> := class<computes>(attribute) {
    Whence<epic_internal>: string
  }

  asset_proxy<epic_internal><constructor>(AssetProxy: string)<computes>: asset_proxy_attribute = external {}

  using { /Verse.org/Colors }
  using { /Verse.org/Native }
  using { /Verse.org/Simulation }
  @attribscope_class
  @customattribhandler
  asset_proxy_attribute<epic_internal> := class<internal><computes>(attribute) {}

  @predicts_compatible
  camera_rig_asset<epic_internal><native> := class<epic_internal><computes>(asset) {}

  @predicts_compatible
  client_asset<epic_internal><native> := class<epic_internal><abstract><computes>(asset) {}

  @available { MinUploadedAtFNVersion := 4100 }
  @predicts_compatible
  control_rig<epic_internal><native> := class<epic_internal><final>(asset, animation_asset) {}

  @available { MinUploadedAtFNVersion := 4100 }
  @predicts_compatible
  control_rig_blueprint<epic_internal><native> := class<epic_internal><final>(asset, animation_asset) {}

  @predicts_compatible
  font<epic_internal><native> := class<epic_internal><final><computes>(client_asset) {}

  # Interface that provides an icon.
  has_icon<public><native> := interface {
    @editable
    # A texture used as the 2D visual representation of this entity (e.g. an
    # icon or portrait).
    var Icon<public>: texture
  }

  image_dimensions<epic_internal><native> := interface<computes> {
    Height<epic_internal>: float

    Width<epic_internal>: float
  }

  input_action<public><native>(t: type) := class<epic_internal><allocates><unique><computes>(asset) {
    (/Verse.org/Assets/input_action:)Assets_input_action_Variance<private>(): tuple(t) = external {}

    @validator_ignore_access_specifiers
    Path<epic_internal><native>: string = external {}

    RequiredByCompiler<epic_internal>: ?t = external {}
  }

  @predicts_compatible
  input_mapping<public><native> := class<epic_internal><computes>(asset) {}

  @predicts_compatible
  landscape_mesh<epic_internal><native> := class<epic_internal><final><computes>(mesh) {}

  @predicts_compatible
  level<epic_internal><native> := class<epic_internal><final><computes>(asset) {}

  @predicts_compatible
  material<public><native> := class<epic_internal>(asset, property_changed_interface, material_like) {
    @transient
    MaterialPath<epic_internal><native>: string = external {}

    OnPropertyChangedFromVerse<native><override>(PropertyName: string)<transacts>: void

    SetColorProperty<epic_internal><native>(PropertyName: string, NewColor: color)<transacts>: void

    SetColorPropertyPreservingAlpha<epic_internal><native>(PropertyName: string, NewColor: color)<transacts>: void

    SetFloatProperty<epic_internal><native>(PropertyName: string, NewFloat: float)<transacts>: void

    SetTextureProperty<epic_internal><native>(PropertyName: string, NewTexture: texture)<transacts>: void
  }

  material_like<epic_internal><native> := interface<epic_internal><computes> {}

  @predicts_compatible
  material_with_property_bundle<epic_internal><native> := class(material) {
    LinkSharedPropertyBundles<epic_internal><native>()<transacts>: void
  }

  @predicts_compatible
  mesh<public><native> := class<epic_internal><computes>(asset) {}

  @predicts_compatible
  metasound<epic_internal><native> := class<epic_internal><final><computes>(client_asset) {}

  @predicts_compatible
  network_physics_settings_data<epic_internal><native> := class<epic_internal><computes>(asset) {}

  @available { MinUploadedAtFNVersion := 4400 }
  @predicts_compatible
  # A baked set of static mesh instances rendered and collided as a unit by
  # a `mesh_component`.
  packed_mesh<epic_internal><native> := class<epic_internal><final><computes>(mesh) {}

  # property_interface that will be generated in the digest from the Editable
  parameterized_property_interface<epic_internal><native> := class<unique>(property_changed_interface) {
    OnPropertyChangedFromVerse<native><override>(PropertyName: string)<transacts>: void

    @experimental
    # Implementation detail of the generated SetPredicts<PropertyName>
    # functions; prefer those, which add compile-time name and type checking.
    SetPredicts<epic_internal><native>(PropertyName: string, NewValue: any)<transacts><predicts>: void

    UE5Class<epic_internal><native>: property_interface_UE5_definition
  }

  @predicts_compatible
  particle_system<public><native> := class<epic_internal><final><computes>(client_asset) {}

  @predicts_compatible
  # The UClass generated by the PropertyInterface asset. It represents the
  # property_interface verse class but with UE5 properties.
  property_interface_UE5_definition<epic_internal><native> := class<final><computes>(asset) {}

  replicated_property_bundle<epic_internal><native> := class(property_changed_interface) {
    OnPropertyChangedFromVerse<native><override>(PropertyName: string)<transacts>: void
  }

  @predicts_compatible
  skeletal_mesh<epic_internal><native> := class<epic_internal><final><computes>(mesh) {}

  @predicts_compatible
  sound<epic_internal><native> := class<epic_internal><final><computes>(client_asset) {}

  @predicts_compatible
  sound_wave<public><native> := class<epic_internal><final><computes>(client_asset) {}

  @predicts_compatible
  texture<public><native> := class<epic_internal><final><computes>(texture_base, material_like, image_dimensions) {
    @validator_ignore_access_specifiers
    Height<native><override>: float = external {}

    @validator_ignore_access_specifiers
    Width<native><override>: float = external {}
  }

  @predicts_compatible
  texture_base<epic_internal><native> := class<epic_internal><computes>(asset) {}

  @available { MinUploadedAtFNVersion := 4240 }
  @predicts_compatible
  uaf_shared_variables<epic_internal><native> := class<epic_internal>(asset, animation_asset) {}

  @available { MinUploadedAtFNVersion := 4220 }
  @predicts_compatible
  uaf_system<epic_internal><native> := class<epic_internal><final>(asset, animation_asset) {}
}

Chat<public> := module {
  @available { MinUploadedAtFNVersion := 4000 }
  # Registers a `chat_channel` to the simulation this `entity` belongs to.
  # Fails if the channel's `agent_group` already has more members than the
  # channel type's limit.
  # * Voice Chat Max Size = 80 participants.
  # * Text Chat Max Size = 100 participants.
  (Entity: entity where MemberInfo: subtype(member_info_interface)).AddChatChannel<public><native>(
    Channel: chat_channel(MemberInfo)
  ): result(void, add_channel_error)

  @available { MinUploadedAtFNVersion := 4000 }
  # Deregisters a `chat_channel` from the simulation this `entity` belongs to.
  (Entity: entity where MemberInfo: subtype(member_info_interface)).RemoveChatChannel<public><native>(
    Channel: chat_channel(MemberInfo)
  ): result(void, remove_channel_error)

  @available { MinUploadedAtFNVersion := 4000 }
  # Unregisters and removes all members from all chat channels currently on
  # the simulation.
  (Entity: entity).ClearChatChannels<epic_internal><native>(): void

  @available { MinUploadedAtFNVersion := 4240 }
  # Returns the `text_channel`s registered on the simulation this `entity`
  # belongs to
  (Entity: entity).GetTextChannels<public><native>()<reads>: []text_channel(has_text_member_info)

  @available { MinUploadedAtFNVersion := 4000 }
  # Returns the `voice_channel`s registered on the simulation this `entity`
  # belongs to
  (Entity: entity).GetVoiceChannels<public><native>()<reads>: []voice_channel(has_voice_member_info)

  @available { MinUploadedAtFNVersion := 4000 }
  # Returns all the voice channels where the agent is part of the agent_group.
  (Entity: simulation_entity).GetVoiceChannelsForAgent<epic_internal><native>(
    Agent: agent
  ): []voice_channel(has_voice_member_info)

  @available { MinUploadedAtFNVersion := 4220 }
  GetDisplayableVoiceChannelName<epic_internal><native_callable>(
    VoiceChannel: voice_channel(has_voice_member_info)
  )<reads>: string = external {}

  @available { MinUploadedAtFNVersion := 4000 }
  # Used in native to create a channel result when registering a channel.
  MakeAddChannelResult<epic_internal><native_callable>(IsSuccess: logic): result(void, add_channel_error) = external {}

  @available { MinUploadedAtFNVersion := 4000 }
  # Used in native to create a channel result when unregistering a channel.
  MakeRemoveChannelResult<epic_internal><native_callable>(
    IsSuccess: logic
  ): result(void, remove_channel_error) = external {}

  @available { MinUploadedAtFNVersion := 4000 }
  # Error returned when a channel cannot be added via the
  # `AddChatChannel` function.
  add_channel_error<public> := class<computes> {}

  using { /Verse.org/AgentGroup }
  using { /Verse.org/Colors }
  using { /Verse.org/Native }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  # Verse path: /Verse.org/Chat
  @available { MinUploadedAtFNVersion := 4000 }
  chat_channel<public><native>(member_info: subtype(member_info_interface)) := class<internal><unique><abstract>(
    enableable
  ) {
    (/Verse.org/Chat/chat_channel:)Chat_chat_channel_Variance<private>(): tuple(member_info) = external {}

    Disable<override>(): void = external {}

    Enable<override>(): void = external {}

    GetAllAgents<epic_internal><native_callable>()<reads>: []agent = external {}

    GetAllPlayerAgents<epic_internal><native_callable>()<reads>: []agent = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    Group<public>: agent_group_interface(member_info)

    IsAgentInChannel<epic_internal><native_callable>(Agent: agent)<decides><reads>: void = external {}

    IsEnabled<override>()<transacts><decides>: void = external {}

    Name<public>: message

    @available { MinUploadedAtFNVersion := 4220 }
    var<private> MaxSize<epic_internal>: int = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # Internal agent group - used to create the default voice channels when
  # starting a game.
  default_agent_group<epic_internal> := class(agent_group(default_member_info)) {}

  @available { MinUploadedAtFNVersion := 4000 }
  # Internal member info - used to create the default voice channels when
  # starting a game.
  default_member_info<epic_internal> := class(has_voice_member_info) {}

  @available { MinUploadedAtFNVersion := 4240 }
  # Used to specify permissions and other settings for a `text_channel`.
  has_text_member_info<public><native> := interface(member_info_interface) {
    GetCanSendEpicInternal<epic_internal>()<reads>: logic = external {}

    GetMessageStyleEpicInternal<epic_internal>()<reads>: ?text_message_style = external {}

    # Determines if the participant can send text messages to the channel.
    # If false, the participant can still see users and messages in the text
    # chat widget.
    var CanSend<public>: logic = external {}

    # The text styling for this participant in the channel.
    # If false, `MessageStyle` as defined by the channel is used.
    var MessageStyle<public>: ?text_message_style = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # Used to specify permissions and other settings for a voice_channel.
  has_voice_member_info<public><native> := interface(member_info_interface) {
    @available { MinUploadedAtFNVersion := 4220 }
    GetCanBroadcastEpicInternal<epic_internal>()<reads>: logic = external {}

    # Determines if the participant can send voice messages to the channel.
    # If false, the participant can still hear those who are broadcasting and
    # see users in the social overlay panel.
    var CanBroadcast<public>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # Error returned when a channel cannot be removed via the
  # `RemoveChatChannel` function.
  remove_channel_error<public> := class<computes> {}

  @available { MinUploadedAtFNVersion := 4240 }
  # A `text_channel` defines a group of agents who can communicate via
  # text chat.
  # An agent can be a member of more than one `text_channel`.
  # Text channels can accommodate 100 members of the channel's `Group`. Agents
  # beyond this limit are not included in the chat.
  # A chat participant in a `text_channel` may be restricted from text chat
  # based on parental controls and/or user settings.
  text_channel<public><native>(member_info: subtype(has_text_member_info)) := class<final>(chat_channel(member_info)) {
    AddTextChannelSubscription<epic_internal>(NewSubscription: cancelable): void = external {}

    CancelSubscriptions<epic_internal><native_callable>(): void = external {}

    (/Verse.org/Chat/text_channel:)Chat_text_channel_Variance<private>(
      : member_info,
      : member_info,
      : member_info
    ): tuple() = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    (/Verse.org/Chat/text_channel:)Chat_text_channel_Variance_Inherited<private>(): tuple(member_info) = external {}

    # Disables users from communicating on the channel.
    Disable<override><native>(): void

    # Allows users to communicate on the channel.
    Enable<override><native>(): void

    GetChannelName<epic_internal><native_callable>()<reads>: message = external {}

    GetMembersWithStyleOverride<epic_internal><native_callable>()<reads>: []agent = external {}

    GetMessageStyleOverrideForMember<epic_internal><native_callable>(
      Agent: agent
    )<reads>: ?text_message_style = external {}

    GetSendingAgents<epic_internal><native_callable>()<reads>: []agent = external {}

    # Returns if any user can communicate on the channel.
    IsEnabled<override><native>()<transacts><decides>: void

    OnAddMemberEvent<epic_internal><native>(Agent: agent, MemberInfo: member_info)<transacts>: void

    OnMemberInfoChangeEvent<epic_internal><native>(Agent: agent, MemberInfo: member_info)<transacts>: void

    OnRemoveMemberEvent<epic_internal><native>(Agent: agent, MemberInfo: member_info)<transacts>: void

    SetupSubscriptions<epic_internal>(): void = external {}

    # Message color and name presentation for the channel.
    # A member carrying their own `MessageStyle` overrides this one.
    var MessageStyle<public>: text_message_style = external {}

    # The color of system and platform messages sent to the chat feed.
    # For example, when a user starts writing to a chat channel, a system
    # message tells them so, "Now chatting in Team Red."
    var SystemMessageColor<public>: color = external {}

    var TextChannelSubscriptions<epic_internal>: []cancelable = external {}
  }

  @available { MinUploadedAtFNVersion := 4240 }
  text_manager_component<epic_internal><native> := class<final_super>(component) {
    AddTextChannel<epic_internal><native_callable>(
      TextChannel: text_channel(has_text_member_info)
    )<decides>: void = external {}

    RemoveTextChannel<epic_internal><native_callable>(
      TextChannel: text_channel(has_text_member_info)
    )<decides>: void = external {}

    var TextChannelsOnSimulation<epic_internal><native>: []text_channel(has_text_member_info) = external {}
  }

  @available { MinUploadedAtFNVersion := 4240 }
  # Defines text message styling for text messages in a `text_channel`.
  # Only affects new messages.
  text_message_style<public><native> := class<concrete> {
    # A message printed after a user's name in the chat feed.
    # This message is always wrapped in square brackets "[]".
    # If false, no extra message is added to the message.
    # For example, in the message "Jonesy [Tilted Towers]: gg", the text "Tilted
    # Towers" would be the message provided here.
    ContextMessage<public><native>: ?message = external {}

    # The text color of messages sent to the chat feed.
    TextColor<public><native>: color = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # A `voice_channel` defines a group of agents who can communicate via
  # voice chat.
  # An agent can be a member of more than one `voice_channel`.Voice channels can
  # accommodate 80 members of the channel's `Group`. Agents beyond this limit
  # are not included in the chat.A chat participant in a `voice_channel` may be
  # restricted from voice chat based on parental controls and/or user settings.
  voice_channel<public><native>(member_info: subtype(has_voice_member_info)) := class<final>(
    chat_channel(member_info)
  ) {
    AddVoiceChannelSubscription<epic_internal>(NewSubscription: cancelable): void = external {}

    @available { MinUploadedAtFNVersion := 4220 }
    # Signalled when a member of this channel starts speaking on it.
    # Returns a subscribable with a payload of the speaking `agent`.
    BeginBroadcastEvent<public>(): listenable(agent) = external {}

    @available { MinUploadedAtFNVersion := 4220 }
    BeginBroadcastEventInternal<epic_internal><native>: subscribable_event_intrnl(agent) = external {}

    @available { MinUploadedAtFNVersion := 4220 }
    # Signalled when a member's `CanBroadcast` changes while they hold one of
    # the channel's slots.
    # Returns a subscribable with a payload of the member and their new
    # `CanBroadcast` value.
    CanBroadcastChangeEvent<public>(): listenable(tuple(agent, logic)) = external {}

    @available { MinUploadedAtFNVersion := 4220 }
    CanBroadcastChangeEventInternal<epic_internal><native>: subscribable_event_intrnl(tuple(agent, logic)) = external {}

    CancelSubscriptions<epic_internal><native_callable>(): void = external {}

    (/Verse.org/Chat/voice_channel:)Chat_voice_channel_Variance<private>(
      : member_info,
      : member_info,
      : member_info
    ): tuple() = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    (/Verse.org/Chat/voice_channel:)Chat_voice_channel_Variance_Inherited<private>(): tuple(member_info) = external {}

    # Disables users from communicating on the channel.
    Disable<override><native>(): void

    # Allows users to communicate on the channel.
    Enable<override><native>(): void

    @available { MinUploadedAtFNVersion := 4220 }
    # Signalled when a member of this channel stops speaking on it.
    # Returns a subscribable with a payload of the `agent` that
    # stopped speaking.
    EndBroadcastEvent<public>(): listenable(agent) = external {}

    @available { MinUploadedAtFNVersion := 4220 }
    EndBroadcastEventInternal<epic_internal><native>: subscribable_event_intrnl(agent) = external {}

    GetActiveAgents<epic_internal><native>()<reads>: []agent

    @available { MinUploadedAtFNVersion := 4220 }
    GetBroadcastingAgents<epic_internal><native_callable>()<reads>: []agent = external {}

    # Returns if any user can communicate on the channel.
    IsEnabled<override><native>()<transacts><decides>: void

    @available { MinUploadedAtFNVersion := 4220 }
    # Checks to see if a given member is speaking on the `voice_channel`.
    # Fails if the agent is not a member of the channel, or is not
    # currently speaking.
    IsMemberSpeaking<public><native>(Agent: agent)<decides><reads>: void

    OnAddMemberEvent<epic_internal><native>(Agent: agent, MemberInfo: member_info)<transacts>: void

    @available { MinUploadedAtFNVersion := 4220 }
    OnMemberInfoChangeEvent<epic_internal><native>(Agent: agent, MemberInfo: member_info)<transacts>: void

    OnRemoveMemberEvent<epic_internal><native>(Agent: agent, MemberInfo: member_info)<transacts>: void

    SetupSubscriptions<epic_internal>(): void = external {}

    @available { MinUploadedAtFNVersion := 4220 }
    # The priority assigned to the channel.
    # When a user could hear a speaker on more than one channel, they hear the
    # speaker on the channel with the highest priority.
    # Between channels of equal priority the most recently joined one wins.
    var HearingPriority<epic_internal>: float = external {}

    var VoiceChannelSubscriptions<epic_internal>: []cancelable = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  voice_manager_component<epic_internal><native> := class<final_super>(component) {
    AddToDefaultVoiceChannel<epic_internal><native_callable>(
      ChannelNameString: string,
      Agent: agent
    ): void = external {}

    AddVoiceChannel<epic_internal><native_callable>(
      VoiceChannel: voice_channel(has_voice_member_info)
    )<decides>: void = external {}

    RemoveAgentFromAllDefaultVoiceChannels<epic_internal><native_callable>(Agent: agent): void = external {}

    RemoveFromDefaultVoiceChannel<epic_internal><native_callable>(
      ChannelNameString: string,
      Agent: agent
    ): void = external {}

    RemoveVoiceChannel<epic_internal><native_callable>(
      VoiceChannel: voice_channel(has_voice_member_info)
    )<decides>: void = external {}

    ToMessage<epic_internal><localizes>(ChannelName: string): message = external {}

    @available { MinUploadedAtFNVersion := 4220 }
    UNDEFINED_PRIORITY<epic_internal>: float = external {}

    var VoiceChannelsOnSimulation<epic_internal><native>: []voice_channel(has_voice_member_info) = external {}
  }
}

# Verse path: /Verse.org
# Module import path: /Verse.org/Colors
Colors<public> := module {
  @available { MinUploadedAtFNVersion := 3800 }
  # Makes a new `color_alpha` from individual `R`, `G`, `B`, `A`
  # component values.
  MakeColorAlpha<public>(R: float, G: float, B: float, ?A: float = external {})<computes>: color_alpha = external {}

  # Makes an ACES 2065-1 `color` from `Hue`, `Saturation`, and
  # `Value` components.
  # Components use the HSV color model in the sRGB color space. Expected ranges:
  #  * `0.0 <= Hue <= 360.0`
  #  * `0.0 <= Saturation <= 1.0`
  #  * `0.0 <= Value <= 1.0`
  # Values out of expected ranges will undergo range reduction and conversion.
  MakeColorFromHSV<public><native>(Hue: float, Saturation: float, Value: float)<converges>: color

  # Makes an ACES 2065-1 `color` from a CSS-style sRGB `hexString`. Supported
  # formats are:
  #  * RGB
  #  * RRGGBB
  #  * RRGGBBAA
  #  * #RGB
  #  * #RRGGBB
  #  * #RRGGBBAA
  # An invalid hex string will return `Black`.
  MakeColorFromHex<public><native>(hexString: string)<converges>: color

  # Makes an ACES 2065-1 `color` from sRGB components `Red`, `Green`,
  # and `Blue`.
  # Normal sRGB component values are between `0.0` and `1.0`, but this can
  # handle larger values.
  MakeColorFromSRGB<public><native>((local:)Red: float, (local:)Green: float, (local:)Blue: float)<converges>: color

  # Makes an ACES 2065-1 `color` from the integer sRGB components `Red`,
  # `Green`, and `Blue`.
  # Valid sRGB component values are between '0' and '255', inclusive.
  MakeColorFromSRGBValues<public><native>((local:)Red: int, (local:)Green: int, (local:)Blue: int)<converges>: color

  # Makes an ACES 2065-1 `color` from the chromaticity of a blackbody radiator
  # at `Temperature` Kelvin.
  # `Temperature` is clamped such that `0 <= Temperature`.
  MakeColorFromTemperature<public><native>(Temperature: float)<converges>: color

  # Makes an HSV `tuple` by converting `InColor` from an ACES 2065-1 `color` to
  # sRGB and applying the HSV color model.
  MakeHSVFromColor<public><native>(InColor: color): tuple(float, float, float)

  # Makes an sRGB `tuple` by converting `InColor` from an ACES 2065-1 `color`
  # to sRGB.
  MakeSRGBFromColor<public><native>(InColor: color)<converges>: tuple(float, float, float)

  # Module import path: /Verse.org/Colors/NamedColors
  # Color presets from CSS Color Module 3 Extended color keywords.
  NamedColors<public> := module {
    AliceBlue<public>: color = external {}

    AntiqueWhite<public>: color = external {}

    Aqua<public>: color = external {}

    Aquamarine<public>: color = external {}

    Azure<public>: color = external {}

    Beige<public>: color = external {}

    Bisque<public>: color = external {}

    Black<public>: color = external {}

    BlanchedAlmond<public>: color = external {}

    Blue<public>: color = external {}

    BlueViolet<public>: color = external {}

    Brown<public>: color = external {}

    Burlywood<public>: color = external {}

    CadetBlue<public>: color = external {}

    Chartreuse<public>: color = external {}

    Chocolate<public>: color = external {}

    Coral<public>: color = external {}

    CornflowerBlue<public>: color = external {}

    Cornsilk<public>: color = external {}

    Crimson<public>: color = external {}

    Cyan<public>: color = external {}

    DarkBlue<public>: color = external {}

    DarkCyan<public>: color = external {}

    DarkGoldenrod<public>: color = external {}

    DarkGray<public>: color = external {}

    DarkGreen<public>: color = external {}

    DarkGrey<public>: color = external {}

    DarkKhaki<public>: color = external {}

    DarkMagenta<public>: color = external {}

    DarkOliveGreen<public>: color = external {}

    DarkOrange<public>: color = external {}

    DarkOrchid<public>: color = external {}

    DarkRed<public>: color = external {}

    DarkSalmon<public>: color = external {}

    DarkSeaGreen<public>: color = external {}

    DarkSlateBlue<public>: color = external {}

    DarkSlateGray<public>: color = external {}

    DarkSlateGrey<public>: color = external {}

    DarkTurquoise<public>: color = external {}

    DarkViolet<public>: color = external {}

    DeepPink<public>: color = external {}

    DeepSkyBlue<public>: color = external {}

    DimGray<public>: color = external {}

    DimGrey<public>: color = external {}

    DodgerBlue<public>: color = external {}

    Firebrick<public>: color = external {}

    FloralWhite<public>: color = external {}

    ForestGreen<public>: color = external {}

    Fuchsia<public>: color = external {}

    Gainsboro<public>: color = external {}

    GhostWhite<public>: color = external {}

    Gold<public>: color = external {}

    Goldenrod<public>: color = external {}

    Gray<public>: color = external {}

    Green<public>: color = external {}

    GreenYellow<public>: color = external {}

    Grey<public>: color = external {}

    Honeydew<public>: color = external {}

    Hotpink<public>: color = external {}

    IndianRed<public>: color = external {}

    Indigo<public>: color = external {}

    Ivory<public>: color = external {}

    Khaki<public>: color = external {}

    Lavender<public>: color = external {}

    LavenderBlush<public>: color = external {}

    LawnGreen<public>: color = external {}

    LemonChiffon<public>: color = external {}

    LightBlue<public>: color = external {}

    LightCoral<public>: color = external {}

    LightCyan<public>: color = external {}

    LightGoldenrodYellow<public>: color = external {}

    LightGray<public>: color = external {}

    LightGreen<public>: color = external {}

    LightGrey<public>: color = external {}

    LightPink<public>: color = external {}

    LightSalmon<public>: color = external {}

    LightSeaGreen<public>: color = external {}

    LightSkyBlue<public>: color = external {}

    LightSlateGray<public>: color = external {}

    LightSlateGrey<public>: color = external {}

    LightSteelBlue<public>: color = external {}

    LightYellow<public>: color = external {}

    Lime<public>: color = external {}

    LimeGreen<public>: color = external {}

    Linen<public>: color = external {}

    Magenta<public>: color = external {}

    Maroon<public>: color = external {}

    MediumAquamarine<public>: color = external {}

    MediumBlue<public>: color = external {}

    MediumOrchid<public>: color = external {}

    MediumPurple<public>: color = external {}

    MediumSeaGreen<public>: color = external {}

    MediumSlateBlue<public>: color = external {}

    MediumSpringGreen<public>: color = external {}

    MediumTurquoise<public>: color = external {}

    MediumVioletRed<public>: color = external {}

    MidnightBlue<public>: color = external {}

    MintCream<public>: color = external {}

    MistyRose<public>: color = external {}

    Moccasin<public>: color = external {}

    NavajoWhite<public>: color = external {}

    Navy<public>: color = external {}

    OldLace<public>: color = external {}

    Olive<public>: color = external {}

    OliveDrab<public>: color = external {}

    Orange<public>: color = external {}

    OrangeRed<public>: color = external {}

    Orchid<public>: color = external {}

    PaleGoldenrod<public>: color = external {}

    PaleGreen<public>: color = external {}

    PaleTurquoise<public>: color = external {}

    PaleVioletred<public>: color = external {}

    PapayaWhip<public>: color = external {}

    PeachPuff<public>: color = external {}

    Peru<public>: color = external {}

    Pink<public>: color = external {}

    Plum<public>: color = external {}

    PowderBlue<public>: color = external {}

    Purple<public>: color = external {}

    Red<public>: color = external {}

    RosyBrown<public>: color = external {}

    RoyalBlue<public>: color = external {}

    SaddleBrown<public>: color = external {}

    Salmon<public>: color = external {}

    SandyBrown<public>: color = external {}

    SeaGreen<public>: color = external {}

    SeaShell<public>: color = external {}

    Sienna<public>: color = external {}

    Silver<public>: color = external {}

    SkyBlue<public>: color = external {}

    SlateBlue<public>: color = external {}

    SlateGray<public>: color = external {}

    SlateGrey<public>: color = external {}

    Snow<public>: color = external {}

    SpringGreen<public>: color = external {}

    SteelBlue<public>: color = external {}

    (/Verse.org/Colors/NamedColors:)Tan<public>: color = external {}

    Teal<public>: color = external {}

    Thistle<public>: color = external {}

    Tomato<public>: color = external {}

    Turquoise<public>: color = external {}

    Violet<public>: color = external {}

    Wheat<public>: color = external {}

    White<public>: color = external {}

    WhiteSmoke<public>: color = external {}

    Yellow<public>: color = external {}

    YellowGreen<public>: color = external {}
  }

  @available { MinUploadedAtFNVersion := 3800 }
  # Blend colors `CA1` and `CA2` with `CA1` over `CA2` using two
  # non-premultiplied `color_alpha` values.
  # Alpha components are clamped between `0.0` and `1.0`. Fails if the value of
  # both clamped Alpha components are `0.0`.
  Over<public>(CA1: color_alpha, CA2: color_alpha)<decides><reads>: color_alpha = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  # Makes a new `color_alpha` from a `tuple(float, float, float, float)`. Fails
  # if passed array is not of length 4.
  ToColorAlpha<epic_internal>(F: tuple(float, float, float, float))<computes>: color_alpha = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  # Makes a new `tuple(float, float, float, float)` from a `color_alpha`.
  ToFloat4<epic_internal>(CA: color_alpha)<computes><predicts>: tuple(float, float, float, float) = external {}

  using { /Verse.org/Native }
  using { /Verse.org/Simulation }
  using { /Verse.org/Temporary/EpicGamesRestricted/Network }
  @replicatable
  @import_as("/*.FVColor")
  # Represents colors as RGB triples in the ACES 2065-1 color space.
  # Component values are linear (i.e. `*gamma* = 1.0`).
  color<public><native> := struct<concrete><computes><persistable><uht_comparable> {
    @editable
    # Blue component of this `color`.
    B<public><native><predicts>: float = external {}

    @editable
    # Green component of this `color`.
    G<public><native><predicts>: float = external {}

    @editable
    # Red component of this `color`.
    R<public><native><predicts>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 3800 }
  @replicatable
  @import_as("/*.FVColorAlpha")
  # Represents colors as RGB triples in the ACES 2065-1 color space with an
  # additional alpha channel A.
  # This reasons about the `Color` and alpha (`A`) as separate concepts instead
  # of as a single concept.
  # All values are stored strictly as unopinionated floats but, when interpreted
  # as a color with alpha, ranges for `A` are `0.0` (transparent) to `1.0`
  # (opaque). Color values are not premultiplied.
  # Component values are linear (i.e. `*gamma* = 1.0`).
  color_alpha<public><native> := struct<concrete><computes><persistable><uht_comparable> {
    @editable
    # Alpha component of this `color_alpha`.
    A<public><native><predicts>: float = external {}

    @editable
    # `Color` component of this `color_alpha`.
    Color<public><native><predicts>: color = external {}
  }

  # Makes an ACES 2065-1 `color` from the component-wise product of `c0`
  # and `c1`.
  (/Verse.org/Colors:)operator'*'<public><native>(c0: color, c1: color)<converges>: color

  # Makes an ACES 2065-1 `color` from each component of `c` scaled by `factor`.
  (/Verse.org/Colors:)operator'*'<public><native>(c: color, factor: float)<converges>: color

  # Makes an ACES 2065-1 `color` from each component of `c` scaled by `factor`.
  (/Verse.org/Colors:)operator'*'<public><native>(c: color, factor: int)<converges>: color

  # Makes an ACES 2065-1 `color` from each component of `c` scaled by `factor`.
  (/Verse.org/Colors:)operator'*'<public><native>(factor: float, c: color)<converges>: color

  # Makes an ACES 2065-1 `color` from each component of `c` scaled by `factor`.
  (/Verse.org/Colors:)operator'*'<public><native>(factor: int, c: color)<converges>: color

  # Makes an ACES 2065-1 `color` from the component-wise sum of `c0` and `c1`.
  (/Verse.org/Colors:)operator'+'<public><native>(c0: color, c1: color)<converges>: color

  # Makes an ACES 2065-1 `color` from the component-wise difference of `c0`
  # and `c1`.
  (/Verse.org/Colors:)operator'-'<public><native>(c0: color, c1: color)<converges>: color

  # Makes an ACES 2065-1 `color` from each component of `c` divided by `factor`.
  (/Verse.org/Colors:)operator'/'<public><native>(c: color, factor: float)<decides><converges>: color

  # Makes an ACES 2065-1 `color` from each component of `c` divided by `factor`.
  (/Verse.org/Colors:)operator'/'<public><native>(c: color, factor: int)<decides><converges>: color
}

# Module import path: /Verse.org/Concurrency
Concurrency<public> := module {
  awaitable<public>() := awaitable(void)

  using { /Verse.org/Native }
  # A parametric interface implemented by events with a `payload` that can be
  # waited on. Matched with `signalable.`
  awaitable<public>(payload: type) := interface {
    # Suspends the current task until resumed by a matching call to
    # `signalable.Signal`. Returns the event `payload`.
    Await<public>()<suspends>: payload

    (/Verse.org/Concurrency/awaitable:)Concurrency_awaitable_Variance<private>(): tuple(payload) = external {}
  }

  @cpp_name("verse::task")
  task<public><native>(t: type) := class<final><abstract>(awaitable(t)) {
    Active<epic_internal><native>()<transacts><decides>: void

    Await<native><override>()<suspends>: t

    Cancel<epic_internal><native>()<suspends>: void

    Canceled<epic_internal><native>()<transacts><decides>: void

    Canceling<epic_internal><native>()<transacts><decides>: void

    Completed<epic_internal><native>()<transacts><decides>: void

    (/Verse.org/Concurrency/task:)Concurrency_task_Variance<private>(): tuple(t) = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    (/Verse.org/Concurrency/task:)Concurrency_task_Variance_Inherited<private>(): tuple(t) = external {}

    Interrupted<epic_internal><native>()<transacts><decides>: void

    Settled<epic_internal><native>()<transacts><decides>: void

    Uninterrupted<epic_internal><native>()<transacts><decides>: void

    Unsettled<epic_internal><native>()<transacts><decides>: void
  }
}

# Module import path: /Verse.org/Diagnostics
Diagnostics<public> := module {
  @attribscope_class
  @attribscope_struct
  @attribscope_data
  @attribscope_function
  @attribscope_interface
  export_metadata<epic_internal> := class<computes>(attribute) {
    Category<public>: string

    Key<public>: string

    Value<public>: string
  }
}

@available { MinUploadedAtFNVersion := 4000 }
# Module import path: /Verse.org/Input
Input<public> := module {
  @available { MinUploadedAtFNVersion := 4100 }
  # Transforms the given viewport space coordinates into 3D world origin and
  # direction vectors. ViewportPosition is in centimeters: `Left` is the
  # horizontal coordinate (positive rightward from the top-left corner) and `Up`
  # is the vertical coordinate (positive upward, negative for points below the
  # top of the screen). Only the `Left` and `Up` components are used; `Forward`
  # is intentionally ignored because depth is unknown at the point of screen
  # interaction — trace the returned ray against scene geometry to determine the
  # world-space hit point at the correct depth.
  (Player: player).DeprojectViewportToWorld<public><native>(
    ViewportPosition: (/Verse.org/SpatialMath:)vector3
  )<reads>: deproject_results

  @available { MinUploadedAtFNVersion := 4100 }
  # Transforms a 3D world position to viewport space coordinates in centimeters.
  # Returns a vector3 where `Left` is the horizontal viewport coordinate
  # (positive is rightward from the screen's top-left corner) and `Up` is the
  # vertical viewport coordinate (positive is upward, so a point below the top
  # of the screen has a negative `Up`). `Forward` is always 0 because viewport
  # coordinates are 2D. Fails if the world position is behind the camera.
  (Player: player).ProjectWorldToViewport<public><native>(
    WorldPosition: (/Verse.org/SpatialMath:)vector3
  )<decides><reads>: (/Verse.org/SpatialMath:)vector3

  using { /Verse.org/Assets }
  using { /Verse.org/Native }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  using { /Verse.org/SpatialMath }
  @available { MinUploadedAtFNVersion := 4110 }
  # Module import path: /Verse.org/Input/Gameplay
  # The module contains input mappings that are available during gameplay.
  Gameplay<public> := module {
    using { /Verse.org/Assets }
    using { /Verse.org/Native }
    @available { MinUploadedAtFNVersion := 4110 }
    HotbarMapping<public>: input_mapping = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # Access input-related data and settings for a player.
  GetPlayerInput<public><native>(Player: player)<transacts><decides>: player_input

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # Module import path: /Verse.org/Input/InputPriorities
  # Predefined priority bands for routing input events to Scene Graph
  # subscribers. A higher priority receives events first and may consume them,
  # stopping delivery to lower-priority subscribers. The bands are widely spaced
  # because rationals are dense, so developers can slot custom priorities
  # between the predefined values.
  InputPriorities<public> := module {
    # Primary gameplay interaction. Lowest predefined priority.
    Game<public>: rational = external {}

    # Overlays that coexist with the world, such as radial menus
    # and quick-slots.
    HUD<public>: rational = external {}

    # Full-screen states such as pause, inventory, or shop.
    Menu<public>: rational = external {}

    # Highest priority, for example confirmation dialogs.
    Modal<public>: rational = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # Module import path: /Verse.org/Input/UI
  # The module contains a set of Input Actions that are available in UI mode,
  # given that they're bound to an interactive UI element.
  (/Verse.org/Input:)UI<public> := module {
    @available { MinUploadedAtFNVersion := 4030 }
    Back<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    Craft<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    # CraftingMenuMapping includes the following actions with default
    # key bindings:
    #   * Craft: F/Gamepad Face Button Top
    #   * Inspect: I/Gamepad Face Button Left
    #   * Favorite: V/Gamepad Right Thumbstick Button
    #   * Scrap: X/Gamepad Left Thumbstick Button
    CraftingMenuMapping<public>: input_mapping = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    Drop<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    Favorite<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    Inspect<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    # InventoryMenuMapping includes the following actions with default
    # key bindings:
    #   * Use: F/Gamepad Face Button Top
    #   * Inspect: I/Gamepad Face Button Left
    #   * Sort: V/Gamepad Right Thumbstick Button
    #   * Drop: X/Gamepad Left Thumbstick Button
    InventoryMenuMapping<public>: input_mapping = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    # MapMenuMapping includes the following actions with default key bindings:
    #   * Track: F/Gamepad Face Button Top
    #   * PlaceMarker: P/Gamepad Face Button Left
    #   * Reset: R/Gamepad Left Thumbstick Button
    #   * ToggleView: V/Gamepad Right Thumbstick Button
    #   * ZoomIn: Z/Gamepad Left Trigger
    #   * ZoomOut: X/Gamepad Right Trigger
    MapMenuMapping<public>: input_mapping = external {}

    using { /Verse.org/Assets }
    using { /Verse.org/Native }
    using { /Verse.org/SpatialMath }
    @available { MinUploadedAtFNVersion := 4000 }
    # MenuNavigationMapping includes the following actions with default
    # key bindings:
    #   * NextTab: E/Gamepad Right Shoulder
    #   * PreviousTab: Q/Gamepad Left Shoulder
    #   * NextPage: C/Gamepad Right Trigger
    #   * PreviousPage: Z/Gamepad Left Trigger
    #   * Back: Escape/Gamepad Back Button
    MenuNavigationMapping<public>: input_mapping = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    NextPage<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    NextTab<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    PlaceMarker<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4310 }
    @experimental
    PointerRotate<public>: input_action((/Verse.org/SpatialMath:)vector3) = external {}

    @available { MinUploadedAtFNVersion := 4100 }
    PointerSelect<public>: input_action((/Verse.org/SpatialMath:)vector3) = external {}

    @available { MinUploadedAtFNVersion := 4120 }
    PointerZoom<public>: input_action((/Verse.org/SpatialMath:)vector3) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    PreviousPage<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    PreviousTab<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    Reset<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    Scrap<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    Sort<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    ToggleView<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4100 }
    TouchMapping<public>: input_mapping = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    Track<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    Use<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    ZoomIn<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    ZoomOut<public>: input_action(logic) = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  # Diagnostic helper for verifying <predicts> code execution. Logs the
  # timestamp and the current net mode to LogVerseInput. Call from a <predicts>
  # Verse function to confirm the same Verse code runs on both server and client
  # — the log line will appear once with NetMode=DedicatedServer/ListenServer
  # and once with NetMode=Client (or just NetMode=Standalone in PIE
  # single-process). Marked <predicts> so it can be invoked from a <predicts>
  # calling context.
  VerseInput_TestPredictsPing<epic_internal><native>()<transacts><predicts>: void

  # Flags for input devices currently available to the player. Updates at
  # runtime as devices connect or disconnect. `Touch` is a platform capability
  # and does not change during a session. On desktop, `Keyboard` and `Mouse`
  # report the platform's capability and are always true.
  available_input_devices<public><native> := struct {
    Gamepad<public><native>: logic = external {}

    Keyboard<public><native>: logic = external {}

    Mouse<public><native>: logic = external {}

    Touch<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4100 }
  # Holds the world-space ray produced by deprojecting a viewport coordinate.
  deproject_results<public><native> := struct {
    # Normalized world space direction vector of the ray, pointing from the
    # camera through the given viewport coordinate into the scene.
    Direction<native>: (/Verse.org/SpatialMath:)vector3

    # World space position of the camera (the ray's origin). This is the camera
    # eye point, not the near plane — a trace starting here may intersect
    # geometry between the camera and the near plane that is not visible on
    # screen. Use collision filtering to ignore the player pawn, or advance the
    # start point along Direction past the near clip distance.
    Origin<native>: (/Verse.org/SpatialMath:)vector3
  }

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # An input_event produced by a float-valued input_action, such as an
  # analog trigger.
  float_input_event<public><native> := class<epic_internal>(input_event(float)) {}

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # The phase of an input_action's evaluation lifecycle. Each input action
  # progresses through these phases from BeginDetect to EndDetect. The names
  # match the events on input_events:
  #
  #                         /-----------<-------\
  #  BeginDetect -> DetectionOngoing -> TriggerActivation -> EndDetect
  #            /\                         /\                                            /
  #              \---------------------> CancelActivation ----------------------/
  input_evaluation_phase<public><native> := enum {
    # Detection has started - e.g. a required key was just pressed. Always fires
    # once at the start of every lifecycle, regardless of whether the action
    # ultimately triggers or is canceled.
    BeginDetect

    # The input was canceled before it could complete evaluation - e.g. a key
    # was released before a Press and Hold time threshold was met.
    CancelActivation

    # Detection is in progress - fires every tick between BeginDetect and either
    # TriggerActivation or CancelActivation. Useful for input that requires a
    # hold duration or continuous sampling.
    DetectionOngoing

    # Detection has finished. Always fires as the terminal phase of a lifecycle,
    # paired with the original BeginDetect.
    EndDetect

    # The input met all required conditions and successfully fired. This is the
    # phase to bind to for most activation logic, such as Jump on press.
    TriggerActivation
  }

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # A scene event sent through the Scene Graph when an input_action
  # changes state.
  #  * Value has the same type as the input_action that produced the event
  #    (logic, float or vector3). Handle the event by matching against
  #    logic_input_event, float_input_event or vector_input_event; a generic
  #    input_event(t) cannot be matched directly.
  #  * Override a component's OnReceive function to handle these events.
  #    Returning true consumes the event, which stops it propagating to
  #    lower-priority subscribers.
  input_event<public><native>(t: type) := class<epic_internal>(scene_event) {
    # The action whose state changed.
    Action<public><native>: input_action(t)

    # Seconds since detection began. Meaningful for DetectionOngoing,
    # CancelActivation and EndDetect; zero for BeginDetect
    # and TriggerActivation.
    ElapsedSeconds<public><native>: float

    (/Verse.org/Input/input_event:)Input_input_event_Variance<private>(): tuple(t, t) = external {}

    # The evaluation phase that fired to produce this event.
    Phase<public><native>: input_evaluation_phase

    # The player who caused this input event.
    Player<public><native>: player

    # The value generated by the physical input during this evaluation phase.
    # Meaningful for BeginDetect, DetectionOngoing, TriggerActivation and
    # CancelActivation; zero for EndDetect.
    Value<public><native>: t
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # Input_events is a container for user input events which can be
  # subscribed to.
  #   * Use the 'GetPlayerInput' and 'GetInputEvents' functions to retrieve an
  #     input_events object for a given player.
  #   * Low-level notifications of current user input: BeginDetectEvent,
  #     DetectionOngoingEvent, and EndDetectEvent.
  #   * High-level notifications of triggered events: TriggerActivationEvent
  #     and CancelActivationEvent.
  #
  #                         /—----------<-------\
  #  BeginDetectEvent -> DetectionOngoingEvent -> TriggerActivationEvent -> EndDetectEvent
  #            /\                         /\                                            /
  #              \---------------------> CancelActivationEvent ----------------------/
  input_events<public><native>(t: type) := class(input_events_base) {
    # Detection has started for this input e.g. a required key is now held down.
    # Note: TriggerActivationEvent may also occur this frame,
    #  but this event will always be fired first. BeginDetectEvent and
    #  EndDetectEvent will always fire, regardless of whether the input is
    #  successful or canceled.
    #  Tuple payload: 0: the player generating this event
    #                 1: the value generated by the physical input
    BeginDetectEvent<public><native><predicts>: listenable(tuple(player, t)) = external {}

    # This input has been canceled before activation. For example, if the key is
    # released before a “Press and Hold” time threshold.
    #  Tuple payload: 0: the player generating this event
    #                 1: the value generated by the physical input
    #                 2: elapsed seconds since detection began
    CancelActivationEvent<public><native><predicts>: listenable(tuple(player, t, float)) = external {}

    # Detection for this input is still being processed. For example, a time
    # threshold may not be met.
    #  Tuple payload: 0: the player generating this event
    #                 1: the value generated by the physical input
    #                 2: elapsed seconds since detection began
    DetectionOngoingEvent<public><native><predicts>: listenable(tuple(player, t, float)) = external {}

    # Detection has finished e.g. no required keys are now down. Will always
    # fire as a pair with BeginDetectEvent.
    #  Tuple payload: 0: the player generating this event
    #                 1: elapsed seconds since detection began
    EndDetectEvent<public><native><predicts>: listenable(tuple(player, float)) = external {}

    (/Verse.org/Input/input_events:)Input_input_events_Variance<private>(): tuple(t, t, t, t) = external {}

    # This input has met all required conditions and has successfully fired.
    # Most of the time, you should bind to this event.
    #  Tuple payload: 0: the player generating this event
    #                 1: the value generated by the physical input
    TriggerActivationEvent<public><native><predicts>: listenable(tuple(player, t)) = external {}
  }

  @import_as("/Script/VerseInput.UVerseInputEventsBase")
  input_events_base<epic_internal><native> := class<abstract> {}

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  input_mapping_entry<epic_internal><native> := class<epic_internal>(cancelable) {
    Cancel<override>()<transacts>: void = external {}

    Mapping<epic_internal><native>: input_mapping
  }

  # Represents the player's current preferred input method.
  input_method<public><native> := enum<open> {
    Gamepad

    KeyboardAndMouse

    Touch
  }

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  input_subscription_entry<epic_internal><native> := class<epic_internal>(cancelable) {
    Cancel<override>()<transacts>: void = external {}

    Priority<epic_internal><native>: rational
  }

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # An input_event produced by a logic-valued input_action, such as a
  # button press.
  logic_input_event<public><native> := class<epic_internal>(input_event(logic)) {}

  @available { MinUploadedAtFNVersion := 4000 }
  # The per-player input manager. Get one for a player with 'GetPlayerInput',
  # then use it to:   * Turn input mappings on or off for that player with
  # 'AddInputMapping' / 'RemoveInputMapping'.   * Get the 'input_events' object
  # for an 'input_action' with 'GetInputEvents', and subscribe to its events to
  # react to that input. An input_action only generates events for a player
  # while at least one input_mapping that references it is active on
  # that player.
  player_input<public><native> := class {
    # Adds the given input_mapping to the player, enabling the input_actions
    # within it to be processed and execute events.
    AddInputMapping<public><native>(InputMapping: input_mapping): void

    @available { MinUploadedAtFNVersion := 4400 }
    @experimental
    # Enables InputMapping and the input_actions within it for evaluation. Each
    # call is one hold on the mapping; it stays enabled until every hold is
    # released. Canceling the returned cancelable releases this call's hold
    # only. RemoveInputMapping does not release these holds.
    AddMapping<public>(InputMapping: input_mapping)<transacts>: cancelable = external {}

    # Returns the input_events for this action. Subscribe during server setup; a
    # handler marked <predicts> can also run on clients.
    GetInputEvents<public><native>(ActionToBind: input_action(t) where t: type): input_events(t)

    @available { MinUploadedAtFNVersion := 4200 }
    @deprecated {
      Message := "Use GetInputEvents {0oE2}{0o80}{0o94} the returned input_events now carries \<predicts\>."
    }
    GetPredictsInputEvents<epic_internal>(
      ActionToBind: input_action(t) where t: type
    ): predicts_input_events(t) = external {}

    @available { MinUploadedAtFNVersion := 4400 }
    @experimental
    MakeFloatInputEvent<epic_internal><native_callable>(
      Player: player,
      Action: input_action(float),
      Value: float,
      Phase: input_evaluation_phase,
      ElapsedSeconds: float
    ): float_input_event = external {}

    MakeFloatInputEvents<epic_internal><native_callable>(): input_events(float) = external {}

    @available { MinUploadedAtFNVersion := 4200 }
    @deprecated {
      Message := "Use GetInputEvents {0oE2}{0o80}{0o94} the returned input_events now carries \<predicts\>."
    }
    MakeFloatPredictsInputEvents<epic_internal>(): predicts_input_events(float) = external {}

    @available { MinUploadedAtFNVersion := 4400 }
    @experimental
    MakeLogicInputEvent<epic_internal><native_callable>(
      Player: player,
      Action: input_action(logic),
      Value: logic,
      Phase: input_evaluation_phase,
      ElapsedSeconds: float
    ): logic_input_event = external {}

    MakeLogicInputEvents<epic_internal><native_callable>(): input_events(logic) = external {}

    @available { MinUploadedAtFNVersion := 4200 }
    @deprecated {
      Message := "Use GetInputEvents {0oE2}{0o80}{0o94} the returned input_events now carries \<predicts\>."
    }
    MakeLogicPredictsInputEvents<epic_internal>(): predicts_input_events(logic) = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    @experimental
    MakeScreenOrientationChangeEvent<epic_internal><native_callable>(): listenable(screen_orientation) = external {}

    MakeVector3InputEvents<epic_internal><native_callable>(): input_events(
      (/Verse.org/SpatialMath:)vector3
    ) = external {}

    @available { MinUploadedAtFNVersion := 4200 }
    @deprecated {
      Message := "Use GetInputEvents {0oE2}{0o80}{0o94} the returned input_events now carries \<predicts\>."
    }
    MakeVector3PredictsInputEvents<epic_internal>(): predicts_input_events(
      (/Verse.org/SpatialMath:)vector3
    ) = external {}

    @available { MinUploadedAtFNVersion := 4400 }
    @experimental
    MakeVectorInputEvent<epic_internal><native_callable>(
      Player: player,
      Action: input_action((/Verse.org/SpatialMath:)vector3),
      Value: (/Verse.org/SpatialMath:)vector3,
      Phase: input_evaluation_phase,
      ElapsedSeconds: float
    ): vector_input_event = external {}

    # Removes the given input_mapping from the player, which will disable the
    # input_actions within it from being processed and prevent them from
    # executing events.
    RemoveInputMapping<public><native>(InputMapping: input_mapping): void

    @experimental
    @available { MinUploadedAtFNVersion := 4300 }
    # Signaled after the player's device settles into a new orientation. Sends
    # the new `screen_orientation`, which matches `ScreenOrientation`. Never
    # signaled on a device with no orientation sensor.
    ScreenOrientationChangeEvent<epic_internal><native>: listenable(screen_orientation) = external {}

    @available { MinUploadedAtFNVersion := 4400 }
    @experimental
    # Subscribes E to receive input_event scene events for this player's input
    # actions. Delivery is in descending Priority order; entries with equal
    # Priority receive events in subscription order. A component that returns
    # true from its OnReceive consumes the event and stops delivery to
    # lower-priority subscribers. See InputPriorities for the predefined
    # priority bands.
    # The subscription lasts until it is cancelled. While E is not in the scene
    # it receives no events; once it is back in the scene it receives them
    # again, without subscribing again.
    Subscribe<public>(E: entity, Priority: rational)<transacts>: cancelable = external {}

    @experimental
    @available { MinUploadedAtFNVersion := 4400 }
    var MappingEntries<epic_internal><native>: []input_mapping_entry = external {}

    @experimental
    @available { MinUploadedAtFNVersion := 4400 }
    var Subscriptions<epic_internal><native>: []input_subscription_entry = external {}

    @experimental
    @available { MinUploadedAtFNVersion := 4300 }
    # Whether the player's device may use portrait orientation in addition to
    # landscape. Defaults to `false`, so every experience supports landscape.
    # Only a device with an orientation sensor acts on a change; every other
    # platform always stays in `Landscape`.
    var SupportsPortrait<epic_internal><native>: logic = external {}

    # The set of input devices currently available to the player, updated at
    # runtime as devices connect or disconnect.
    var<internal> AvailableInputDevices<public><native>: available_input_devices = external {}

    # The player's current preferred input method, updated when the player
    # switches between keyboard/mouse, gamepad, or touch.
    var<internal> PreferredInputMethod<public><native>: input_method = external {}

    @experimental
    @available { MinUploadedAtFNVersion := 4300 }
    # The orientation the player's device is in. Reports `Landscape` on a device
    # with no orientation sensor.
    var<internal> ScreenOrientation<epic_internal><native>: screen_orientation = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  @deprecated { Message := "Use the input_events returned by GetInputEvents, which now carries \<predicts\>." }
  predicts_input_events<epic_internal>(t: type) := class {
    BeginDetectEvent<epic_internal><predicts>: listenable(tuple(?player, t)) = external {}

    CancelActivationEvent<epic_internal><predicts>: listenable(tuple(?player, t, float)) = external {}

    DetectionOngoingEvent<epic_internal><predicts>: listenable(tuple(?player, t, float)) = external {}

    EndDetectEvent<epic_internal><predicts>: listenable(tuple(?player, float)) = external {}

    (/Verse.org/Input/predicts_input_events:)Input_predicts_input_events_Variance<private>(): tuple(
      t,
      t,
      t,
      t
    ) = external {}

    TriggerActivationEvent<epic_internal><predicts>: listenable(tuple(?player, t)) = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  # The screen orientation of a player's device, reported
  # by `player_input.ScreenOrientation`.
  screen_orientation<epic_internal><native> := enum {
    # The device is wider than it is tall.
    Landscape

    # The device is taller than it is wide.
    Portrait
  }

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # An input_event produced by a vector3-valued input_action, such as a
  # movement axis.
  vector_input_event<public><native> := class<epic_internal>(input_event((/Verse.org/SpatialMath:)vector3)) {}
}

Leaderboards<public> := module {
  using { /Verse.org/Simulation }
  # Verse path: /Verse.org/Leaderboards
  # # Leaderboard that supports a `GetTop` implementation that only returns the
  # data needed to display the leaderboard.
  # # Leaderboard that supports a `GetTop` implementation that only returns the
  # data needed to display the leaderboard.
  player_leaderboard<epic_internal><native> := class<final><computes> {
    GetTop<public><native>(Limit: int): []tuple(int, message, float)

    VersePath<epic_internal><native>: string = external {}

    WriteStat<public><native>(Player: player, Value: float): void
  }
}

using { /Verse.org/Native }
# Verse path: /Verse.org
# Module import path: /Verse.org/Native
Native<public> := module {
  cpp_name<epic_internal><constructor>(CPPName: string)<computes>: cpp_name_attribute = external {}

  @attribscope_class
  @attribscope_struct
  @attribscope_enum
  @attribscope_interface
  @attribscope_module
  cpp_name_attribute<epic_internal> := class<internal><computes>(attribute) {}

  doc<epic_internal><constructor>(DocumentationString: string)<computes>: doc_attribute = external {}

  @attribscope_module
  @attribscope_class
  @attribscope_struct
  @attribscope_function
  @attribscope_data
  @attribscope_enum
  @attribscope_enumerator
  @attribscope_interface
  @attribscope_typedefinition
  doc_attribute<epic_internal> := class<internal><computes>(attribute) {}

  @attribscope_class
  ignore_constructor_access_specifier<epic_internal> := class<computes>(attribute) {}

  import_as<epic_internal><constructor>(ImportName: string)<computes>: import_as_attribute = external {}

  @attribscope_class
  @attribscope_struct
  @attribscope_enum
  @attribscope_interface
  @attribscope_module
  import_as_attribute<epic_internal> := class<internal><computes>(attribute) {}

  @attribscope_class
  preload<epic_internal> := class<computes>(attribute) {}

  @cpp_name("verse::property_changed_interface")
  property_changed_interface<epic_internal><native> := interface {
    OnPropertyChangedFromVerse<epic_internal>(PropertyName: string)<transacts>: void
  }

  validate_asset_path<epic_internal><constructor>(
    Modifiers: string
  )<computes>: validate_asset_path_attribute = external {}

  @attribscope_function
  @attribscope_data
  validate_asset_path_attribute<epic_internal> := class<internal><computes>(attribute) {}

  @attribscope_data
  @customattribhandler
  validator_ignore_access_specifiers<epic_internal> := class<computes>(attribute) {}
}

@available { MinUploadedAtFNVersion := 4400 }
@experimental
# Module import path: /Verse.org/Navigation
Navigation<public> := module {
  using { /Verse.org/Diagnostics }
  using { /Verse.org/Native }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  using { /Verse.org/SpatialMath }
  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  @export_metadata { Category := "NavigationRequirements"; Key := "Default"; Value := "" }
  # Finds a path for `Instigator` from `StartPosition` to `DestinationPosition`,
  # both world positions in centimeters. Returns the path, or why no path
  # was found.
  (Instigator: entity).FindPath<public>(
    StartPosition: (/Verse.org/SpatialMath:)vector3,
    DestinationPosition: (/Verse.org/SpatialMath:)vector3
  )<transacts>: result(navigation_path, navigation_path_error) = external {}

  # Module import path: /Verse.org/Navigation/Tests
  Tests<epic_internal> := module {
    @hide_in_editor
    automationtest_navigation_test_component<epic_internal><native> := class<final_super>(component) {}

    using { /Verse.org/SceneGraph }
    using { /Verse.org/Simulation }
    navigation_test_case<epic_internal><native> := enum {
      AcrossSubSimulations

      AreaCosts

      BothEndpointsOffMesh

      CallingWorldIgnored

      CallsInsideCallback

      CollectedPathReleasesWatch

      DataReplacement

      EngineFailureIsInvalidInstigator

      FailureHasNoPath

      FindPathRepeated

      FindPathRollback

      FirstUseRollback

      GapWithoutLink

      GateSignalsOnce

      HeldStaleEventKeepsWatch

      InstigatorLeaving

      InvokerOnlyGeneration

      MeshResidentEndpoints

      NativeCoordinateConversion

      NavigationRemovalRetiresWatch

      NestedRollback

      NoNavigationData

      OutOfSceneInstigatorFails

      PartialCorridorWatch

      PathSurvivesDestination

      PointLinkExclusion

      ProjectionLimits

      SearchNodeLimit

      SmartLinkExclusion

      StaleEventProxy

      StressManyQueries

      SystemCollected

      SystemRemoval

      SystemUpdatesWhileWatching

      UnbuiltNavigation

      WalkStale

      WorldTeardownRejectsFindPath
    }
  }

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # The path one `FindPath` call found. Its segments never change; each call
  # returns a new instance.
  navigation_path<public> := class<epic_internal> {
    @experimental
    @available { MinUploadedAtFNVersion := 4400 }
    # `true` when the path ends at `DestinationPosition`; `false` when it ends
    # at the reachable point closest to it.
    CanReachDestination<public>: logic

    @available { MinUploadedAtFNVersion := 4400 }
    @experimental
    # Succeeds if the world along this path changed after the path was found, so
    # the path may be out of date and a new `FindPath` call may return a
    # different one. This is when `StaleEvent` fires. Fails if nothing along the
    # path has changed yet.
    IsStale<public>()<transacts><decides>: void = external {}

    @experimental
    @available { MinUploadedAtFNVersion := 4400 }
    # The path's segments, from `StartPosition` to `DestinationPosition`, or to
    # the closest reachable point when the path is partial; each starts where
    # the previous one ends. One segment when both are the same point.
    Segments<public>: []navigation_path_segment

    @experimental
    @available { MinUploadedAtFNVersion := 4400 }
    # Fires once, with no value, when the world along this path changes, for
    # example when a wall is built across it. An `Await` or `Subscribe` that
    # starts after it fired receives nothing; use `IsStale`.
    StaleEvent<public>: listenable(tuple()) = external {}
  }

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # There is currently no navigable point at the destination.
  navigation_path_destination_non_navigable_error<public> := class<epic_internal><computes>(navigation_path_error) {}

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # Why `FindPath` returned no path. Each subclass is one reason.
  navigation_path_error<public> := class<epic_internal><abstract><computes><castable> {}

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # `Instigator` is gone or not in the scene.
  navigation_path_invalid_instigator_error<public> := class<epic_internal><computes>(navigation_path_error) {}

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # One segment of a path, from `Start` to `End`.
  navigation_path_segment<public> := class<epic_internal><unique><castable> {
    @experimental
    @available { MinUploadedAtFNVersion := 4400 }
    # Where this segment ends.
    End<public>: navigation_point

    @experimental
    @available { MinUploadedAtFNVersion := 4400 }
    # Where this segment starts.
    Start<public>: navigation_point
  }

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # There is currently no navigable point at the start.
  navigation_path_start_non_navigable_error<public> := class<epic_internal><computes>(navigation_path_error) {}

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # A place where a path segment starts or ends.
  navigation_point<public> := class<epic_internal><unique><castable> {
    @experimental
    @available { MinUploadedAtFNVersion := 4400 }
    # The point's world position, in centimeters.
    Position<public>: (/Verse.org/SpatialMath:)vector3
  }

  @experimental
  @export_metadata { Category := "NavigationRequirements"; Key := "Default"; Value := "" }
  @hide_in_editor
  # Keeps navigation available around this entity while it is in the scene.
  # Place it on entities that need navigation around them, whether they navigate
  # or not.
  navigation_seed_component<epic_internal><native> := class<final><final_super>(component) {
    OnAddedToScene<override>(): void = external {}

    OnRemovingFromScene<override>(): void = external {}

    @experimental
    # How far around this entity navigation is kept available, in centimeters,
    # from 1000 to 25000. A value outside that range uses the nearest limit, and
    # reading `Radius` returns that limit.
    var Radius<epic_internal>: float = external {}
  }

  @experimental
  @hide_in_editor
  # This class adds the navigation system to the world simulation entity.
  # This class adds the navigation system to the world simulation entity.
  navigation_system_component<epic_internal><native> := class<final_super>(component) {}
}

Perception<public> := module {
  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Run one refresh + sweep + dispatch across the world's whole broadphase
  # immediately, instead of waiting for the next tick. Detector selects which
  # world to step; the step itself is GLOBAL, not scoped to that detector. FOR
  # TESTS ONLY: it exists so a test can drive a deterministic sweep rather than
  # sleeping for a tick, and nothing in shipping content should call it.
  ForceRefreshAndSweep<epic_internal><native>(Detector: spatial_sense_detector)<transacts>: void

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Number of emitters whose geometry overlaps this detector as of the most
  # recent sweep. This is computed geometry, which can be ahead of what dispatch
  # has delivered, so it is NOT a count of delivered Active events. FOR TESTS
  # ONLY: content receives overlap through OnSpatialChange, and
  # GetDetectorOverlaps returns the overlapping emitters themselves.
  GetDetectorOverlapCount<epic_internal><native>(Detector: spatial_sense_detector)<transacts>: int

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Number of detectors an emission from this emitter would reach right now,
  # computed on demand rather than from the last sweep. FOR TESTS ONLY: it
  # exists so a test can assert on the on-demand query path, which content
  # reaches only indirectly through a sense's own Emit.
  # Distinct from GetDetectorOverlapCount, which reports a detector's swept
  # residency: this one answers the emission question, and the two can
  # legitimately differ for an emitter that is not enrolled in the broadphase.
  QueryDetectorOverlapCount<epic_internal><native>(Emitter: spatial_sense_emitter)<transacts>: int

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Stands in for an actor that made a noise, so an engine-side sound can be
  # attributed in Verse.
  # Subscribers see a `hearing_emitter_component`, because it is one - the actor
  # behind it is never surfaced. Attached to the actor's interop entity, so
  # `GetRepresentedEntity` already resolves to the right subject and `Position`
  # already tracks the actor.
  actor_hearing_emitter_component<epic_internal><native> := class<final_super>(hearing_emitter_component) {
    GetPassiveHearingData<override>()<transacts>: hearing_data = external {}
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Stands in for an actor seen by a detector, so the sighting can be attributed
  # in Verse.
  # Subscribers see a `sight_emitter_component`, because it is one - the actor
  # behind it is never surfaced. Attached to the actor's interop entity, so
  # `GetRepresentedEntity` already resolves to the right subject and `Position`
  # already tracks the actor.
  actor_sight_emitter_component<epic_internal><native> := class<final_super>(sight_emitter_component) {}

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Hearing perception data.
  hearing_data<public> := class<castable> {
    # Loudness at the source, in decibels.
    Loudness<public>: float

    # Global position the sound came from, at observation time.
    Position<public>: (/Verse.org/SpatialMath:)vector3 = external {}

    # Tags classifying this sound.
    SoundTags<public>: []tag = external {}
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Perception event for Hearing.
  hearing_detection_event<public> := class(sense_detection_event) {
    # Active or Inactive for passive audible sources.
    # Instant for one-shot pulses fired via Emit.
    DetectionState<override>: sense_detection_state

    # The `hearing_detector_component` that observed this detection.
    Detector<public>: hearing_detector_handle

    # The `hearing_emitter_component` that produced this detection.
    Emitter<public>: component_handle(hearing_emitter_component)

    # Snapshot of the hearing_data at event time.
    HearingData<public>: hearing_data
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Marks an entity as something that can hear.
  hearing_detector_component<public><native> := class<final_super>(component, spatial_sense_detector) {
    # The emitter type this detector pairs with.
    EmitterType<override>: castable_subtype(spatial_sense_emitter) = external {}

    OnBeginSimulation<override>(): void = external {}

    OnEndSimulation<override>(): void = external {}

    # Deliver a one-shot Instant event for a noise raised outside Verse, so one
    # sound reaches both engine listeners and hearing detectors.
    # Reads its data from Emitter, which for an
    # `actor_hearing_emitter_component` reports the loudness the caller stored
    # on it and the position of the entity it stands on.
    OnNoiseHeard<epic_internal><native_callable>(Emitter: hearing_emitter_component)<transacts>: void = external {}

    OnSimulate<override>()<suspends>: void = external {}

    OnSpatialChange<override>(
      Emitter: spatial_sense_emitter,
      State: sense_detection_state
    )<transacts>: void = external {}

    # Subscribes Receiver to hearing events.
    # When a `hearing_detection_event` from this detector passes Filter, it is
    # sent down to Receiver.
    # Cancel the returned cancelable to unsubscribe.
    Subscribe<public>(Receiver: entity, Filter: hearing_filter)<transacts>: cancelable = external {}
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Handle to a `hearing_detector_component`. Use to read the current
  # `hearing_data` for an emitter during an active detection.
  hearing_detector_handle<public> := class<epic_internal><final><computes>(
    component_handle(hearing_detector_component)
  ) {
    # Returns the current hearing_data for the given emitter as heard by
    # this detector.
    # Fails if the detector is not currently detecting the given emitter.
    GetCurrentHearingData<public>(
      Emitter: component_handle(hearing_emitter_component)
    )<transacts><decides>: hearing_data = external {}
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Marks an entity as something that can be heard.
  hearing_emitter_component<public><native> := class<final_super>(component, spatial_sense_emitter) {
    # Fires a one-shot hearing_detection_event with DetectionState = Instant to
    # overlapping detectors, carrying the given SenseData.
    # Fires regardless of PassiveEmissionEnabled.
    Emit<public>(SenseData: hearing_data): void = external {}

    # Returns this emitter's passive hearing_data.
    GetPassiveHearingData<public>()<transacts>: hearing_data = external {}

    # Returns the entity this emitter attributes perceptions to.
    # Override for dynamic attribution.
    # Defaults to the emitter's own entity.
    GetRepresentedEntity<public>()<transacts>: entity_handle = external {}

    OnBeginSimulation<override>(): void = external {}

    OnEndSimulation<override>(): void = external {}

    # Whether passive emission is active.
    # When true, this emitter is discoverable by hearing detectors via its
    # passive channel.
    # Emit pulses are unaffected.
    var PassiveEmissionEnabled<public>: logic = external {}

    @editable
    # Passive Loudness at the source, in decibels.
    var PassiveEmissionLoudness<public>: float

    @editable
    # Passive emission Tags applied to this emitter's sound.
    var PassiveEmissionSoundTags<public>: []tag = external {}
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Predicate invoked per `hearing_detection_event`.
  # The event is delivered to the subscriber only when the filter succeeds.
  hearing_filter<public> := type { _(: hearing_detection_event)<decides><reads>: void }

  using { /Verse.org/Native }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  using { /Verse.org/Simulation/Tags }
  using { /Verse.org/SpatialMath }
  # Verse path: /Verse.org/Perception
  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  # Common fields on every sense detection event.
  sense_detection_event<public> := class(scene_event) {
    # The entity this perception attributes to.
    DetectedEntity<public>: entity_handle

    # Whether this event begins, ends, or is a single instant detection.
    DetectionState<public>: sense_detection_state
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  # Detection lifecycle stage carried on every perception event.
  sense_detection_state<public><native> := enum<open> {
    # Continuous detection begins.
    Active

    # Continuous detection ends.
    Inactive

    # A single fire-and-done detection with no begin/end pairing.
    Instant
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Sight perception data.
  sight_data<public> := class<castable> {
    # Perceived clarity of the entity from `0.0` (invisible) to `1.0`
    # (fully clear).
    Clarity<public>: float = external {}

    # Global position of the detector when the event was delivered.
    DetectorPosition<public>: (/Verse.org/SpatialMath:)vector3 = external {}

    # Global position of the represented entity when the event was delivered.
    Position<public>: (/Verse.org/SpatialMath:)vector3 = external {}
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Perception event for Sight.
  sight_detection_event<public> := class(sense_detection_event) {
    # The entity this perception attributes to.
    DetectedEntity<override>: entity_handle

    # The detection state at event time.
    DetectionState<override>: sense_detection_state

    # The `sight_detector_component` that observed this detection.
    Detector<public>: sight_detector_handle

    # The `sight_emitter_component` that produced this detection.
    Emitter<public>: component_handle(sight_emitter_component)

    # Snapshot of the sight_data at event time.
    SightData<public>: sight_data
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Marks an entity as something that can see.
  # HalfAngle, Range, and NearClipRadius together define the sight cone, aligned
  # along the entity's Forward axis.
  sight_detector_component<public><native> := class<final_super>(component) {
    OnBeginSimulation<override>(): void = external {}

    OnEndSimulation<override>(): void = external {}

    OnSimulate<override>()<suspends>: void = external {}

    # Subscribes Receiver to sight events.
    # When a `sight_detection_event` from this detector passes Filter, it is
    # sent down to Receiver.
    # Cancel the returned cancelable to unsubscribe.
    Subscribe<public>(Receiver: entity, Filter: sight_filter)<transacts>: cancelable = external {}

    @editable
    # Cone half-angle in radians. Clamped between `0.0` and `pi`.
    var HalfAngle<public><native>: float

    @editable
    # Additional radians beyond HalfAngle before an Active detection transitions
    # to Inactive.
    var HysteresisAngle<public><native>: float = external {}

    @editable
    # Additional centimeters beyond Range before an Active detection transitions
    # to Inactive.
    var HysteresisRange<public><native>: float = external {}

    @editable
    # Radius in centimeters around the sensor within which emitters are
    # not perceived.
    var NearClipRadius<public><native>: float = external {}

    @editable
    # Cone length in centimeters.
    var Range<public><native>: float
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Handle to a `sight_detector_component`. Use to read the current sight_data
  # for an emitter during an active detection.
  sight_detector_handle<public> := class<epic_internal><final><computes>(component_handle(sight_detector_component)) {
    # Returns the current sight_data for the given emitter as seen by
    # this detector.
    # Fails if the detector is not currently detecting the given emitter.
    GetCurrentSightData<public>(
      Emitter: component_handle(sight_emitter_component)
    )<transacts><decides>: sight_data = external {}
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Marks an entity as something that can be seen.
  sight_emitter_component<public><native> := class<final_super>(component) {
    # Returns the entity this emitter attributes perceptions to.
    # Override for dynamic attribution, e.g. a held weapon attributing to
    # its wielder.
    # Defaults to the entity this emitter is attached to.
    GetRepresentedEntity<public>()<transacts>: entity_handle = external {}

    # Returns this emitter's current sight_data, evaluated from the given
    # detector position.
    GetSightData<public>(DetectorPosition: (/Verse.org/SpatialMath:)vector3)<transacts>: sight_data = external {}

    OnBeginSimulation<override>(): void = external {}

    OnEndSimulation<override>(): void = external {}

    # Whether this emitter is currently perceivable by sight detectors. Set to
    # false to suppress passive detection.
    var PassiveEmissionEnabled<public>: logic = external {}

    # Points on the entity whose visibility determines the entity's visibility.
    # The entity is perceived while any of these points are visible and its
    # transform is inside the detector's cone.
    # An empty array defaults to a single point at the attached
    # entity's transform.
    var VisibilityPoints<public>: []origin = external {}
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Predicate invoked per sight_detection_event. The event is delivered to the
  # subscriber only when the filter succeeds.
  sight_filter<public> := type { _(: sight_detection_event)<decides><reads>: void }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Paired with a `spatial_sense_emitter`, implement this interface on a
  # `component` to mark it as a sense detector. Detects from a point at the
  # entity's transform.
  # A `mesh_component` can be added to the entity to define a detection volume.
  # A detector detects a sense when either an emitter is inside a detector's
  # volume or a detector is inside an emitter's volume.
  # On detection, `OnSpatialChange` is invoked.
  spatial_sense_detector<public><native> := interface {
    # The emitter type this detector pairs with.
    EmitterType<public>: castable_subtype(spatial_sense_emitter)

    # Fires on overlap changes between this detector and a paired emitter.
    OnSpatialChange<protected><native_callable>(
      Emitter: spatial_sense_emitter,
      State: sense_detection_state
    )<transacts>: void = external {}

    # Enrolls this detector in the perception system so it can perceive
    # emitters. Fails if the implementer is not a `component`, or is already
    # enrolled. Cancel the returned cancelable to unenroll.
    RegisterDetector<public><final>()<transacts><decides>: cancelable = external {}
  }

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Paired with a `spatial_sense_detector`, implement this interface on a
  # `component` to mark it as a sense emitter.
  # Emits as a point at the entity's transform. A `mesh_component` can be added
  # to the entity to define an emission volume.
  # An emitter is detected when either an emitter is inside a detector's volume
  # or a detector is inside an emitter's volume.
  spatial_sense_emitter<public><native> := interface {
    # Enrolls this emitter in the spatial perception system so detectors can
    # find it. Fails if the implementer is not a `component`, or is already
    # enrolled. Cancel the returned cancelable to unenroll.
    RegisterEmitter<public><final>()<transacts><decides>: cancelable = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  # Touch perception data. Carries the underlying collision_hit verbatim so
  # consumers get impulse, contact location, normal, other-entity reference, and
  # any other collision fields the platform exposes.
  touch_data<public> := class<castable> {
    # The collision hit that produced this detection.
    Hit<public>: collision_hit
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  # Touch perception event. DetectionState is Active on the first mesh_part
  # contact with an emitter, Inactive when the last separates. TouchData is a
  # snapshot fixed at the transition; for values tracking the ongoing contact
  # call Detector.GetCurrentTouchData during Active. Cast an incoming
  # scene_event via touch_detection_event[E] for typed access.
  touch_detection_event<public> := class(sense_detection_event) {
    # Active or Inactive; touch is continuous and never emits Instant.
    DetectionState<override>: sense_detection_state

    # The detector that felt the touch.
    Detector<public>: touch_detector_handle

    # The emitter that was touched.
    Emitter<public>: component_handle(touch_emitter_component)

    # Snapshot of the contact for this transition.
    TouchData<public>: touch_data
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  # Marks an entity as something that perceives touch. Sources collision events
  # from its Meshes. The detector defers subscribing to those mesh events until
  # it has at least one subscriber, and tears the subscriptions down when the
  # last subscriber cancels.
  touch_detector_component<public> := class<final_super>(component) {
    # Add mesh components to the detector's collision-event sources. If the
    # detector currently has active subscribers, the collision listeners are
    # re-wired immediately to include the new meshes.
    AddMeshComponents<public>(NewMeshes: []mesh_component)<transacts>: void = external {}

    OnBeginSimulation<override>(): void = external {}

    OnEndSimulation<override>(): void = external {}

    OnSimulate<override>()<suspends>: void = external {}

    # Remove mesh components from the detector's collision-event sources. If the
    # detector currently has active subscribers, the collision listeners are
    # re-wired to drop the removed meshes.
    RemoveMeshComponents<public>(TargetMeshes: []mesh_component)<transacts>: void = external {}

    # Subscribe Receiver to touch events from this detector. Filter runs against
    # each event; deciding delivers to Receiver.OnReceive (via SendDown). Cancel
    # the returned cancelable to unsubscribe. On the first subscriber the
    # detector wires up its mesh collision listeners.
    Subscribe<public>(Receiver: entity, Filter: touch_filter)<transacts>: cancelable = external {}

    # Continuing-collide callbacks received; steady while a contact is live.
    var DebugContinuedFires<epic_internal>: int = external {}

    # Contacts closed by an emitter announcing its removal rather than by
    # an end-collide.
    var DebugEmitterClosed<epic_internal>: int = external {}

    # Begin-collide hits with no touch_emitter_component anywhere up
    # the ancestry.
    var DebugEmitterMissed<epic_internal>: int = external {}

    # Begin-collide hits whose other party resolved to a touch_emitter_component
    # up the ancestry.
    var DebugEmitterResolved<epic_internal>: int = external {}

    # Events handed to the dispatch queue: one per accepting subscriber
    # per event.
    var DebugEnqueued<epic_internal>: int = external {}

    # Begin-collide callbacks received.
    var DebugEnterFires<epic_internal>: int = external {}

    # End-collide callbacks received.
    var DebugExitFires<epic_internal>: int = external {}

    # Live collide listeners: three per collidable mesh_part while subscribed,
    # zero otherwise.
    var DebugListenerCount<epic_internal>: int = external {}

    # Hits with no identifiable mesh_part, where residency falls back to closing
    # on the first end-collide.
    var DebugPartUnresolved<epic_internal>: int = external {}

    @editable
    # Mesh components whose collision events feed this detector. Multiple meshes
    # suit entities like vehicles with many collision-participating meshes but
    # one touch listener. Left empty, the detector uses a mesh_component on its
    # own entity at simulation start.
    var<private> Meshes<public>: []mesh_component = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  # Handle to a `touch_detector_component`.
  touch_detector_handle<public> := class<epic_internal><final><computes>(component_handle(touch_detector_component)) {
    # Return the latest touch_data cached for Emitter. Succeeds while the
    # detector has an open contact with it, fails otherwise. Refreshed on every
    # continuing-collide signal.
    GetCurrentTouchData<public>(
      Emitter: component_handle(touch_emitter_component)
    )<transacts><decides>: touch_data = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  # Marks an entity as something that can be touched. Placement matters:
  # collisions look upward through the scene graph from the colliding entity to
  # find the nearest ancestor bearing a touch_emitter_component; a collision
  # with no touch_emitter anywhere in the ancestry fires no event.
  touch_emitter_component<public> := class<final_super>(component) {
    # The entity this emitter attributes perceptions to. Defaults to the
    # emitter's own entity; override for dynamic attribution.
    GetRepresentedEntity<public>()<transacts>: entity_handle = external {}

    OnRemovingFromScene<override>(): void = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  # Predicate invoked per touch_detection_event; deciding delivers the event to
  # the subscriber.
  touch_filter<public> := type { _(: touch_detection_event)<decides><reads>: void }
}

@cpp_name("verse::VerseNative_Verse_org_Persona_module_impl")
# Module import path: /Verse.org/Persona
Persona<epic_internal> := module {
  Cast<epic_internal><native>(__dupe___unnamed_parameter_0: any, t: type)<decides><converges>: t

  # From a JSON string representing a sparse array where each element, if it
  # exists, conforms to the corresponding type element, produce array of
  # optional values.
  FromJson<epic_internal><native>((
    __dupe___unnamed_parameter_0: string,
    __dupe___unnamed_parameter_1: []subtype(t)
  ) where t: type)<decides><reads><converges>: []?t

  # From a JSON string conforming to the schema for a type, produce a value of
  # that type.
  FromJson<epic_internal><native>(__dupe___unnamed_parameter_0: string, t: type)<decides><reads><converges>: t

  # From an array of types produce a JSON schema corresponding to an object with
  # optional fields of name 0, 1, etc., i.e. a sparse array.
  ToJson<epic_internal><native>(__dupe___unnamed_parameter_0: []type)<decides><reads><converges>: string

  # From a type produce a JSON schema.
  ToJson<epic_internal><native>(__dupe___unnamed_parameter_0: type)<decides><reads><converges>: string
}

# Verse path: /Verse.org
# Module import path: /Verse.org/Predicts
Predicts<public> := module {
  PredictsDebugAddClientWithID<epic_internal><native>(ClientID: int)<transacts>: void

  PredictsDebugCallFunc<epic_internal><native>(__dupe___unnamed_parameter_0: int)<transacts>: void

  PredictsDebugCallPendingTickFunctions<epic_internal><native>()<transacts>: void

  PredictsDebugCheckClientAbortedContextAndReset<epic_internal><native>()<transacts><decides>: void

  PredictsDebugClientMode<epic_internal><native>(NodeID: int)<transacts><decides>: void

  PredictsDebugFindNamedID<epic_internal><native>(Name: string)<transacts><decides>: int

  PredictsDebugFindObject<epic_internal><native>(ObjectID: int)<transacts><decides>: any

  PredictsDebugFindObjectID<epic_internal><native>(Obj: any)<transacts><decides>: int

  PredictsDebugFindObjectNamed<epic_internal><native>(Name: string)<transacts><decides>: any

  PredictsDebugGCPinObject<epic_internal><native>(__dupe___unnamed_parameter_0: any)<transacts>: void

  PredictsDebugGCUnpinObject<epic_internal><native>(__dupe___unnamed_parameter_0: any)<transacts>: void

  PredictsDebugGetClientExecutionTimeLimit<epic_internal><native>()<transacts><predicts>: float

  PredictsDebugGetClientExecutionTimeRemaining<epic_internal><native>()<transacts><predicts>: float

  PredictsDebugGetObjectGen<epic_internal><native>(Obj: any)<transacts><decides>: int

  PredictsDebugGetObjectSeq<epic_internal><native>(Obj: any)<transacts><decides>: int

  PredictsDebugIsFrankenClient<epic_internal><native>()<transacts><decides>: void

  PredictsDebugIsFrankenServer<epic_internal><native>()<transacts><decides>: void

  PredictsDebugIsFrankenTest<epic_internal><native>()<transacts><decides>: void

  PredictsDebugIsObjectFieldDirty<epic_internal><native>(Obj: any, FieldName: string)<transacts><decides>: void

  PredictsDebugNameID<epic_internal><native>(ID: int, Name: string)<transacts>: void

  PredictsDebugNameObject<epic_internal><native>(Obj: any, Name: string)<transacts><decides>: void

  PredictsDebugRegisterFunc<epic_internal><native>(
    __dupe___unnamed_parameter_0: int,
    __dupe___unnamed_parameter_1: type { _()<predicts>: void }
  )<transacts>: int

  PredictsDebugRemoveClientWithID<epic_internal><native>(ClientID: int)<transacts>: void

  PredictsDebugReplicateToClients<epic_internal><native>()<transacts>: void

  PredictsDebugResetAllDataAndCallbacks<epic_internal><native>()<transacts>: void

  PredictsDebugResetClientCircuitBreaker<epic_internal><native>()<transacts>: void

  PredictsDebugServerMode<epic_internal><native>()<transacts>: void

  PredictsDebugSetCircuitBreakerParams<epic_internal><native>(Capacity: float, LeakRate: float)<transacts>: void

  PredictsDebugSetCircuitBreakerWarnOnly<epic_internal><native>(WarnOnly: logic)<transacts>: void

  PredictsDebugSetClientExecutionLimits<epic_internal><native>(
    FrameBudgetSeconds: float,
    MaxLoopIterations: int
  )<transacts>: void

  PredictsDebugSetClientExecutionTimeOverride<epic_internal><native>(Seconds: float)<transacts>: void

  PredictsDebugSetClientHangThresholdSeconds<epic_internal><native>(Seconds: float)<transacts>: void

  PredictsDebugSetNativeClassCompatibilityEnforcementCVar<epic_internal><native>(Mode: int)<transacts>: void

  PredictsDebugSetPredictsEnabledCVar<epic_internal><native>(Enabled: logic)<transacts>: void

  PredictsDebugTryCallFunc<epic_internal><native>(__dupe___unnamed_parameter_0: int)<transacts>: logic

  PredictsDebugUnregisterFunc<epic_internal><native>(__dupe___unnamed_parameter_0: int)<transacts>: void

  PredictsDebugUseReachabilityBasedReplication<epic_internal><native>()<transacts>: void

  PredictsIsRunningOnServer<epic_internal><native>()<transacts><decides><predicts>: void

  PredictsServerMarkObjectField<epic_internal><native>(Obj: any, FieldName: string)<transacts>: void

  PredictsServerRegisterObject<epic_internal><native>(__dupe___unnamed_parameter_0: any)<transacts>: any
}

Presentation<public> := module {
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  # Verse path: /Verse.org/Presentation
  change_description_component_event<epic_internal> := class(scene_event) {
    DescriptionComponent<public>: ?description_component = external {}

    Entity<public>: entity
  }

  # Component that holds the details for an entity, such as name
  # and description.
  description_component<public><native> := class<final_super>(component, has_description) {
    OnBeginSimulation<override>(): void = external {}

    OnDescriptionChanged<epic_internal><native_callable>(): void = external {}

    OnEndSimulation<override>(): void = external {}

    var Description<override>: message = external {}

    var Name<override>: message = external {}

    var ShortDescription<override>: message = external {}
  }

  # Interface that provides descriptive names or text.
  has_description<public><native> := interface {
    @editable
    # The full description of this entity.
    var Description<public>: message

    @editable
    # The display name of this entity.
    var Name<public>: message

    @editable
    # A shortened description of this entity.
    var ShortDescription<public>: message
  }
}

@available { MinUploadedAtFNVersion := 4300 }
# Module import path: /Verse.org/Progression
Progression<public> := module {
  ComposeActivationGuardResult<epic_internal><native_callable>(
    QuestRefused: logic,
    Objective: objective
  ): result(void, []objective_error) = external {}

  ComposeCompletionGuardResult<epic_internal><native_callable>(
    QuestRefused: logic,
    Objective: objective,
    Reason: complete_objective_reason
  ): result(void, []objective_error) = external {}

  ComposeDeactivationGuardResult<epic_internal><native_callable>(
    QuestRefused: logic,
    Objective: objective
  ): result(void, []objective_error) = external {}

  FindRewardRecipient<epic_internal><native>(Owner: entity)<decides><reads>: entity_progression_reward_recipient

  FindRewardRecipients<epic_internal><native>(
    Reward: progression_reward,
    Entities: []entity
  )<reads>: []progression_reward_recipient

  FindUnlockOwnedBy<epic_internal><native>(Owner: entity, UnlockClass: subtype(unlock))<decides><reads>: unlock

  GetLevelsOwnedBy<epic_internal><native>(
    Owner: entity,
    HostClass: subtype(has_progression_level)
  )<reads>: []progression_level

  GetUnlocksOwnedBy<epic_internal><native>(Owner: entity, HostClass: subtype(has_unlocks))<reads>: []unlock

  GrantRewardToEntities<epic_internal>(
    Reward: progression_reward,
    Entities: []entity,
    Source: progression_reward_source
  )<transacts>: result([]progression_reward_grant, []progression_reward_error) = external {}

  MakeAbandonQuestErrorResult<epic_internal><native_callable>(): result(void, []quest_error) = external {}

  MakeAbandonQuestErrorResultFrom<epic_internal><native_callable>(
    Error: quest_error
  ): result(void, []quest_error) = external {}

  MakeActivateObjectiveErrorResult<epic_internal><native_callable>(): result(void, []objective_error) = external {}

  MakeAddQuestErrorResultFrom<epic_internal><native_callable>(
    Error: add_quest_error
  ): result(quest, []add_quest_error) = external {}

  MakeCompleteObjectiveErrorResult<epic_internal><native_callable>(): result(void, []objective_error) = external {}

  MakeDeactivateObjectiveErrorResult<epic_internal><native_callable>(): result(void, []objective_error) = external {}

  MakeJoinQuestErrorResult<epic_internal><native_callable>(): result(quest_membership, []quest_error) = external {}

  MakeJoinQuestErrorResultFrom<epic_internal><native_callable>(
    Error: quest_error
  ): result(quest_membership, []quest_error) = external {}

  MakeJoinQuestSuccessResult<epic_internal><native_callable>(
    Membership: quest_membership
  ): result(quest_membership, []quest_error) = external {}

  MakeObjectiveSuccessResult<epic_internal><native_callable>(): result(void, []objective_error) = external {}

  MakeQuestSuccessResult<epic_internal><native_callable>(): result(void, []quest_error) = external {}

  MakeRestoreMembershipErrorResult<epic_internal><native_callable>(): result(void, []quest_error) = external {}

  MakeRevokeQuestErrorResult<epic_internal><native_callable>(): result(void, []remove_quest_error) = external {}

  MakeRevokeQuestErrorResultFrom<epic_internal><native_callable>(
    Error: remove_quest_error
  ): result(void, []remove_quest_error) = external {}

  MakeRevokeQuestSuccessResult<epic_internal><native_callable>(): result(void, []remove_quest_error) = external {}

  MergeExtensionProgress<epic_internal>(
    Data: progression_level_extension_progress_data,
    Added: progression_level_extension_progress_data
  )<computes>: progression_level_extension_progress_data = external {}

  # Module import path: /Verse.org/Progression/ProgressionRewardResults
  ProgressionRewardResults<epic_internal> := module {
    MakeGrantRefusedResult<epic_internal><native_callable>(): result(void, []progression_reward_error) = external {}

    MakeReceiveRefusedResult<epic_internal><native_callable>(): result(void, []progression_reward_error) = external {}

    MakeRecordRefusedResult<epic_internal><native_callable>(): result(void, []progression_reward_error) = external {}

    MakeRewardGrantSuccessResult<epic_internal><native_callable>(
      Grant: progression_reward_grant
    ): result(progression_reward_grant, []progression_reward_error) = external {}

    MakeRewardGrantsSuccessResult<epic_internal><native_callable>(
      Grants: []progression_reward_grant
    ): result([]progression_reward_grant, []progression_reward_error) = external {}

    MakeRewardRecipientsSuccessResult<epic_internal><native_callable>(
      Recipients: []progression_reward_recipient
    ): result([]progression_reward_recipient, []progression_reward_error) = external {}

    MakeRewardSuccessResult<epic_internal><native_callable>(): result(void, []progression_reward_error) = external {}
  }

  @experimental
  # Module import path: /Verse.org/Progression/ProgressionTime
  ProgressionTime<public> := module {
    @experimental
    UtcNowUnixSeconds<epic_internal><native>()<reads>: int
  }

  RegisterRewardRecipient<epic_internal><native>(Recipient: entity_progression_reward_recipient): void

  RegisterUnlockCollection<epic_internal><native>(Collection: unlock_collection, Owner: entity): void

  RemoveExtensionProgress<epic_internal>(
    Data: progression_level_extension_progress_data,
    Claimed: progression_level_extension_progress_data
  )<computes>: progression_level_extension_progress_data = external {}

  SetUnlockCollectionObservers<epic_internal><native>(Collection: unlock_collection, Observers: []agent): void

  UnregisterRewardRecipient<epic_internal><native>(Recipient: entity_progression_reward_recipient): void

  UnregisterUnlockCollection<epic_internal><native>(Collection: unlock_collection): void

  abandon_quest_error<epic_internal><native> := class<epic_internal>(quest_error) {}

  abandon_quest_vetoed_error<epic_internal><native> := class<epic_internal>(abandon_quest_error) {}

  activate_objective_error<epic_internal><native> := class<epic_internal>(objective_error) {}

  add_quest_error<epic_internal><native> := class<epic_internal> {}

  add_quest_vetoed_error<epic_internal><native> := class<epic_internal>(add_quest_error) {}

  # A quest participant backed by an agent.
  agent_quest_participant<public><native> := class(quest_participant) {
    # The agent this participant represents.
    Agent<public><native>: agent
  }

  complete_objective_error<epic_internal><native> := class<epic_internal>(objective_error) {}

  # Why an objective completed.
  complete_objective_reason<public><native> := class<abstract><castable> {}

  using { /Verse.org/SceneGraph }
  composite_progression_reward<epic_internal> := class(progression_reward) {
    OnGrant<override>(Context: progression_reward_grant_context)<transacts>: void = external {}

    OnPreview<override>(Context: progression_reward_grant_context)<transacts>: void = external {}

    Rewards<epic_internal>: []progression_reward = external {}
  }

  deactivate_objective_error<epic_internal><native> := class<epic_internal>(objective_error) {}

  delayed_xp_extension<epic_internal><native> := class(progression_level_extension, has_delayed_xp) {
    ApplyDelayedXP<override><native>(): void

    DiscardDelayedXP<override><native>(): void

    FilterIncomingXP<override><native>(Amount: int, Source: ?entity): int

    GetDelayedLifetimeXP<epic_internal><native>()<reads>: int

    GetDelayedXP<override><native>()<reads>: int

    RestoreHeldXP<epic_internal><native>(DelayedXP: int, DelayedLifetimeXP: int): void

    RestoreProgress<override>(
      Data: progression_level_extension_progress_data
    ): progression_level_extension_progress_data = external {}

    SnapshotProgress<override>()<reads>: progression_level_extension_progress_data = external {}

    bPersistProgress<epic_internal><native>: logic = external {}
  }

  delayed_xp_progress_data<epic_internal> := class<final><persistable><computes> {
    DelayedLifetimeXP<epic_internal>: int = external {}

    DelayedXP<epic_internal>: int = external {}
  }

  entity_progression_reward_recipient<epic_internal><native> := class(progression_reward_recipient) {
    GetEntity<final><override>()<reads>: ?entity = external {}

    Owner<epic_internal><native>: entity
  }

  entity_progression_reward_source<epic_internal><native> := class<final>(progression_reward_source) {
    Entity<epic_internal><native>: entity

    GetEntity<override>()<reads>: ?entity = external {}

    GetSourceId<override><native>()<reads>: string
  }

  using { /Verse.org/AgentGroup }
  using { /Verse.org/Assets }
  using { /Verse.org/Presentation }
  using { /Verse.org/Simulation }
  epic_quest_participant_component<epic_internal><native> := class<epic_internal>(quest_participant_component) {
    ClearTrackedQuests<epic_internal><final><native>()<transacts>: void

    OnBeginSimulation<override>(): void = external {}

    TrackQuest<epic_internal><final><native>(Quest: quest)<transacts><decides>: void

    UntrackQuest<epic_internal><final><native>(Quest: quest)<transacts>: void

    var<private> ObservedQuests<epic_internal><native>: []quest = external {}

    var<private> TrackedQuests<epic_internal><native>: []quest = external {}
  }

  excess_xp_extension<epic_internal><native> := class(progression_level_extension, has_excess_xp) {
    FilterXPPastCap<override><native>(Amount: int, Source: ?entity): int

    GetExcessXP<override><native>()<reads>: int

    ReleaseXPUpToCap<override><native>(Room: int): int

    RestoreExcessXP<epic_internal><native>(Amount: int): void

    RestoreProgress<override>(
      Data: progression_level_extension_progress_data
    ): progression_level_extension_progress_data = external {}

    SnapshotProgress<override>()<reads>: progression_level_extension_progress_data = external {}
  }

  # The objective's work can no longer be accomplished.
  fail_objective_reason<public><native> := class(complete_objective_reason) {}

  failed_quest_completion<epic_internal><native> := class(quest_completion_context) {}

  grant_progression_reward_error<epic_internal><native> := class<epic_internal>(progression_reward_error) {}

  has_delayed_xp<epic_internal> := interface(progression_level_policy) {
    ApplyDelayedXP<epic_internal>(): void

    DiscardDelayedXP<epic_internal>(): void

    GetDelayedXP<epic_internal>()<reads>: int
  }

  has_excess_xp<epic_internal> := interface(progression_level_policy) {
    GetExcessXP<epic_internal>()<reads>: int
  }

  # Implemented by types that hold an `objective`.
  has_objective<public><native> := interface {
    # Native read of `Objective` for the contributor walk; creators read the
    # field directly.
    GetObjective<epic_internal><final><native_callable>()<reads>: objective = external {}

    # Replaces the objective.
    SetObjective<public><native_callable>(InObjective: objective)<transacts>: void = external {}

    # The objective this type holds.
    # Write it with `SetObjective`.
    var<protected> Objective<public><native>: objective
  }

  # Implement on an objective type that tracks contributing agents.
  has_objective_contributors<public><native> := interface {
    # Records `Agent` as a contributor.
    AddContributor<public><native_callable>(Agent: agent)<transacts>: void = external {}

    # Records that `Agent` no longer contributes.
    RemoveContributor<public><native_callable>(Agent: agent)<transacts>: void = external {}

    # Contributing agents, one record per `AddContributor` call.
    # Write them through `AddContributor` / `RemoveContributor`.
    var<protected> Contributors<public><native>: []agent = external {}
  }

  has_progression_level<epic_internal><native> := interface {
    GetLevel<epic_internal>()<reads>: progression_level
  }

  has_progression_reward_weight<epic_internal> := interface {
    Requirement<epic_internal>: ?progression_reward_requirement = external {}

    Weight<epic_internal>: float = external {}
  }

  has_progression_rewards<epic_internal> := interface {
    AcceptedRecipients<epic_internal><final>(
      Reward: progression_reward,
      Recipients: []progression_reward_recipient
    )<reads>: []progression_reward_recipient = external {}

    CanReceive<epic_internal>(
      Recipient: progression_reward_recipient,
      Reward: progression_reward
    )<reads>: result(void, []progression_reward_error) = external {}

    GrantRewards<epic_internal><final>(
      Recipients: []progression_reward_recipient,
      Source: progression_reward_source
    )<transacts>: []progression_reward_grant = external {}

    PreviewGrants<epic_internal><final>(
      Recipient: progression_reward_recipient,
      Source: progression_reward_source
    )<transacts>: []progression_reward_grant = external {}

    PreviewRecipients<epic_internal><final>(
      Recipients: []progression_reward_recipient
    )<reads>: []tuple(progression_reward, []progression_reward_recipient) = external {}

    var Rewards<epic_internal>: []progression_reward = external {}
  }

  has_quest_bundle<epic_internal><native> := interface {
    SetQuestBundle<epic_internal><final><native_callable>(
      InQuestBundle: subtype(quest_bundle)
    )<transacts>: void = external {}

    var<private> QuestBundle<epic_internal><native>: subtype(quest_bundle) = external {}
  }

  @experimental
  has_quest_expiration<epic_internal><native> := interface {
    IsExpired<epic_internal><final><native_callable>()<decides><reads>: void = external {}

    SetExpirationTimeSeconds<epic_internal><final><native_callable>(
      InExpirationTimeSeconds: int
    )<transacts>: void = external {}

    var<private> ExpirationTimeSeconds<epic_internal><native>: int = external {}
  }

  has_repeating_levels<epic_internal> := interface(progression_level_policy) {
    GetRepeatDepth<epic_internal>()<reads>: int

    MaxLevel<epic_internal>: ?int = external {}

    RepeatedStepInflation<epic_internal>: float = external {}
  }

  has_unlocks<epic_internal><native> := interface {
    FindUnlock<epic_internal>(UnlockClass: subtype(unlock))<decides><reads>: unlock

    var<protected> Unlocks<epic_internal><native>: []unlock = external {}
  }

  join_quest_error<epic_internal><native> := class<epic_internal>(quest_error) {}

  join_quest_vetoed_error<epic_internal><native> := class<epic_internal>(join_quest_error) {}

  modular_progression_level<epic_internal><native> := class(progression_level) {
    Extensions<epic_internal><native>: []progression_level_extension = external {}

    FindExtension<epic_internal>(
      ExtensionType: castable_subtype(progression_level_policy)
    )<decides><reads>: ExtensionType = external {}
  }

  nested_progression_reward_grant<epic_internal><native> := class<final>(progression_reward_grant) {
    var<private> Children<epic_internal><native>: []progression_reward_grant = external {}
  }

  # A unit of trackable work with an `Inactive`, `Active` and `Complete`
  # lifecycle. Use it for anything from an objective that simply tracks a number
  # to a complex nested objective made of other objectives.
  #   * Eliminate 10 enemies: one counter that completes at its target.
  #   * Hold the point for 60 seconds: time accumulated while a condition holds.
  #   * Clear the dungeon: nested objectives that complete in sequence
  #     or together.
  objective<public><native> := class<abstract><castable><unique> {
    # Starts this objective; returns an error when it is already running or its
    # type refuses to start it, otherwise the errors `CanActivate` returned.
    Activate<public><final><native>()<transacts>: result(void, []objective_error)

    # Signaled when this objective is activated.
    ActivateEvent<public><final><native>: listenable(objective) = external {}

    # Succeeds if this objective may be activated; the default succeeds.
    # Veto by returning errors.
    CanActivate<public><native><native_callable>()<reads>: result(void, []objective_error)

    # Succeeds if this objective may be completed for `Reason`; the
    # default succeeds.
    # Veto by returning errors.
    CanComplete<public><native><native_callable>(
      Reason: complete_objective_reason
    )<reads>: result(void, []objective_error)

    # Succeeds if this objective may be deactivated; the default succeeds.
    # Veto by returning errors.
    CanDeactivate<public><native><native_callable>()<reads>: result(void, []objective_error)

    CanProgress<epic_internal><native><native_callable>()<decides><reads>: void

    # Reports this objective as complete for `Reason`; returns an error when its
    # type refuses the report, otherwise the errors `CanComplete` returned.
    Complete<public><final><native>(Reason: complete_objective_reason)<transacts>: result(void, []objective_error)

    # Signaled when this objective completes.
    CompleteEvent<public><final><native>: listenable(objective_complete_event_data) = external {}

    # Stops this objective; returns an error when it is not running, otherwise
    # the errors `CanDeactivate` returned.
    Deactivate<public><final><native>()<transacts>: result(void, []objective_error)

    # Signaled when this objective is deactivated.
    DeactivateEvent<public><final><native>: listenable(objective) = external {}

    # Returns a `message` describing progress, for example `"3 / 10"`.
    GetProgress<public><native><native_callable>()<reads>: message

    # Marks this objective's view dirty so holders re-render it.
    MarkObjectiveViewDirty<epic_internal><final><native>()<transacts>: void

    # Called when this objective starts.
    OnActivate<protected><native><native_callable>()<transacts>: void

    # Called after this objective is complete, possibly more than once.
    OnComplete<protected><native><native_callable>(Reason: complete_objective_reason)<transacts>: void

    # Called when this objective stops.
    OnDeactivate<protected><native><native_callable>()<transacts>: void

    # Signaled when this objective's progress changes.
    ProgressEvent<public><final><native>: listenable(objective) = external {}

    # Signals `ProgressEvent`.
    SignalProgressEvent<protected><final><native>()<transacts>: void

    # This objective's lifecycle state.
    var<private> State<public><native>: objective_state = external {}
  }

  # Delivered by `objective.CompleteEvent`.
  objective_complete_event_data<public><native> := struct<epic_internal> {
    # The objective that completed.
    Objective<public><native>: objective

    # Why it completed.
    Reason<public><native>: complete_objective_reason
  }

  # Returned when an objective lifecycle call cannot be honored.
  objective_error<public><native> := class<abstract><computes><castable> {}

  # Lifecycle state of an objective.
  objective_state<public><native> := enum<open> {
    # The objective is running and has not completed.
    Active

    # The objective has completed.
    Complete

    # The objective is not running and has not completed.
    Inactive
  }

  progression_level<epic_internal><native> := class<unique> {
    GetActiveLevelCap<epic_internal><final><native>()<decides><reads>: int

    GetCurrentLevelProgress<epic_internal><final><native>()<reads>: float

    GetCurrentXP<epic_internal><final><native>()<reads>: int

    GetFractionalLevel<epic_internal><final><native>()<reads>: float

    GetLevel<epic_internal><final><native>()<reads>: int

    GetMaxLevel<epic_internal><final><native>()<decides><reads>: int

    GetTotalLifetimeXPEarned<epic_internal><final><native>()<reads>: int

    GetXPForLevel<epic_internal><final><native>(TargetLevel: int)<decides><reads>: int

    GetXPIntoCurrentLevel<epic_internal><final><native>()<reads>: int

    GetXPToNextLevel<epic_internal><final><native>()<decides><reads>: int

    GrantXP<epic_internal><final><native>(Amount: int): void

    GrantXPFrom<epic_internal><final><native>(Amount: int, Source: ?entity): void

    LevelChangedEvent<epic_internal><final><native>: listenable(progression_level_changed_event) = external {}

    LevelSteps<epic_internal><native>: []int = external {}

    RestoreState<epic_internal><final><native>(XP: int, LifetimeXP: int): void

    RestoreStateSanitized<epic_internal><final><native>(
      XP: int,
      LifetimeXP: int,
      Level: float,
      Policy: progression_level_sanitize_policy
    ): void

    SetActiveLevelCap<epic_internal><final><native>(Cap: ?int): void

    XPChangedEvent<epic_internal><final><native>: listenable(xp_changed_event) = external {}

    bAllowDecrease<epic_internal><native>: logic = external {}
  }

  progression_level_changed_event<epic_internal><native> := class(scene_event) {
    NewLevel<epic_internal><native>: int = external {}

    OldLevel<epic_internal><native>: int = external {}

    ProgressionLevel<epic_internal><native>: ?progression_level = external {}

    Source<epic_internal><native>: ?entity = external {}
  }

  progression_level_extension<epic_internal><native> := class<abstract><castable>(progression_level_policy) {
    CumulativeXPForLevel<protected><native>(Level: int)<reads>: int

    CurveLastReachableLevel<protected><native>()<reads>: int

    CurveMaxLevel<protected><native>()<reads>: ?int

    FilterIncomingXP<protected><native>(Amount: int, Source: ?entity): int

    FilterXPPastCap<protected><native>(Amount: int, Source: ?entity): int

    GetOwningLevel<epic_internal><final><native>()<decides><reads>: progression_level

    OverridesCurve<protected><native>()<reads>: logic

    ReleaseXPUpToCap<protected><native>(Room: int): int

    RestoreProgress<epic_internal>(
      Data: progression_level_extension_progress_data
    ): progression_level_extension_progress_data = external {}

    SnapshotProgress<epic_internal>()<reads>: progression_level_extension_progress_data = external {}
  }

  progression_level_extension_progress_data<epic_internal> := class<final><persistable><computes> {
    DelayedXP<epic_internal>: ?delayed_xp_progress_data = external {}

    ExcessXP<epic_internal>: ?int = external {}
  }

  progression_level_policy<epic_internal> := interface<castable> {}

  progression_level_sanitize_policy<epic_internal><native> := enum {
    KeepLevel

    KeepXP
  }

  progression_reward<epic_internal><native> := class<abstract><unique><castable> {
    CanGrant<epic_internal><native_callable>()<reads>: result(void, []progression_reward_error) = external {}

    CanReceive<epic_internal><native_callable>(
      Recipient: progression_reward_recipient
    )<reads>: result(void, []progression_reward_error) = external {}

    Grant<epic_internal><final><native>(
      Recipient: progression_reward_recipient,
      Source: progression_reward_source
    )<transacts>: result(progression_reward_grant, []progression_reward_error)

    GrantAll<epic_internal><final><native>(
      Recipients: []progression_reward_recipient,
      Source: progression_reward_source
    )<transacts>: result([]progression_reward_grant, []progression_reward_error)

    OnGrant<protected><native_callable>(Context: progression_reward_grant_context)<transacts>: void

    OnPreview<protected><native_callable>(Context: progression_reward_grant_context)<transacts>: void

    PreviewGrant<epic_internal><final><native>(
      Recipient: progression_reward_recipient,
      Source: progression_reward_source
    )<transacts>: result(progression_reward_grant, []progression_reward_error)

    PreviewRecipients<epic_internal><final><native>(
      Recipients: []progression_reward_recipient
    )<reads>: result([]progression_reward_recipient, []progression_reward_error)

    RewardGrantedEvent<epic_internal><final><native>: listenable(progression_reward_grant) = external {}
  }

  progression_reward_error<epic_internal><native> := class<abstract><computes><castable> {}

  progression_reward_grant<epic_internal><native> := class<abstract><unique><castable> {
    CanRecordGrants<epic_internal><final><native>()<reads>: result(void, []progression_reward_error)

    GetGrantedAtUnixSeconds<epic_internal><final><native>()<reads>: int

    GetLeaves<epic_internal><final><native>()<reads>: []progression_reward_grant

    GetReward<epic_internal><final>()<reads>: progression_reward = external {}

    GetRoot<epic_internal><final><native>()<reads>: progression_reward_grant

    GetSource<epic_internal><final>()<reads>: progression_reward_source = external {}

    Recipient<epic_internal><native>: progression_reward_recipient

    var<private> Parent<epic_internal><native>: ?nested_progression_reward_grant = external {}

    var<private> RecordId<epic_internal><native>: ?string = external {}

    var<private> bIsPreview<epic_internal><native>: logic = external {}
  }

  progression_reward_grant_context<epic_internal><native> := class<final> {
    AddGrant<epic_internal><final><native>(Grant: progression_reward_grant)<transacts>: void

    GetEntity<epic_internal><final><native>()<reads>: ?entity

    NestReward<epic_internal><final><native>(Nested: progression_reward)<transacts>: void

    Recipients<epic_internal><native>: []progression_reward_recipient

    Source<epic_internal><native>: progression_reward_source

    bIsPreview<epic_internal><native>: logic = external {}
  }

  progression_reward_log<epic_internal><native> := class<final> {
    ReportAlternateWithoutRequirement<epic_internal><final><native>(Reward: progression_reward)<transacts>: void

    ReportGrantRefused<epic_internal><final><native>(Reward: progression_reward)<transacts>: void

    ReportNoReactions<epic_internal><final><native>(Reward: progression_reward)<transacts>: void

    ReportNoRecipientEntity<epic_internal><final><native>(Reward: progression_reward)<transacts>: void

    ReportNothingToPay<epic_internal><final><native>(Reward: progression_reward)<transacts>: void

    ReportOwnerHasNoRewards<epic_internal><final><native>()<transacts>: void

    ReportReactionFailed<epic_internal><final><native>(
      Reward: progression_reward,
      Index: int,
      Count: int
    )<transacts>: void
  }

  progression_reward_recipient<epic_internal><native> := class<abstract><unique><castable> {
    CanReceive<epic_internal><native_callable>(
      Reward: progression_reward
    )<reads>: result(void, []progression_reward_error) = external {}

    GetEntity<epic_internal><native_callable>()<reads>: ?entity = external {}

    GetUnrecordedGrantIds<epic_internal><final><native>()<reads>: []string

    MaxReceivedGrants<epic_internal><native>: int = external {}

    RewardsReceivedEvent<epic_internal><final><native>: listenable([]progression_reward_grant) = external {}

    var<private> ReceivedGrants<epic_internal><native>: []progression_reward_grant = external {}
  }

  progression_reward_requirement<epic_internal> := class<abstract><castable> {
    IsMet<epic_internal>(Owner: ?entity)<decides><reads>: void
  }

  progression_reward_source<epic_internal><native> := class<abstract><unique><castable> {
    GetEntity<epic_internal><native_callable>()<reads>: ?entity = external {}

    GetSourceId<epic_internal><native_callable>()<reads>: string
  }

  progression_reward_weight<epic_internal> := class<final>(has_progression_reward_weight) {}

  # A completable goal with dynamic participation and terminal completion state.
  # Participants join and abandon over time, each with its own `Contribute`,
  # `Observe` and `Receive` info, and the quest completes once.
  #   * A mission system where every player in the game works toward one
  #     shared goal.
  #   * A tutorial quest line that guides a player through the mechanics of your
  #     game, one quest after another.
  #   * An achievement system where each player owns a quest and progresses
  #     toward it alone.
  quest<public><native> := class<abstract>(objective) {
    # Removes `Participant` from this quest; a refusal returns an error, and a
    # `CanAbandon` veto returns that guard's own errors.
    Abandon<public><final><native>(Participant: quest_participant)<transacts>: result(void, []quest_error)

    # Signaled when a participant abandons this quest; sends the
    # removed `quest_membership`.
    AbandonEvent<public><final><native>: listenable(quest_membership) = external {}

    # Succeeds if `Participant` may abandon this quest; `Info` is the
    # participation the dropped membership held, and the default succeeds.
    # Veto by returning errors.
    CanAbandon<public><native><native_callable>(
      Participant: quest_participant,
      Info: quest_participant_info
    )<reads>: result(void, []quest_error)

    CanAdd<epic_internal><native><native_callable>(Manager: quest_manager_component)<decides><reads>: void

    # Succeeds if `Participant` may join this quest under `Info`; the
    # default succeeds.
    # Veto by returning errors.
    CanJoin<public><native><native_callable>(
      Participant: quest_participant,
      Info: quest_participant_info
    )<reads>: result(void, []quest_error)

    CanRemove<epic_internal><native><native_callable>(Manager: quest_manager_component)<decides><reads>: void

    GetCompletionContext<epic_internal><final><native>()<reads>: ?quest_completion_context

    GetState<epic_internal><final><native>()<reads>: quest_state

    # Adds `Participant` with `Info` to this quest and returns the new
    # membership; a refusal returns an error, and a `CanJoin` veto returns that
    # guard's own errors.
    (/Verse.org/Progression/quest:)Join<public><final><native>(
      Participant: quest_participant,
      Info: quest_participant_info
    )<transacts>: result(quest_membership, []quest_error)

    # Signaled when a participant joins this quest; sends the
    # new `quest_membership`.
    JoinEvent<public><final><native>: listenable(quest_membership) = external {}

    MarkViewDirty<epic_internal><final><native>()<transacts>: void

    # Called when a participant abandons this quest.
    OnAbandon<protected><native><native_callable>(
      Participant: quest_participant,
      Info: quest_participant_info
    )<transacts>: void

    OnAdd<epic_internal><native><native_callable>(Manager: quest_manager_component): void

    # Called when this quest completes.
    OnComplete<override><native><native_callable>(Reason: complete_objective_reason)<transacts>: void

    # Called when a participant joins this quest.
    OnJoin<protected><native><native_callable>(
      Participant: quest_participant,
      Info: quest_participant_info
    )<transacts>: void

    OnRemove<epic_internal><native><native_callable>(Manager: quest_manager_component): void

    # Moves this quest and its memberships into `InCollection`; no `JoinEvent`
    # or `AbandonEvent` fires.
    SetCollection<public><final><native>(InCollection: quest_collection)<transacts>: void

    StateChangedEvent<epic_internal><final><native>: listenable(tuple(quest, quest_state, quest_state)) = external {}

    # The collection this quest belongs to; an archetype must name one.
    # Write it with `SetCollection`.
    var<private> Collection<public><native>: quest_collection

    var<private> OwningManager<epic_internal><native>: ?quest_manager_component = external {}
  }

  quest_bundle<epic_internal><native> := class<epic_internal><abstract><unique>(has_icon, has_description) {
    GetCompletedCount<epic_internal><final><native>(Manager: quest_manager_component)<reads>: int

    GetProgress<epic_internal><final><native>(Manager: quest_manager_component)<reads>: message

    IsComplete<epic_internal><final><native>(Manager: quest_manager_component)<decides><reads>: void

    Quests<epic_internal><native>: []concrete_subtype(quest)
  }

  # The source of truth for quest participation. Home quests in one collection
  # per scope: per player, per team or shared by the whole session.
  #   * Per player: each player's own quest log and achievements.
  #   * Per team: a team's missions, joined by a team participant.
  #   * Shared: one collection every participant joins for a server-wide goal.
  quest_collection<public><native> := class<unique> {
    # Signaled when a participant abandons any quest in this collection; sends
    # the removed `quest_membership`.
    AbandonEvent<public><final><native>: listenable(quest_membership) = external {}

    ActivateEvent<epic_internal><final><native>: listenable(quest) = external {}

    # Signaled once when a quest in this collection completes.
    CompleteEvent<public><final><native>: listenable(quest_complete_event_data) = external {}

    DeactivateEvent<epic_internal><final><native>: listenable(quest) = external {}

    # Signaled when a participant joins any quest in this collection; sends the
    # new `quest_membership`.
    JoinEvent<public><final><native>: listenable(quest_membership) = external {}

    # Called when a participant abandons a quest in this collection.
    # Not called when `SetCollection` moves a quest out.
    OnAbandon<protected><native><native_callable>(Membership: quest_membership)<transacts>: void

    # Called once when a quest in this collection completes.
    OnComplete<protected><native><native_callable>(Quest: quest, Reason: complete_objective_reason)<transacts>: void

    # Called when a participant joins a quest in this collection.
    # Not called when `SetCollection` moves a quest in.
    OnJoin<protected><native><native_callable>(Membership: quest_membership)<transacts>: void

    # All memberships indexed by participant.
    var<private> Participants<public><native>: [quest_participant][]quest_membership = external {}

    # All memberships indexed by quest.
    var<private> Quests<public><native>: [quest][]quest_membership = external {}
  }

  # Delivered by `quest_collection.CompleteEvent`.
  quest_complete_event_data<public><native> := struct<epic_internal> {
    # The quest that completed.
    Quest<public><native>: quest

    # Why it completed.
    Reason<public><native>: complete_objective_reason
  }

  quest_completion_context<epic_internal><native> := class {}

  # Returned when a quest membership call cannot be honored.
  quest_error<public><native> := class<abstract><computes><castable> {}

  quest_granter_component<epic_internal><native> := class<epic_internal><final_super>(component) {
    CanGrant<epic_internal><native><native_callable>(Manager: quest_manager_component)<decides><reads>: void

    GrantEvent<epic_internal><final><native>: listenable(quest) = external {}

    GrantQuests<epic_internal><final><native>(Manager: quest_manager_component)<transacts>: []quest

    OnGrant<epic_internal><native><native_callable>(Manager: quest_manager_component, Quest: quest): void

    QuestsToGrant<epic_internal><native>: []concrete_subtype(quest)
  }

  quest_manager_component<epic_internal><native> := class<epic_internal><final_super>(component) {
    AbandonQuest<epic_internal><final><native><native_callable>(
      Quest: quest,
      Participant: quest_participant
    )<transacts>: result(void, []quest_error)

    AddQuest<epic_internal><native><native_callable>(Quest: quest): void

    CanAdd<epic_internal><native><native_callable>(Quest: quest)<decides><reads>: void

    CanRemove<epic_internal><native><native_callable>(Quest: quest)<decides><reads>: void

    Collection<epic_internal><native>: quest_collection

    GrantEvent<epic_internal><final><native>: listenable(quest) = external {}

    GrantQuest<epic_internal><final><native><native_callable>(
      quest_type: concrete_subtype(quest)
    )<transacts>: result(quest_type, []add_quest_error)

    JoinQuest<epic_internal><final><native><native_callable>(
      Quest: quest,
      Participant: quest_participant,
      Info: quest_participant_info
    )<transacts>: result(quest_membership, []quest_error)

    OnAdd<epic_internal><native><native_callable>(Quest: quest): void

    OnRemove<epic_internal><native><native_callable>(Quest: quest): void

    RemoveQuest<epic_internal><native><native_callable>(Quest: quest): void

    RestoreMembership<epic_internal><final><native><native_callable>(
      Quest: quest,
      Participant: quest_participant,
      Info: quest_participant_info
    )<transacts>: result(quest_membership, []quest_error)

    RevokeEvent<epic_internal><final><native>: listenable(quest) = external {}

    RevokeQuest<epic_internal><final><native><native_callable>(
      Quest: quest
    )<transacts>: result(void, []remove_quest_error)

    SetRegrantHandler<epic_internal><native><native_callable>(Handler: quest_regrant_handler)<transacts>: void

    var<private> Quests<epic_internal><native>: []quest = external {}

    var<private> RegrantHandler<epic_internal><native>: ?quest_regrant_handler = external {}
  }

  # Record binding a quest to a participant with participation info.
  quest_membership<public><native> := class<epic_internal><final> {
    # This membership's live participation info.
    Info<public><native>: quest_participant_info

    # The participant in this membership.
    Participant<public><native>: quest_participant

    # The quest this membership belongs to.
    Quest<public><native>: quest
  }

  # Delivered by `quest_participant.CompleteEvent`.
  quest_membership_complete_event_data<public><native> := struct<epic_internal> {
    # This participant's membership in the quest that completed.
    Membership<public><native>: quest_membership

    # Why the quest completed.
    Reason<public><native>: complete_objective_reason
  }

  # An identity that joins quests and holds memberships.
  # `agent_quest_participant` is a single agent; subclass `quest_participant`
  # for any other identity, such as a team, and enroll its agents from `OnJoin`
  # and `OnAbandon`.
  #   * A player: one participant per player, each owning its own quests.
  #   * A team: one participant for the team, so its members share a
  #     single membership.
  #   * The match: one participant every player in the game contributes to.
  quest_participant<public><native> := class<abstract><unique><castable> {
    # Signaled when this participant abandons a quest; sends the
    # removed `quest_membership`.
    AbandonEvent<public><final><native>: listenable(quest_membership) = external {}

    CanAbandon<epic_internal><native><native_callable>(Quest: quest)<reads>: result(void, []quest_error)

    CanJoin<epic_internal><native><native_callable>(Quest: quest)<reads>: result(void, []quest_error)

    # Signaled when a quest this participant is in completes.
    CompleteEvent<public><final><native>: listenable(quest_membership_complete_event_data) = external {}

    GetParticipatingQuests<epic_internal><final><native>()<reads>: []quest

    # Signaled when this participant joins a quest; sends the
    # new `quest_membership`.
    JoinEvent<public><final><native>: listenable(quest_membership) = external {}

    # Called as this participant abandons `Quest`, before the membership is
    # removed; `Info` is the participation the dropped membership held.
    OnAbandon<protected><native><native_callable>(Quest: quest, Info: quest_participant_info)<transacts>: void

    OnActivate<epic_internal><native><native_callable>(Quest: quest): void

    # Called after a quest this participant is in has completed.
    OnComplete<protected><native><native_callable>(
      Quest: quest,
      Info: quest_participant_info,
      Reason: complete_objective_reason
    )<transacts>: void

    OnDeactivate<epic_internal><native><native_callable>(Quest: quest): void

    # Called after this participant has joined `Quest`.
    OnJoin<protected><native><native_callable>(Quest: quest, Info: quest_participant_info)<transacts>: void

    var<private> Memberships<epic_internal><native>: []quest_membership = external {}
  }

  quest_participant_component<epic_internal><native> := class<epic_internal><final_super>(component) {
    Participant<epic_internal><native>: agent_quest_participant
  }

  # Describes how a participant relates to a quest.
  quest_participant_info<public><native> := class<castable>(member_info_interface) {
    # Sets `Contribute`, enrolling or withdrawing this participant's
    # contribution on the quest that holds this info.
    SetContribute<public><final><native>(InContribute: logic)<transacts>: void

    # Sets `Observe`, enrolling or withdrawing this participant as an observer
    # of the quest that holds this info.
    SetObserve<public><final><native>(InObserve: logic)<transacts>: void

    # Sets `Receive`, enrolling or withdrawing this participant as a reward
    # recipient of the quest that holds this info.
    SetReceive<public><final>(InReceive: logic)<transacts>: void = external {}

    # Whether this participant may make progress on the quest; `true`
    # by default.
    # Write it with `SetContribute`.
    var<private> Contribute<public><native>: logic = external {}

    # Whether this participant may observe quest state; `true` by default.
    # Write it with `SetObserve`.
    var<private> Observe<public><native>: logic = external {}

    # Whether this participant may receive rewards; `true` by default.
    # Write it with `SetReceive`.
    var<private> Receive<public><native>: logic = external {}
  }

  quest_regrant_handler<epic_internal><native> := class<epic_internal> {
    Regrant<epic_internal><native><native_callable>(
      Manager: quest_manager_component,
      QuestType: concrete_subtype(quest),
      PreviousMemberships: []quest_membership
    ): void
  }

  quest_state<epic_internal><native> := enum<open><persistable> {
    Active

    Completed

    Inactive
  }

  receive_progression_reward_error<epic_internal><native> := class<epic_internal>(progression_reward_error) {}

  record_progression_reward_error<epic_internal><native> := class<epic_internal>(progression_reward_error) {}

  remove_quest_error<epic_internal><native> := class<epic_internal> {}

  remove_quest_vetoed_error<epic_internal><native> := class<epic_internal>(remove_quest_error) {}

  repeating_levels_extension<epic_internal><native> := class(progression_level_extension, has_repeating_levels) {
    CumulativeXPForLevel<override><native>(Level: int)<reads>: int

    CurveLastReachableLevel<override><native>()<reads>: int

    CurveMaxLevel<override><native>()<reads>: ?int

    GetRepeatDepth<override><native>()<reads>: int

    IsRepeating<epic_internal><native>()<reads>: logic

    MaxLevel<override><native>: ?int = external {}

    OverridesCurve<override><native>()<reads>: logic

    RepeatedStepInflation<override><native>: float = external {}
  }

  restore_membership_error<epic_internal><native> := class<epic_internal>(quest_error) {}

  # The objective's work was accomplished.
  succeed_objective_reason<public><native> := class(complete_objective_reason) {}

  unknown_progression_reward_grant<epic_internal><native> := class<final>(progression_reward_grant) {}

  unlock<epic_internal><native> := class<abstract><unique><castable> {
    GetClassPath<epic_internal><final><native>()<reads>: string

    IsUnlocked<epic_internal><final><native>()<decides><reads>: void

    Lock<epic_internal><final><native>(): void

    LockFrom<epic_internal><final><native>(Source: ?entity): void

    RestoreState<epic_internal><final><native>(UnixSeconds: int): void

    Unlock<epic_internal><final><native>(): void

    UnlockChangedEvent<epic_internal><final><native>: listenable(unlock_changed_event) = external {}

    UnlockFrom<epic_internal><final><native>(Source: ?entity): void

    var<private> UnlockedTime<epic_internal><native>: ?int = external {}
  }

  unlock_changed_event<epic_internal><native> := class(scene_event) {
    NewUnlockedTime<epic_internal><native>: int = external {}

    OldUnlockedTime<epic_internal><native>: int = external {}

    Source<epic_internal><native>: ?entity = external {}

    Unlock<epic_internal><native>: ?unlock = external {}
  }

  unlock_collection<epic_internal><native> := class<unique>(has_unlocks) {
    AddUnlock<epic_internal><native>(Unlock: unlock): logic

    FindUnlock<override><native>(UnlockClass: subtype(unlock))<decides><reads>: unlock

    RemoveUnlock<epic_internal><native>(Unlock: unlock): logic

    UnlockAddedEvent<epic_internal><final><native>: listenable(unlock) = external {}

    UnlockChangedEvent<epic_internal><final><native>: listenable(unlock_changed_event) = external {}

    UnlockRemovedEvent<epic_internal><final><native>: listenable(unlock) = external {}
  }

  weighted_progression_reward<epic_internal><native> := class(progression_reward) {
    Entries<epic_internal><native>: []weighted_progression_reward_entry = external {}

    MaxPicks<epic_internal><native>: int = external {}

    MinPicks<epic_internal><native>: int = external {}

    OnGrant<override>(Context: progression_reward_grant_context)<transacts>: void = external {}

    OnPreview<override>(Context: progression_reward_grant_context)<transacts>: void = external {}

    PickIndices<protected><final><native>(Weights: []float)<transacts>: []int

    PickMode<epic_internal><native>: weighted_progression_reward_pick_mode = external {}

    bAllowDuplicatePicks<epic_internal><native>: logic = external {}
  }

  weighted_progression_reward_entry<epic_internal><native> := class<final>(has_progression_reward_weight) {
    AlternateWeights<epic_internal>: []has_progression_reward_weight = external {}

    Reward<epic_internal><native>: progression_reward
  }

  weighted_progression_reward_pick_mode<epic_internal><native> := enum {
    All

    ByWeight

    Uniform
  }

  weighted_progression_reward_preview_grant<epic_internal><native> := class<final>(progression_reward_grant) {
    EffectiveWeights<epic_internal><native>: []float

    Entries<epic_internal><native>: []weighted_progression_reward_entry

    MaxPicks<epic_internal><native>: int

    MinPicks<epic_internal><native>: int

    PickMode<epic_internal><native>: weighted_progression_reward_pick_mode

    Previews<epic_internal><native>: []?progression_reward_grant
  }

  xp_changed_event<epic_internal><native> := class(scene_event) {
    LifetimeXPDelta<epic_internal><native>: int = external {}

    NewCurrentXP<epic_internal><native>: int = external {}

    ProgressionLevel<epic_internal><native>: ?progression_level = external {}

    Source<epic_internal><native>: ?entity = external {}

    XPDelta<epic_internal><native>: int = external {}
  }
}

# Module import path: /Verse.org/Random
Random<public> := module {
  # Returns a uniformly distributed, cryptographically-secure random `float`
  # between `Low` and `High`, inclusive. (`Low` and `High` can be out of order.)
  GetRandomFloat<public><native>(Low: float, High: float)<transacts>: float

  # Returns a uniformly distributed, cryptographically-secure random `int`
  # between `Low` and `High`, inclusive. (`Low` and `High` can be out of order.)
  GetRandomInt<public><native>(Low: int, High: int)<transacts>: int

  # Makes an `array` with the same elements as `Input` shuffled in a
  # random order.
  Shuffle<public>(Input: []t where t: type)<transacts>: []t = external {}
}

# Verse path: /Verse.org
# Module import path: /Verse.org/Restricted
Restricted<public> := module {
  using { /Verse.org/Native }
  sticky_event<public><native>(t: type) := class(event(t)) {
    Await<native><override>()<suspends>: t

    ClearSignal<public><native>()<writes>: void

    IsSignaled<public><native>()<decides><reads>: void

    (/Verse.org/Restricted/sticky_event:)Restricted_sticky_event_Variance<private>(: t): tuple(t) = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    (/Verse.org/Restricted/sticky_event:)Restricted_sticky_event_Variance_Inherited<private>(
      : t,
      : t,
      : t,
      : t
    ): tuple(t, t, t, t, t, t, t) = external {}

    Signal<native><override>(__dupe___unnamed_parameter_2: t): void
  }

  sticky_event<public>() := sticky_event(void)
}

SceneGraph<public> := module {
  # Suspends until the character's pawn is within PositionTolerance of
  # ExpectedPosition and RotationTolerance of ExpectedRotation, and its physics
  # has settled (stopped moving, grounded), or the timeout elapses.Returns true
  # on success, false on timeout. Player characters only.
  (Agent: agent).WaitForTeleportTo<epic_internal><native>(
    ExpectedPosition: (/Verse.org/SpatialMath:)vector3,
    ExpectedRotation: (/Verse.org/SpatialMath:)rotation,
    PositionTolerance: float,
    RotationToleranceDegrees: float,
    IgnoreUp: logic,
    VelocityTolerance: float,
    Timeout: float
  )<suspends>: logic

  @experimental
  # Set a float MetaSound parameter by name. Client-predicted; the server
  # authoritatively writes and replicates the value.
  (Component: sound_component).SetPredicts<epic_internal><native>(
    PropertyName: string,
    NewValue: float
  )<transacts><predicts>: void

  @experimental
  # Set an int MetaSound parameter by name. Client-predicted; the server
  # authoritatively writes and replicates the value.
  (Component: sound_component).SetPredicts<epic_internal><native>(
    PropertyName: string,
    NewValue: int
  )<transacts><predicts>: void

  @experimental
  # Set a logic MetaSound parameter by name. Client-predicted; the server
  # authoritatively writes and replicates the value.
  (Component: sound_component).SetPredicts<epic_internal><native>(
    PropertyName: string,
    NewValue: logic
  )<transacts><predicts>: void

  # Find all objects in the scene that currently overlap this entity.
  (Entity: entity).FindOverlapHits<public>()<transacts>: generator(overlap_hit) = external {}

  # Find all objects in the scene that would overlap this entity if it were
  # placed at GlobalTransform.
  (Entity: entity).FindOverlapHits<public>(
    GlobalTransform: (/Verse.org/SpatialMath:)transform
  )<transacts>: generator(overlap_hit) = external {}

  # Find all objects in the scene that would overlap Volume if they were placed
  # at GlobalTransform. NOTE: This entity defines the context(scene) for the
  # query but does not otherwise take part in the sweep.
  (Entity: entity).FindOverlapHits<public>(
    GlobalTransform: (/Verse.org/SpatialMath:)transform,
    Volume: collision_volume
  )<transacts>: generator(overlap_hit) = external {}

  (Entity: entity).FindOverlapHitsPredicts<epic_internal>(
    GlobalTransform: (/Verse.org/SpatialMath:)transform,
    Volume: collision_volume
  )<transacts><predicts>: generator(overlap_hit) = external {}

  # Find objects in the scene that would intersect this entity if it were swept
  # from its location along the Displacement vector. Returns the first object
  # interacting as collision_interaction.Block, and all objects interacting as
  # collision_interaction.Overlap encountered before the first block. Hits are
  # sorted by hit distance, so the blocking hit will be last.
  (Entity: entity).FindSweepHits<public>(
    Displacement: (/Verse.org/SpatialMath:)vector3
  )<transacts>: generator(sweep_hit) = external {}

  # Find objects in the scene that would intersect this entity if it were swept
  # from GlobalTransform along the Displacement vector. Returns the first object
  # interacting as collision_interaction.Block, and all objects interacting as
  # collision_interaction.Overlap encountered before the first block. Hits are
  # sorted by hit distance, so the blocking hit will be last.
  (Entity: entity).FindSweepHits<public>(
    Displacement: (/Verse.org/SpatialMath:)vector3,
    StartGlobalTransform: (/Verse.org/SpatialMath:)transform
  )<transacts>: generator(sweep_hit) = external {}

  # Find all objects in the scene that would intersect Volume if they were swept
  # from GlobalTransform along the Displacement vector Hits are sorted by hit
  # distance. NOTE: This entity defines the context(scene) for the query but
  # does not otherwise take part in the sweep.
  (Entity: entity).FindSweepHits<public>(
    Displacement: (/Verse.org/SpatialMath:)vector3,
    StartGlobalTransform: (/Verse.org/SpatialMath:)transform,
    Volume: collision_volume
  )<transacts>: generator(sweep_hit) = external {}

  (Entity: entity).FindSweepHitsPredicts<epic_internal>(
    Displacement: (/Verse.org/SpatialMath:)vector3,
    StartGlobalTransform: (/Verse.org/SpatialMath:)transform,
    Volume: collision_volume
  )<transacts><predicts>: generator(sweep_hit) = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  # Get the players that this entity is currently be presented to. False
  # = presentable to everyone, array = presentable to no one.
  (Entity: entity).GetPresentableToPlayers<public><native>()<transacts>: ?[]player

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  # Play a skeletal_animation on an entity
  (Entity: entity).PlaySkeletalAnimation<public>(
    Animation: skeletal_animation,
    ?EaseInWindow: easing_window = external {},
    ?EaseOutWindow: easing_window = external {}
  )<transacts><decides>: play_skeletal_animation_result = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  # Assign the players that this entity will be presented to. False
  # = presentable to everyone, array = presentable to no one.
  (Entity: entity).SetPresentableToPlayers<public><native>(Players: ?[]player): void

  # Adds the possessor_component that BeginPossess needs to the agent; does
  # nothing if it already has one. Native because an agent refuses components
  # added from Verse, which is how the possess-event accessors create it.
  (InAgent: agent).AddPossessorComponent<epic_internal><native>(): void

  # Possess an entity. Fails if
  # PossessableComponent.CanBePossessedBy[Self] fails.
  (InAgent: agent).BeginPossess<epic_internal>(
    PossessableComponent: possessable_component
  )<transacts><decides>: void = external {}

  # Unpossess an entity.
  (InAgent: agent).EndPossess<epic_internal>(PossessableComponent: possessable_component)<transacts>: void = external {}

  # Event that will fire when a new entity is possessed.
  (InAgent: agent).GetBeginPossessEvent<epic_internal>(): listenable(possessable_component) = external {}

  # Event that will fire when an entity is unpossessed.
  #  Entities are automatically unpossessed when removed from the scene
  (InAgent: agent).GetEndPossessEvent<epic_internal>(): listenable(possessable_component) = external {}

  # All entities possessed by this agent.
  (InAgent: agent).GetPossessedEntities<public>()<reads>: []possessable_component = external {}

  # Checks if an entity is possessed.
  (InAgent: agent).IsEntityPossessed<public>(
    PossessableComponent: possessable_component
  )<decides><reads>: void = external {}

  # Finds all components attached to ancestor entities to `InEntity` of
  # type `component_type`.
  # The order of the returned components is unspecified and subject to change.
  (InEntity: entity).FindAncestorComponents<public><native>(
    component_type: castable_subtype(component)
  )<transacts><predicts>: generator(component_type)

  # Finds all ancestor entities to `InEntity` of type `entity_type`.
  # The order of the returned entities is unspecified and subject to change.
  (InEntity: entity).FindAncestorEntities<public><native>(
    entity_type: castable_subtype(entity)
  )<transacts>: generator(entity_type)

  # Finds all ancestor entities to `InEntity` containing a component of
  # type `component_type`.
  # The order of the returned entities is unspecified and subject to change.
  (InEntity: entity).FindAncestorEntitiesWithComponent<public><native>(
    component_type: castable_subtype(component)
  )<transacts>: generator(entity)

  (InEntity: entity).FindAncestorEntitiesWithComponentPredicts<epic_internal><native>(
    component_type: castable_subtype(component)
  )<transacts><predicts>: generator(entity)

  # Finds all ancestor entities to `InEntity` that has any tags of
  # type `tag_type`.
  # The order of the returned entities is unspecified and subject to change.
  (InEntity: entity).FindAncestorEntitiesWithTag<public><native>(
    tag_type: castable_subtype(tag)
  )<transacts>: generator(entity)

  # Finds all components attached to descendant entities to and including
  # `InEntity` of type `component_type`.
  # The order of the returned components is unspecified and subject to change.
  (InEntity: entity).FindDescendantComponents<public><native>(
    component_type: castable_subtype(component)
  )<transacts><predicts>: generator(component_type)

  # Finds all descendant entities including `InEntity` of type `entity_type`.
  # The order of the returned entities is unspecified and subject to change.
  (InEntity: entity).FindDescendantEntities<public><native>(
    entity_type: castable_subtype(entity)
  )<transacts>: generator(entity_type)

  # Finds all descendant entities including `InEntity` containing a component of
  # type `component_type`.
  # The order of the returned entities is unspecified and subject to change.
  (InEntity: entity).FindDescendantEntitiesWithComponent<public><native>(
    component_type: castable_subtype(component)
  )<transacts>: generator(entity)

  # Finds all descendant entities including `InEntity` that has any tags of
  # type `tag_type`.
  # When querying from the simulation entity, the simulation entity itself is
  # not included in the results.
  # The order of the returned entities is unspecified and subject to change.
  (InEntity: entity).FindDescendantEntitiesWithTag<public><native>(
    tag_type: castable_subtype(tag)
  )<transacts>: generator(entity)

  # Returns the bounds of this entity by accumulating bounded components,
  # including owned entities, in world space.
  (InEntity: entity).GetGlobalBounds<epic_internal><native>()<transacts>: bounded_box

  # Returns the global transform of this entity, in the case the entity does not
  # have a transform_component it will return the transform of the first parent
  # that has a transform. From <predicts> code on a client, a transform that
  # follows an origin other than an entity, itself or through an ancestor,
  # refuses the read: a resimulation never rewinds what such an origin follows.
  (InEntity: entity).GetGlobalTransform<public><native>()<transacts><predicts>: (/Verse.org/SpatialMath:)transform

  @deprecated { Message := "Use GetGlobalTransform, which carries \<predicts\>." }
  (
    InEntity: entity
  ).GetGlobalTransformPredicts<epic_internal>()<transacts><predicts>: (/Verse.org/SpatialMath:)transform = external {}

  # Returns the bounds of this entity by accumulating bounded components,
  # including owned entities, in local space.
  (InEntity: entity).GetLocalBounds<epic_internal><native>()<transacts>: bounded_box

  # Returns the local transform of this entity, in the case the entity does not
  # have a transform_component it will return identity
  (InEntity: entity).GetLocalTransform<public><native>()<transacts>: (/Verse.org/SpatialMath:)transform

  # Returns the origin of the entity in any, in the case the entity does not
  # have a transform_component the method will fail
  (InEntity: entity).GetOrigin<public><native>()<transacts><decides>: origin

  # Returns the bounds of this entity by accumulating bounded components, not
  # including owned entities, in world space.
  (InEntity: entity).GetSelfGlobalBounds<epic_internal><native>()<transacts>: bounded_box

  # Returns the bounds of this entity by accumulating bounded components, not
  # including owned entities, in local space.
  (InEntity: entity).GetSelfLocalBounds<epic_internal><native>()<transacts>: bounded_box

  # Returns the simulation entity parent for this entity.
  #   * The simulation entity is the rootmost entity in an experience.
  #   * Fails if this entity is not currently in the scene.
  (InEntity: entity).GetSimulationEntity<public><native>()<transacts><decides>: entity

  @available { MinUploadedAtFNVersion := 4400 }
  # Succeeds if the entity is currently in the scene.
  #   * Succeeds once the entity is added under the simulation entity or under
  #     another entity already in the scene.
  #   * Fails once the entity, or an entity above it, is removed from the scene
  #     with `RemoveFromParent`.
  #   * Callable from <predicts> code: code that keeps a reference to an entity
  #     can check it before it reads the entity.
  (InEntity: entity).IsInScene<public><native>()<decides><reads><predicts>: void

  (InEntity: entity).Preload<epic_internal><native>()<suspends>: logic

  # Resets the origin of this entity, which will now default to its parent
  (InEntity: entity).ResetOrigin<public><native>()<transacts>: void

  # Sets the global transform of this entity, in the case the entity does not
  # have a transform_component it will create one and set its global transform,
  # except from <predicts> code on a client, which can't add one: give the
  # entity its transform_component outside <predicts>. From <predicts> code on a
  # client it moves the local copy, which the replicated transform later
  # confirms or corrects, unless something outside Scene Graph drives that
  # transform, such as a character's movement, or it follows an origin, itself
  # or through an ancestor, where the write is refused.
  (InEntity: entity).SetGlobalTransform<public><native>(
    NewGlobalTransform: (/Verse.org/SpatialMath:)transform
  )<transacts><predicts>: void

  @deprecated { Message := "Use SetGlobalTransform, which carries \<predicts\>." }
  (InEntity: entity).SetGlobalTransformPredicts<epic_internal>(
    NewGlobalTransform: (/Verse.org/SpatialMath:)transform
  )<transacts><predicts>: void = external {}

  # Sets the local transform of this entity, in the case the entity does not
  # have a transform_component it will create one and set its local transform
  (InEntity: entity).SetLocalTransform<public><native>(
    NewLocalTransform: (/Verse.org/SpatialMath:)transform
  )<transacts>: void

  # Sets the origin of this entity, in the case the entity does not have a
  # transform_component it will create one and set its origin. This method fails
  # if it recognized dependency recursion.
  (InEntity: entity).SetOrigin<public><native>(NewOrigin: origin)<transacts>: void

  # Suspends until the transform update completes or the timeout elapses.
  # Returns true on success, false if the move did not complete in time.
  (InEntity: entity).WaitForGlobalTransform<epic_internal><native>(
    Agent: agent,
    NewGlobalTransform: (/Verse.org/SpatialMath:)transform,
    ?Timeout: float
  )<suspends>: logic

  # Suspends until the transform update completes or the timeout elapses.
  # Returns true on success, false if the move did not complete in time.
  (InEntity: entity).WaitForLocalTransform<epic_internal><native>(
    Agent: agent,
    NewLocalTransform: (/Verse.org/SpatialMath:)transform,
    ?Timeout: float
  )<suspends>: logic

  @available { MinUploadedAtFNVersion := 4110 }
  # Constructor that clones an existing camera_body. Useful for writing camera
  # modifiers as it makes it easier to create a camera_body that is a copy of
  # another with some values modified.
  CloneCameraBody<public><constructor>(CameraBody: camera_body)<computes>: camera_body = external {}

  @available { MinUploadedAtFNVersion := 4110 }
  # Constructor that clones an existing camera_lens. Useful for writing camera
  # modifiers as it makes it easier to create a camera_lens that is a copy of
  # another with some values modified.
  CloneCameraLens<public><constructor>(CameraLens: camera_lens)<computes>: camera_lens = external {}

  @available { MinUploadedAtFNVersion := 4110 }
  # Constructor that clones an existing camera_state. Useful for writing camera
  # modifiers as it makes it easier to create a camera_state that is a copy of
  # another with some values modified.
  CloneCameraState<public><constructor>(CameraState: camera_state)<computes>: camera_state = external {}

  # Module import path: /Verse.org/SceneGraph/CollisionChannels
  # The set of built-in collision_channels. This is a closed set for now.
  CollisionChannels<public> := module {
    avatar<public><native> := class(collision_channel) {}

    camera<public><native> := class(collision_channel) {}

    dynamic<public><native> := class(collision_channel) {}

    physics<public><native> := class(collision_channel) {}

    stationary<public><native> := class(collision_channel) {}

    visibility<public><native> := class(collision_channel) {}
  }

  # Module import path: /Verse.org/SceneGraph/CollisionProfiles
  # A set of useful collision profiles. New profiles can be created in
  # Verse code
  CollisionProfiles<public> := module {
    # Dynamic collision channel, Block all channels
    DynamicBlockAll<public>: collision_profile = external {}

    # Dynamic collision channel, Ignore all channels
    DynamicIgnoreAll<public>: collision_profile = external {}

    # Dynamic collision channel, Overlap all channels
    DynamicOverlapAll<public>: collision_profile = external {}

    # Stationary collision channel, Block all channels
    StationaryBlockAll<public>: collision_profile = external {}

    # Stationary collision channel, Block all channels except visibility (used
    # for e.g., invisible wall, glass)
    StationaryBlockVisible<public>: collision_profile = external {}

    # Stationary collision channel, Ignore all channels
    StationaryIgnoreAll<public>: collision_profile = external {}

    # Stationary collision channel, Overlap all channels
    StationaryOverlapAll<public>: collision_profile = external {}

    # Visibility collision channel, Overlap all channel (used for e.g.,
    # visibility testing)
    VisibilityOverlapAll<public>: collision_profile = external {}
  }

  DefaultChannelToInteraction<epic_internal>(
    __dupe___unnamed_parameter_0: collision_channel
  )<computes>: collision_interaction = external {}

  EmptyOverlapHitsGenerator<epic_internal><native>()<transacts><predicts>: generator(overlap_hit)

  EmptySweepHitsGenerator<epic_internal><native>()<transacts><predicts>: generator(sweep_hit)

  # Verse path: /Verse.org/SceneGraph
  # Module import path: /Verse.org/SceneGraph/FNECon
  FNECon<public> := module {
    @experimental
    # Used to handle general conversation.
    conversation_component<epic_internal><native> := class<epic_internal><final_super>(component, enableable) {
      # Event that sends the participating agent when a conversation has ended.
      ConversationEndedEvent<public><native>: listenable(agent) = external {}

      # Event that sends the participating agent when a conversation
      # has started.
      ConversationStartedEvent<public><native>: listenable(agent) = external {}

      # Disables this component.
      Disable<native><override>(): void

      # Enables this component.
      Enable<native><override>(): void

      # Ends all conversations associated with this component.
      EndAllConversations<public><native>(): void

      # Ends a conversation with the input agent.
      EndConversation<public><native>(Agent: agent): void

      # Gets the speaker's name.
      GetSpeakerName<public><native>(): message

      # Succeeds if the component is enabled. Fails if it’s disabled.
      IsEnabled<native><override>()<transacts><decides>: void

      OnBeginSimulationInternal<native><override>(): void

      OnEndSimulationInternal<native><override>(): void

      OnInitializedInternal<native><override>(): void

      OnRemovingFromSceneInternal<native><override>(): void

      OnUninitializingInternal<native><override>(): void

      # Sets the name of the speaker that is displayed during conversations.
      SetSpeakerName<public><native>(InSpeakerName: message): void

      # Starts a conversation with the input agent.
      StartConversation<public><native>(Agent: agent): void

      @editable
      # The conversation database used when a conversation is started.
      var ConversationDatabase<public><native>: conversation_database = external {}

      @editable
      # Determines the range at which a player will be able to see the speech
      # bubble (in meters). If set to less than 2m, the player will not see an
      # indicator speech bubble.
      var IndicatorBubbleRange<public><native>: float = external {}

      @editable
      # The max number of participants allowed to interact with this
      # component simultaneously.
      var MaximumParticipatingAgents<public><native>: int = external {}
    }

    using { /Verse.org/Assets }
    using { /Verse.org/Simulation }
    @predicts_compatible
    # Data type used for conversations.
    conversation_database<epic_internal><native> := class<epic_internal><computes><concrete>(asset) {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  @experimental
  # Resolves `SocketName` against `Mesh` and returns a `presentation_origin`
  # that follows that bone/socket.
  FindPresentationOrigin<epic_internal><native>(
    Mesh: mesh_component,
    SocketName: string
  )<decides><reads>: presentation_origin

  @available { MinUploadedAtFNVersion := 4300 }
  GetComponent_Internal<epic_internal><native>(Component: t where t: subtype(component))<decides><reads>: t

  @available { MinUploadedAtFNVersion := 4300 }
  GetEntity_Internal<epic_internal><native>(Entity: entity)<decides><reads>: entity

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  GetMeshPart_Internal<epic_internal><native>(MeshPart: mesh_part)<decides><reads>: mesh_part

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  GetOrMakeDummyMeshPartHandle<epic_internal>(Cache: mesh_part_cache): mesh_part_handle = external {}

  GetPhysicsSceneForEntity<epic_internal><native>(Entity: entity)<transacts><decides><predicts>: physics_scene_component

  @available { MinUploadedAtFNVersion := 4000 }
  # Helper function to aide in initializing the Entity pointer for components
  # during component field construction inside a verse class
  GetSelfEntityForComponentInitialization<epic_internal><native>()<converges>: entity

  @available { MinUploadedAtFNVersion := 4100 }
  # Module import path: /Verse.org/SceneGraph/HasCollisionInvalids
  HasCollisionInvalids<epic_internal> := module {
    InvalidCollisionMaterial<epic_internal>: collision_material = external {}
  }

  # Module import path: /Verse.org/SceneGraph/KeyframedMovement
  # Animate Scene Graph entities with keyframes.
  KeyframedMovement<public> := module {
    @ignore_constructor_access_specifier
    # Cubic bezier easing function. See CubicBezierEasingFunctions for some
    # basic easing values.
    cubic_bezier_easing_function<public><native> := class<epic_internal><concrete><computes>(easing_function) {
      Evaluate<native><override>(Input: float): float

      X0<public><native>: float = external {}

      X1<public><native>: float = external {}

      Y0<public><native>: float = external {}

      Y1<public><native>: float = external {}
    }

    @replicatable
    # Cubic Bezier function sent to clients to reconstruct the animation curves.
    cubic_bezier_easing_function_native<epic_internal><native> := struct<concrete> {
      X0<public><native>: float = external {}

      X1<public><native>: float = external {}

      Y0<public><native>: float = external {}

      Y1<public><native>: float = external {}
    }

    # `Ease` animations start slowly, speed up, then end slowly. The speed of
    # the animation is slightly slower at the end than the start.
    ease_cubic_bezier_easing_function<public><native> := class<final><concrete><computes>(
      cubic_bezier_easing_function
    ) {
      X0<override>: float = external {}

      X1<override>: float = external {}

      Y0<override>: float = external {}

      Y1<override>: float = external {}
    }

    # `EaseIn` animations start slow, then speed up towards the end.
    ease_in_cubic_bezier_easing_function<public><native> := class<final><concrete><computes>(
      cubic_bezier_easing_function
    ) {
      X0<override>: float = external {}

      X1<override>: float = external {}

      Y0<override>: float = external {}

      Y1<override>: float = external {}
    }

    # `EaseInOut` animations are similar to `Ease` but the start and end
    # animation speed is symmetric.
    ease_in_out_cubic_bezier_easing_function<public><native> := class<final><concrete><computes>(
      cubic_bezier_easing_function
    ) {
      X0<override>: float = external {}

      X1<override>: float = external {}

      Y0<override>: float = external {}

      Y1<override>: float = external {}
    }

    # `EaseOut` animations start fast, then slow down towards the end.
    ease_out_cubic_bezier_easing_function<public><native> := class<final><concrete><computes>(
      cubic_bezier_easing_function
    ) {
      X0<override>: float = external {}

      X1<override>: float = external {}

      Y0<override>: float = external {}

      Y1<override>: float = external {}
    }

    using { /Verse.org/Native }
    using { /Verse.org/Simulation }
    using { /Verse.org/SpatialMath }
    using { /Verse.org/Temporary/EpicGamesRestricted/Network }
    # Base class for an animation easing function.
    easing_function<public><native> := class<epic_internal><abstract><computes> {
      Evaluate<public><native>(Input: float): float
    }

    @replicatable
    # Contains all the information needed for the client to reconstruct the
    # entire animation command.
    keyframed_movement_command_data<epic_internal><native> := struct<concrete> {
      BlendOutDuration<native>: float = external {}

      Command<native>: keyframed_movement_net_command = external {}

      CommandServerTime<native>: float = external {}

      HaltTransform<native>: (/Verse.org/SpatialMath:)transform = external {}

      Keyframes<native>: []keyframed_movement_delta_native = external {}

      PlaybackMode<native>: keyframed_movement_playback_mode_native = external {}

      ServerStartTimeForBlendOut<native>: ?float = external {}

      StartTimeForPlay<native>: float = external {}
    }

    # Provides teleportation and simple keyframe-based animation for an entity.
    # Animations play back in the Pre-Physics tick phase. When animating an
    # entity with a parent_constraint, animation will be relative to the
    # parent entity.
    keyframed_movement_component<public><native> := class<final><final_super>(component) {
      # Get the event that fires when the animations ends, failing if the
      # animation is of infinite duration
      FinishedEvent<public><native>: listenable(tuple()) = external {}

      # Is there a valid set of playable keyframes?
      HasValidAnimation<public><native>()<decides><reads>: void

      # Is the animation paused?
      IsPaused<public><native>()<decides><reads>: void

      # Is the animation currently playing?
      IsPlaying<public><native>()<decides><reads>: void

      # Signaled when any keyframe is reached. (Keyframe:int, IsReversed:logic).
      KeyframeReachedEvent<public><native>: listenable(tuple(int, logic)) = external {}

      OnEndSimulationInternal<native><override>(): void

      OnInitializedInternal<native><override>(): void

      OnRep__PendingCommand<epic_internal><native>(): void

      # Pause movement. Subsequently calling Play() will resume from the point
      # in the animation when it was paused.
      Pause<public><native>(): void

      # Get the event that fires when the animation is Paused.
      PausedEvent<public><native>: listenable(tuple()) = external {}

      # Begin or resume playback.
      Play<public><native>(): void

      # Get the event that fires when the animation begins or resumes Playing.
      PlayedEvent<public><native>: listenable(tuple()) = external {}

      # Stop any ongoing animation, sets the animation path and rebases it
      # relative to the actor's current transform. Does not start playing until
      # you call Play().
      SetKeyframes<public><native>(
        RelativeKeyframes: []keyframed_movement_delta,
        PlaybackMode: keyframed_movement_playback_mode
      ): void

      # Stop and reset transform to the initial state. Subsequently calling
      # Play() will begin the animation anew.
      Stop<public><native>(BlendOutTime: float): void

      # Stop and reset transform to the initial state. Subsequently calling
      # Play() will begin the animation anew.
      Stop<public>(): void = external {}

      # Get the event that fires when the animation is Stopped.
      StoppedEvent<public><native>: listenable(tuple()) = external {}

      @replicated("RepNotify")
      @validator_ignore_access_specifiers
      var _PendingCommand<epic_internal><native>: keyframed_movement_command_data = external {}

      # Gets the duration in seconds this keyframed movement will take. Fails if
      # a fixed duration is not known (ex: looping animations).
      var<private> Duration<public><native>: ?float = external {}
    }

    # Represents a change in pose and scale over a duration.
    keyframed_movement_delta<public><native> := class<final><concrete> {
      @editable_number(float) { MinValue := option { 0.000000 } }
      # Duration of this keyframe in seconds.
      Duration<public><native>: float = external {}

      @editable
      # Easing function to use for playback.
      (/Verse.org/SceneGraph/KeyframedMovement/keyframed_movement_delta:)Easing<public><native>: easing_function = external {}

      @editable
      # Represents a change in the transform relative to the previous keyframe
      # or initial animation position. Translation and Scale are
      # interpreted additively.
      Transform<public><native>: (/Verse.org/SpatialMath:)transform = external {}
    }

    @replicatable
    # Keyframe delta sent to clients to reconstruct the animation frames.
    keyframed_movement_delta_native<epic_internal><native> := struct<concrete> {
      Duration<public><native>: float = external {}

      (/Verse.org/SceneGraph/KeyframedMovement/keyframed_movement_delta_native:)Easing<public><native>: cubic_bezier_easing_function_native = external {}

      Transform<public><native>: (/Verse.org/SpatialMath:)transform = external {}
    }

    # Play Command sent to clients to reconstruct the playback command
    keyframed_movement_net_command<epic_internal><native> := enum {
      HaltAt

      PlayFrom
    }

    # Controls how the animation plays back.
    keyframed_movement_playback_mode<public><native> := class<epic_internal><abstract><computes> {}

    # Control how the animation plays back.
    keyframed_movement_playback_mode_native<epic_internal><native> := enum {
      Loop

      OneShot

      PingPong
    }

    # `Linear` animations move at a constant speed.
    linear_easing_function<public><native> := class<final><concrete><computes>(cubic_bezier_easing_function) {
      X0<override>: float = external {}

      X1<override>: float = external {}

      Y0<override>: float = external {}

      Y1<override>: float = external {}
    }

    # Play once and repeat indefinitely.
    loop_keyframed_movement_playback_mode<public><native> := class<final><concrete><computes>(
      keyframed_movement_playback_mode
    ) {}

    # Play once and stop.
    oneshot_keyframed_movement_playback_mode<public><native> := class<final><concrete><computes>(
      keyframed_movement_playback_mode
    ) {}

    # Play continuously reversing direction at each end.
    pingpong_keyframed_movement_playback_mode<public><native> := class<final><concrete><computes>(
      keyframed_movement_playback_mode
    ) {}
  }

  @available { MinUploadedAtFNVersion := 4230 }
  MakeCameraModifierStack<epic_internal><native>()<converges>: modifier_stack(camera_state)

  @available { MinUploadedAtFNVersion := 4300 }
  @deprecated { Message := "Internal factory for native hit construction. Read the hit through SourceMeshHandle/TargetMeshHandle instead." }
  @experimental
  MakeCollisionHit<epic_internal><native_callable>(
    SourceMeshPartHandleData: mesh_part_handle_data,
    TargetMeshPartHandleData: mesh_part_handle_data,
    InSourceComponent: component,
    InTargetComponent: component,
    InContactPoints: []contact_point,
    InMeshPartCache: ?mesh_part_cache
  ): collision_hit = external {}

  MakeCollisionMaterial<epic_internal><native>(
    StaticFriction: float,
    DynamicFriction: float,
    Restitution: float
  )<converges>: collision_material

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # Returns a handle that refers to the `Target` entity.
  MakeEntityHandle<public><constructor>(Target: entity)<computes>: entity_handle = external {}

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  MakeMeshPartHandle<epic_internal><constructor>(
    MeshPartHandleData: mesh_part_handle_data
  ): mesh_part_handle = external {}

  @available { MinUploadedAtFNVersion := 4300 }
  @deprecated { Message := "Internal factory for native hit construction. Read the hit through SourceMeshHandle/TargetMeshHandle instead." }
  @experimental
  MakeOverlapHit<epic_internal><native_callable>(
    SourceMeshPartHandleData: mesh_part_handle_data,
    TargetMeshPartHandleData: mesh_part_handle_data,
    InSourceComponent: ?component,
    InTargetComponent: component,
    InSourceGlobalTransform: (/Verse.org/SpatialMath:)transform,
    InSourceVolume: collision_volume,
    InTargetVolume: collision_element,
    InMeshPartCache: ?mesh_part_cache
  ): overlap_hit = external {}

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  MakeSkeletonModifierStack<epic_internal><native>()<converges>: modifier_stack(skeleton)

  @available { MinUploadedAtFNVersion := 4300 }
  @deprecated { Message := "Internal factory for native hit construction. Read the hit through SourceMeshHandle/TargetMeshHandle instead." }
  @experimental
  MakeSweepHit<epic_internal><native_callable>(
    SourceMeshPartHandleData: mesh_part_handle_data,
    TargetMeshPartHandleData: mesh_part_handle_data,
    InSourceComponent: ?component,
    InTargetComponent: component,
    InSourceStartGlobalTransform: (/Verse.org/SpatialMath:)transform,
    InSourceHitTranslation: (/Verse.org/SpatialMath:)vector3,
    InSourceHitDistance: float,
    InContactPosition: (/Verse.org/SpatialMath:)vector3,
    InContactNormal: (/Verse.org/SpatialMath:)vector3,
    InContactFaceNormal: (/Verse.org/SpatialMath:)vector3,
    InSourceVolume: collision_volume,
    InTargetVolume: collision_element,
    InMeshPartCache: ?mesh_part_cache
  ): sweep_hit = external {}

  RouteUAFSharedVariableSet<epic_internal><native>(
    Component: has_uaf_shared_variables,
    Asset: animation_asset,
    PropertyName: string,
    NewValue: any
  )<transacts>: void

  @available { MinUploadedAtFNVersion := 4400 }
  # Module import path: /Verse.org/SceneGraph/UI
  (/Verse.org/SceneGraph:)UI<public> := module {
    @experimental
    (Margin: ui_margin).GetMemberValue<epic_internal>(MemberName: []char)<transacts>: float = external {}

    @experimental
    (Margin: ui_margin).WithMemberValue<epic_internal>(
      MemberName: []char,
      Value: float
    )<transacts>: ui_margin = external {}

    @experimental
    # Plaform-specific viewport to add specialized screen-space UI to. Always
    # renders on top of the regular viewport.
    (Player: player).GetPlatformViewport<epic_internal><native>()<transacts>: (/Verse.org/SceneGraph/UI:)widget

    @experimental
    # Viewport to add all screen-space UI to.
    (Player: player).GetViewport<epic_internal><native>()<transacts>: (/Verse.org/SceneGraph/UI:)widget

    DefaultTextValue<epic_internal><localizes>: message = external {}

    @experimental
    # Sizes to its content along its axis, clamped to [MinSize, MaxSize]. Use
    # proportional_grid_track to fill leftover container space.
    auto_grid_track<epic_internal><native> := class<final>(grid_track_definition) {
      @editable
      @replicated("")
      @tool_tip("Maximum resolved size, in centimeters. Inf = unbounded. Floored by MinSize.")
      var MaxSize<public><native>: float = external {}

      @editable
      @replicated("")
      @tool_tip("Minimum resolved size, in centimeters.")
      var MinSize<public><native>: float = external {}
    }

    @hide_in_editor
    @experimental
    container_element_component<epic_internal><native> := class<final_super>(component) {}

    @experimental
    drop_shadow_text_effect<epic_internal><native> := class(text_effect) {
      @editable
      @replicated("")
      # The color of the drop shadow.
      Color<public><native>: color = external {}

      @editable
      @replicated("")
      # The size and direction of the drop shadow to draw.
      Offset<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}

      @editable
      @replicated("")
      # How the outline will apply to the text's drop shadow.
      Outline<public><native>: drop_shadow_text_outline = external {}
    }

    @experimental
    # How outlines are applied to drop shadows.
    drop_shadow_text_outline<epic_internal><native> := enum {
      # The outline will not be applied to the drop shadow.
      NoDropShadowOutline

      # The outline will be applied to the drop shadow.
      OutlineDropShadow
    }

    @experimental
    # A row or column track that has a fixed size, in centimeters.
    fixed_grid_track<epic_internal><native> := class<final>(grid_track_definition) {
      @editable
      @replicated("")
      @tool_tip("Fixed size of this track, in centimeters.")
      var Size<public><native>: float = external {}
    }

    @experimental
    # Container widget that arranges its children in a one-dimensional flowing
    # layout with optional wrapping.
    flex_container<epic_internal><native> := class(overlay_container) {
      # Alignment of lines along the cross axis.
      var ContentAlignment<public>: flex_content_alignment = external {}

      # Direction children flow along the main axis. Reversed directions need a
      # bounded main axis.
      var FlexDirection<public>: flex_direction = external {}

      # Horizontal spacing between items, in centimeters.
      var HorizontalGap<public>: float = external {}

      # Alignment of items along the main axis within each line.
      var LineAlignment<public>: flex_content_alignment = external {}

      # Vertical spacing between items, in centimeters.
      var VerticalGap<public>: float = external {}

      # How children wrap onto multiple lines.
      var WrapDirection<public>: flex_wrap = external {}
    }

    @experimental
    # Alignment / distribution of content along an axis within a flex_container.
    flex_content_alignment<epic_internal><native> := enum {
      Center

      End

      Fill

      SpaceAround

      SpaceBetween

      SpaceEvenly

      Start
    }

    @experimental
    # Direction children flow along the main axis of a flex_container.
    flex_direction<epic_internal><native> := enum {
      Column

      ColumnReverse

      Row

      RowReverse
    }

    @experimental
    # Layout hints for a child placed inside a flex_container.
    flex_element_component<epic_internal><native> := class(container_element_component) {
      # How this item is aligned along the cross axis (perpendicular to
      # FlexDirection) within its line.
      var AlignSelf<public>: ui_alignment = external {}

      # Alignment of this item along the main axis within an over-sized slot.
      var AlignSelfMajorAxis<public>: ui_alignment = external {}

      # Grow proportion along the main axis. If not set, the item does not grow.
      # Negative values clamp to 0.
      var GrowProportion<public>: ?float = external {}

      # Margin applied around this element within its line, in centimeters.
      var Margin<public>: ui_margin = external {}

      # Shrink proportion along the main axis. Set to false to disable
      # shrinking. Negative values clamp to 0.
      var ShrinkProportion<public>: ?float = external {}
    }

    @experimental
    # Whether and how a flex_container wraps its children onto multiple lines.
    flex_wrap<epic_internal><native> := enum {
      NoWrap

      Wrap

      WrapReverse
    }

    @experimental
    # Container widget that arranges its children in a 2D row/column layout.
    grid_container<epic_internal><native> := class(overlay_container) {
      # Add a column track definition to the grid. No-op if the same definition
      # is already present.
      AddColumnDefinition<public><native>(Definition: grid_track_definition)<transacts>: void

      # Add a row track definition to the grid. No-op if the same definition is
      # already present.
      AddRowDefinition<public><native>(Definition: grid_track_definition)<transacts>: void

      # Return the current ordered list of column track definitions.
      GetColumnDefinitions<public><native>()<reads>: []grid_track_definition

      # Return the current ordered list of row track definitions.
      GetRowDefinitions<public><native>()<reads>: []grid_track_definition

      # Remove a previously added column track definition from the grid.
      RemoveColumnDefinition<public><native>(Definition: grid_track_definition)<transacts>: void

      # Remove a previously added row track definition from the grid.
      RemoveRowDefinition<public><native>(Definition: grid_track_definition)<transacts>: void

      # Spacing between columns, in centimeters.
      var HorizontalGap<public>: float = external {}

      # Spacing between rows, in centimeters.
      var VerticalGap<public>: float = external {}
    }

    @experimental
    # Layout hints for a child placed inside a grid_container.
    grid_element_component<epic_internal><native> := class(container_element_component) {
      # Column index of this item's anchor cell. Zero-based from the start;
      # negative values count from the end (-1 = last column). Out-of-range
      # values are clamped to the nearest valid column.
      var Column<public>: int = external {}

      # Number of columns this item spans across, starting at Column.
      var ColumnSpan<public>: int = external {}

      var HorizontalAlignment<public>: ui_alignment = external {}

      var Margin<public>: ui_margin = external {}

      # Row index of this item's anchor cell. Zero-based from the start;
      # negative values count from the end (-1 = last row). Out-of-range values
      # are clamped to the nearest valid row.
      var Row<public>: int = external {}

      # Number of rows this item spans across, starting at Row.
      var RowSpan<public>: int = external {}

      var VerticalAlignment<public>: ui_alignment = external {}
    }

    @experimental
    # Abstract base class for a single row or column track inside
    # a grid_container.
    grid_track_definition<epic_internal><native> := class<internal><abstract><unique> {}

    @experimental
    # How text should be aligned within the `text_widget`.
    horizontal_text_alignment<epic_internal><native> := enum {
      # Align the text in the center.
      Center

      # Align the text logically to the left of the frame ignoring the
      # current culture.
      InvariantLeft

      # Align the text logically to the right of the frame ignoring the
      # current culture.
      InvariantRight

      # Align the text logically to the left of the frame based on
      # current culture.
      Left

      # Align the text logically to the right of the frame based on
      # current culture.
      Right
    }

    @experimental
    # UI element that renders an image
    image_widget<epic_internal><native> := class((/Verse.org/SceneGraph/UI:)widget) {
      # The material used to render the image.
      var Material<public>: material_like = external {}
    }

    @experimental
    letter_spacing_text_effect<epic_internal><native> := class(text_effect) {
      @editable
      @replicated("")
      # The uniform spacing (or tracking) to apply between all characters in
      # the text.
      Amount<public><native>: float = external {}
    }

    @experimental
    material_text_effect<epic_internal><native> := class(text_effect) {
      @editable
      @replicated("")
      # A material to apply to the text
      Material<public><native>: material
    }

    @experimental
    # Text outline corner styles.
    outline_text_corners<epic_internal><native> := enum {
      # The outline will have sharp corners.
      Mitered

      # The outline will have rounded corners.
      Rounded
    }

    @experimental
    outline_text_effect<epic_internal><native> := class(text_effect) {
      @editable
      @replicated("")
      # The color of the outline.
      Color<public><native>: color = external {}

      @editable
      @replicated("")
      # How the corners of the outline should be styled.
      CornerStyle<public><native>: outline_text_corners = external {}

      @editable
      @replicated("")
      # The width of the outline to apply to the text.
      Size<public><native>: float = external {}
    }

    @experimental
    overlay_container<epic_internal><native> := class((/Verse.org/SceneGraph/UI:)widget) {}

    @experimental
    # Layout hints for a child placed inside an overlay_container. Positions the
    # child relative to the container's rendered size, independent of its
    # flow siblings.
    overlay_element_component<epic_internal><native> := class(container_element_component) {
      # How this item is aligned along the horizontal axis within its containing
      # block, after the margin is applied. Center and End require a finite
      # container width; otherwise the item falls back to Start.
      var HorizontalAlignment<public>: ui_alignment = external {}

      # Inset from each edge of this item's containing block, in centimeters,
      # applied before alignment.
      var Margin<public>: ui_margin = external {}

      # How this item is aligned along the vertical axis within its containing
      # block, after the margin is applied. Center and End require a finite
      # container height; otherwise the item falls back to Start.
      var VerticalAlignment<public>: ui_alignment = external {}
    }

    @experimental
    # Takes a weighted share of the container's leftover space. Clamped to
    # [MinSize, MaxSize].
    proportional_grid_track<epic_internal><native> := class<final>(grid_track_definition) {
      @editable
      @replicated("")
      @tool_tip("Maximum resolved size, in centimeters. Inf = unbounded. Floored by MinSize.")
      var MaxSize<public><native>: float = external {}

      @editable
      @replicated("")
      @tool_tip("Minimum resolved size, in centimeters.")
      var MinSize<public><native>: float = external {}

      # Weight when dividing leftover space. Weight 2 gets twice the share of
      # weight 1. Clamped to >= 0.
      var Proportion<public>: float = external {}
    }

    @experimental
    # Sets the size of the widget it is attached to, in centimeters: a preferred
    # size, a smallest and a largest.
    size_constraint_component<epic_internal><native> := class<final_super>(component) {
      # Preferred height in centimeters, clamped by MinHeight and MaxHeight. If
      # not set, the height comes from the content. Measured before
      # any rotation.
      var Height<public>: ?float = external {}

      # Largest height in centimeters, unlimited by default. If MinHeight is
      # larger, MinHeight wins.
      var MaxHeight<public>: float = external {}

      # Largest width in centimeters, unlimited by default. If MinWidth is
      # larger, MinWidth wins.
      var MaxWidth<public>: float = external {}

      # Smallest height in centimeters. A container that shrinks its children
      # vertically stops at this height, even if the widget then overflows
      # the container.
      var MinHeight<public>: float = external {}

      # Smallest width in centimeters. A container that shrinks its children
      # horizontally stops at this width, even if the widget then overflows
      # the container.
      var MinWidth<public>: float = external {}

      # Preferred width in centimeters, clamped by MinWidth and MaxWidth. If not
      # set, the width comes from the content. Measured before any rotation.
      var Width<public>: ?float = external {}
    }

    @experimental
    skew_text_effect<epic_internal><native> := class(text_effect) {
      @editable
      @replicated("")
      # How much to skew the text by
      Amount<public><native>: float = external {}
    }

    @experimental
    text_effect<epic_internal><native> := class<epic_internal><abstract> {}

    @experimental
    # The policy that determines what happens when the text is larger than
    # the `text_widget`.
    text_frame_overflow_policy<epic_internal><native> := enum {
      # Overflowing text will be clipped.
      Clip

      # Overflowing text will be replaced with an ellipsis.
      Ellipsis
    }

    @experimental
    text_style<epic_internal><native> := class {
      @editable
      @replicated("")
      # The color of the displayed text.
      Color<public><native>: color_alpha = external {}

      @editable
      @replicated("")
      # Text effects to apply with this style
      Effects<public><native>: []text_effect = external {}

      @editable
      @replicated("")
      # The size of the displayed text.
      Size<public><native>: float = external {}
    }

    @experimental
    # UI element that renders text.
    text_widget<epic_internal><native> := class((/Verse.org/SceneGraph/UI:)widget) {
      # How the text should be horizontally aligned within the text frame.
      var HorizontalAlignment<public>: horizontal_text_alignment = external {}

      # The policy that determines what happens when the text is larger than
      # the frame.
      var OverflowPolicy<public>: text_frame_overflow_policy = external {}

      # The style to apply to the rendered text.
      var Style<public>: text_style = external {}

      # The text to render.
      var Text<public>: message = external {}

      # How the text should be vertically aligned within the text frame.
      var VerticalAlignment<public>: vertical_text_alignment = external {}
    }

    using { /UnrealEngine.com/Temporary/UI }
    using { /Verse.org/Assets }
    using { /Verse.org/Colors }
    using { /Verse.org/Native }
    using { /Verse.org/SceneGraph/UICore }
    using { /Verse.org/Simulation }
    using { /Verse.org/SpatialMath }
    using { /Verse.org/Temporary/EpicGamesRestricted/Network }
    @experimental
    ui_alignment<epic_internal><native> := enum {
      Center

      End

      Fill

      Start
    }

    @replicatable
    @experimental
    ui_margin<epic_internal><native> := struct<concrete><computes> {
      @editable
      @tool_tip("Space below this element, in centimeters.")
      Bottom<native>: float = external {}

      @editable
      @tool_tip("Space before this element, in centimeters. Left in left-to-right layouts.")
      Leading<native>: float = external {}

      @editable
      @tool_tip("Space above this element, in centimeters.")
      Top<native>: float = external {}

      @editable
      @tool_tip("Space after this element, in centimeters. Right in left-to-right layouts.")
      Trailing<native>: float = external {}
    }

    @cpp_name("umg_widget_entity")
    @hide_in_editor
    (/Verse.org/SceneGraph/UI:)umg_widget<epic_internal><native> := class((/Verse.org/SceneGraph/UI:)widget) {
      @replicated("")
      Asset<epic_internal><native>: umg_widget_class_asset = external {}

      CreateLocalizableMessage<protected><native>(Message: message)<transacts>: localizable_message_internal

      CreateMessage<protected><native>(LocalizableMessage: localizable_message_internal)<transacts>: message

      GetWidgetField<epic_internal><native>(
        Widget: castable_subtype((/Verse.org/SceneGraph/UI:)widget),
        WidgetName: string
      )<transacts>: entity

      OnPropertyChanged<protected><native>(PropertyName: string)<transacts>: void
    }

    @hide_in_editor
    @cpp_name("umg_widget_component")
    umg_widget_component<epic_internal><native> := class(umg_widget_component_base) {}

    @experimental
    # Alignment mode for `text_widget`.
    vertical_text_alignment<epic_internal><native> := enum {
      # Align the rendered text to the bottom of the frame.
      Bottom

      # Center the rendered text vertically within the frame.
      Center

      # Align the rendered text to the top of the frame.
      Top
    }

    @cpp_name("widget_entity")
    @hide_in_editor
    (/Verse.org/SceneGraph/UI:)widget<epic_internal><native> := class<epic_internal>(widget_base) {}
  }

  # Module import path: /Verse.org/SceneGraph/UICore
  UICore<epic_internal> := module {
    @replicatable
    @import_as("/Script/LocalizableMessage.FLocalizableMessage")
    localizable_message_internal<epic_internal><native> := struct<concrete> {}

    @cpp_name("umg_widget_component_base")
    @hide_in_editor
    umg_widget_component_base<epic_internal><native> := class<final_super>(widget_component_base) {}

    using { /Verse.org/Native }
    using { /Verse.org/Simulation }
    using { /Verse.org/Temporary/EpicGamesRestricted/Network }
    @cpp_name("widget_entity_base")
    @hide_in_editor
    widget_base<epic_internal><native> := class(entity) {}

    @cpp_name("widget_component_base")
    @hide_in_editor
    widget_component_base<epic_internal><native> := class<final_super>(component) {
      OnAddedToSceneInternal<native><override>(): void

      OnBeginSimulationInternal<native><override>(): void

      OnInitializedInternal<native><override>(): void

      OnRemovingFromSceneInternal<native><override>(): void

      OnUninitializingInternal<native><override>(): void
    }
  }

  @replicatable
  VerseRepMovement<epic_internal><native> := struct {
    Acceleration<native>: (/Verse.org/SpatialMath:)vector3 = external {}

    AngularVelocity<native>: (/Verse.org/SpatialMath:)vector3 = external {}

    LinearVelocity<native>: (/Verse.org/SpatialMath:)vector3 = external {}

    Location<native>: (/Verse.org/SpatialMath:)vector3 = external {}

    LocationQuantizationLevel<native>: vector_quantization = external {}

    Rotation<native>: (/Verse.org/SpatialMath:)rotation = external {}

    RotationQuantizationLevel<native>: rotator_quantization = external {}

    ServerFrame<native>: int = external {}

    ServerPhysicsHandle<native>: int = external {}

    TeleportSeq<native>: int = external {}

    VelocityQuantizationLevel<native>: vector_quantization = external {}

    bRepAcceleration<native>: logic = external {}

    bRepPhysics<native>: logic = external {}

    bSimulatedPhysicSleep<native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # A value interpolator that first accelerates up to a maximum speed, and then
  # decelerates before reaching the target value.
  acceleration_deceleration_camera_value_interpolation_settings<epic_internal><native> := class<concrete>(
    camera_value_interpolation_settings
  ) {
    @experimental
    @replicated("")
    # The acceleration rate at the start of interpolation.
    Acceleration<public><native>: float = external {}

    @experimental
    @replicated("")
    # The deceleration rate at the end of interpolation.
    Deceleration<public><native>: float = external {}

    @experimental
    @replicated("")
    # The maximum speed reachable during interpolation.
    MaxSpeed<public><native>: float = external {}
  }

  @replicatable
  @import_as("/Script/Entity.FActorOriginData")
  actor_data<epic_internal><native> := struct<concrete> {}

  @hide_in_editor
  # class to provide alternative origin to the 'transform_component' as an
  # actor. This class should never be public and is intended for internal
  # use only.
  actor_origin<epic_internal><native> := class(origin) {
    @editable
    @replicated("RepNotify")
    ActorData<epic_internal><native>: actor_data

    GetTransform<native><override>()<transacts>: (/Verse.org/SpatialMath:)transform
  }

  # Payload of the AgentChangeEvent. Contains the previous and the current
  # possessing agent.
  agent_changed_result<epic_internal><native> := struct {
    CurrentAgent<native>: ?agent = external {}

    PreviousAgent<native>: ?agent = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # Camera modifier that attaches the camera to a target entity
  attach_to_entity_camera_modifier<epic_internal><native> := class<concrete>(camera_modifier) {
    @experimental
    @replicated("")
    @editable
    # Modify the render rotation to attach to the target's rotation?'
    var ShouldFollowOrientation<public><native>: logic = external {}

    @experimental
    @replicated("")
    @editable
    # Modify the render location to attach to the target's location?'
    var ShouldFollowTranslation<public><native>: logic = external {}

    @experimental
    @replicated("")
    @editable
    # Entity to attach to.
    var TargetEntity<public><native>: entity = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # A camera node that can rotate the camera in yaw and pitch based on
  # player input.
  auto_rotate_camera_modifier_settings<epic_internal><native> := class<concrete> {
    @experimental
    @replicated("")
    @editable
    # The direction to re-align towards
    Direction<public><native>: camera_auto_rotate_direction = external {}

    @experimental
    @replicated("")
    @units("Radians")
    @editable
    # The minimum player-induced/manual rotation in radians, to
    # deactivate auto-rotation.
    DisableThreshold<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # Interpolation settings to use when re-aligning towards the
    # auto-rotate direction.
    InterpolationSettings<public><native>: camera_value_interpolation_settings = external {}

    @experimental
    @replicated("")
    @editable
    # Whether to auto-rotate pitch.
    ShouldAutoRotatePitch<public><native>: logic = external {}

    @experimental
    @replicated("")
    @editable
    # Whether to auto-rotate yaw.
    ShouldAutoRotateYaw<public><native>: logic = external {}

    @experimental
    @replicated("")
    @editable
    # The time in seconds, to wait before re-aligning.
    WaitTime<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # Whether to enable auto-rotation
    var IsEnabled<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # Base class for nodes that frame a target
  base_framing_camera_modifier<epic_internal><native> := class<abstract>(camera_modifier) {
    @experimental
    @replicated("")
    @editable
    # Whether to frame the target with the ideal framing immediately on the
    # first frame.
    ShouldInitializeWithIdealFraming<public><native>: logic = external {}

    @experimental
    @replicated("")
    @editable
    # The size of the dead zone, i.e. the zone inside which the target can
    # freely move.
    # Sizes are expressed screen percentages around the desired
    # framing location.
    var DeadZoneScreenSpaceBottom<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The size of the dead zone, i.e. the zone inside which the target can
    # freely move.
    # Sizes are expressed screen percentages around the desired
    # framing location.
    var DeadZoneScreenSpaceLeft<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The size of the dead zone, i.e. the zone inside which the target can
    # freely move.
    # Sizes are expressed screen percentages around the desired
    # framing location.
    var DeadZoneScreenSpaceRight<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The size of the dead zone, i.e. the zone inside which the target can
    # freely move.
    # Sizes are expressed screen percentages around the desired
    # framing location.
    var DeadZoneScreenSpaceTop<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The time spent ramping down the reframing after entering the dead zone. If
    # set to zero or a negative value, reframing will immediately stop once the
    # target has entered the dead zone. Otherwise, the ReframeDampingFactor will
    # interpolate towards zero over the specified amount of seconds.
    var DisengageTimeSeconds<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The ideal horizontal screen-space position of the target.
    var IdealFramingLocationScreenSpaceLeft<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The ideal vertical screen-space position of the target.
    var IdealFramingLocationScreenSpaceUp<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # If valid, the recentering damping factor will interpolate between
    # LowReframeDampingFactor and ReframeDampingFactor as the target moves
    # between the ideal target position and the boundaries of the hard-zone.
    # If invalid, no interpolation occurs and the damping factor is always equal
    # to ReframeDampingFactor.
    var LowReframeDampingFactor<public><native>: ?float = external {}

    @experimental
    @replicated("")
    @editable
    # The time spent ramping up the reframing after exiting the dead zone. If
    # set to zero or a negative value, reframing will immediately restart once
    # the target has exited the dead zone. Otherwise the ReframeDampingFactor
    # will interpolate from zero to its desired value over the specified amount
    # of seconds.
    var ReengageTimeSeconds<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The damping factor for how fast the framing recenters on the target.
    var ReframeDampingFactor<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The margins of the soft zone, i.e. the zone inside which the reframing
    # will engage, in order to bring the target back towards the ideal framing
    # position. If the target is outside of the soft zone, it will be forcibly
    # and immedialy brought back to its edges, so this zone also defines the
    # "hard" or "safe" zone of framing. Sizes are expressed in screen
    # percentages from the edges.
    var SoftZoneScreenSpaceBottom<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The margins of the soft zone, i.e. the zone inside which the reframing
    # will engage, in order to bring the target back towards the ideal framing
    # position. If the target is outside of the soft zone, it will be forcibly
    # and immedialy brought back to its edges, so this zone also defines the
    # "hard" or "safe" zone of framing. Sizes are expressed in screen
    # percentages from the edges.
    var SoftZoneScreenSpaceLeft<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The margins of the soft zone, i.e. the zone inside which the reframing
    # will engage, in order to bring the target back towards the ideal framing
    # position. If the target is outside of the soft zone, it will be forcibly
    # and immedialy brought back to its edges, so this zone also defines the
    # "hard" or "safe" zone of framing. Sizes are expressed in screen
    # percentages from the edges.
    var SoftZoneScreenSpaceRight<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The margins of the soft zone, i.e. the zone inside which the reframing
    # will engage, in order to bring the target back towards the ideal framing
    # position. If the target is outside of the soft zone, it will be forcibly
    # and immedialy brought back to its edges, so this zone also defines the
    # "hard" or "safe" zone of framing. Sizes are expressed in screen
    # percentages from the edges.
    var SoftZoneScreenSpaceTop<public><native>: float = external {}

    @experimental
    # Targets to frame, mapping each target entity to the weight it contributes
    # to the framing calculation.
    var TargetEntities<public>: [entity]float = external {}

    @experimental
    @replicated("")
    @editable
    # How far ahead to look in time when attempting to anticipate the movement
    # of the target.
    var TargetMovementAnticipationTimeSeconds<public><native>: float = external {}

    @experimental
    @replicated("")
    @display_name("TargetEntities")
    @editable { EditorIgnoreAccessSpecifiers := true }
    var WeightedTargets<protected><native>: []weighted_target_entity = external {}
  }

  # An interactable component with a composable feature set.
  basic_interactable_component<public><native> := class(interactable_component) {
    # Attempt to cancel an interaction. Fails if the supplied agent is not
    # currently interacting with the component.
    Cancel<public><native>(Agent: agent)<transacts><decides>: void

    @editable
    @replicated("")
    # Cooldowns begin elapsing on successful interactions. A cooldown which
    # applies for all attempts to interact on this component.
    Cooldown<public><native>: ?interactable_cooldown = external {}

    @editable
    @replicated("")
    # Cooldowns begin elapsing on successful interactions. A cooldown which
    # applies for future attempts to interact on this component by the agent
    # which succeeded.
    CooldownPerAgent<public><native>: ?interactable_cooldown_per_agent = external {}

    # Get the remaining cooldown of the interactable for the supplied agent.
    # This returns the duration left in seconds of either the shared or per
    # agent cooldown, whichever is greater. Returns the same value when called
    # multiple times within a transaction.
    GetRemainingCooldownDurationAffectingAgent<public><native>(Agent: agent): float

    @available { MinUploadedAtFNVersion := 4020 }
    InteractMessage<override>(Agent: agent)<decides><reads>: message = external {}

    @editable
    @replicated("")
    # An interaction with a duration does not succeed until the duration has
    # elapsed, and success is not guaranteed as it can be canceled while the
    # duration is active.
    InteractableDuration<public><native>: ?interactable_duration = external {}

    OnInitializedInternal<native><override>(): void

    # Attempt to succeed at an interaction. Success will also happen
    # automatically after InteractDuration has elapsed after starting an
    # interaction. Fails if the supplied agent is not currently interacting with
    # the component.
    Succeed<public><native>(Agent: agent)<transacts><decides>: void

    @editable
    @replicated("")
    # Success limits prevent new interactions once the component has been
    # successfully interacted with a specified number of times.
    SuccessLimit<public><native>: ?interactable_success_limit = external {}

    @available { MinUploadedAtFNVersion := 4020 }
    @editable
    # Message shown if CanInteract succeeds.
    var CanInteractMessage<public>: message = external {}

    @available { MinUploadedAtFNVersion := 4020 }
    @editable
    # Message shown if CanInteract fails.
    var CannotInteractMessage<public>: message = external {}

    # The agents which are currently interacting with this interactable.
    var<private> InteractingAgents<public><native>: []agent = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  basic_stackable_component<public><native> := class(stackable_component) {
    # Succeeds if this entity can be merged into the target entity. Merging an
    # entity with itself will always fail.
    CanMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    Split<override>(Amount: int)<transacts><decides>: entity = external {}

    @editable
    # The prefab used when this entity merges with another or when it is split
    # into a new instance.
    split_prefab_type<public><native>: castable_concrete_subtype(entity) = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # A camera node that can rotate the camera in yaw and pitch based on
  # player input.
  boom_arm_camera_modifier<epic_internal><native> := class<concrete>(camera_modifier) {
    @experimental
    @replicated("")
    @editable
    # Auto rotation settings
    AutoRotateSettings<public><native>: auto_rotate_camera_modifier_settings = external {}

    @experimental
    @replicated("")
    @editable
    # Interpolation settings to use for changing the boom length based on its
    # pivot's movements.
    BoomLengthInterpolationSettings<public><native>: camera_value_interpolation_settings = external {}

    @experimental
    @replicated("")
    @editable
    # If true, the boom arm's rotation will add to the existing rotation instead
    # of being absolute.
    IsRotationAdditive<public><native>: logic = external {}

    @experimental
    @replicated("")
    @editable
    # The offset of the boom. Rotation occurs at the base (i.e. before
    # the offset).
    var BoomOffset<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    @experimental
    @replicated("")
    @editable
    # The maximum amount of backward movement the interpolator can introduce,
    # expressed as a factor of the default boom length. If the value is less
    # than 0.0 then there is no limit.
    var MaxBackwardInterpolationFactor<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # The maximum amount of forward movement the interpolator can introduce,
    # expressed as a factor of the default boom length. If the value is less
    # than 0.0 then there is no limit.
    var MaxForwardInterpolationFactor<public><native>: float = external {}
  }

  # Implemented by classes whose instances can provide a bounds.
  bounded<epic_internal><native> := interface {
    # Returns the associated bounded box for this object, in world space.
    GetBoundedGlobalBox<epic_internal><native_callable>()<transacts>: bounded_box

    # Returns the associated bounded box for this object, in local space.
    GetBoundedLocalBox<epic_internal><native_callable>()<transacts>: bounded_box
  }

  using { /Verse.org/Assets }
  using { /Verse.org/Colors }
  using { /Verse.org/Simulation/Tags }
  using { /Verse.org/SpatialMath }
  # Verse path: /Verse.org/SceneGraph
  @import_as("/*.FBoundedBox")
  # 3-dimensional box.
  bounded_box<epic_internal><native> := struct<concrete> {
    BoxMax<predicts><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    BoxMin<predicts><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    Valid<native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  camera_auto_rotate_direction<epic_internal><native> := enum<open> {
    Facing

    GlobalForward

    Movement

    MovementOrFacing
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Camera body settings, e.g. sensor/film settings, shutter speed, etc.
  camera_body<public><native> := class<computes> {
    @replicated("")
    # The camera sensor sensitivity to light (ISO value, unitless). Only affects
    # exposure while the camera state's `PhysicalCameraWeight` is above `0.5`.
    ISO<public><native>: float = external {}

    @replicated("")
    # Height of camera sensor in millimeters.
    SensorHeightMillimeters<public><native>: float = external {}

    @replicated("")
    # Horizontal offset of camera sensor.
    SensorHorizontalOffsetMillimeters<public><native>: float = external {}

    @replicated("")
    # Vertical offset of camera sensor.
    SensorVerticalOffsetMillimeters<public><native>: float = external {}

    @replicated("")
    # Width of camera sensor in millimeters.
    SensorWidthMillimeters<public><native>: float = external {}

    @replicated("")
    # Camera shutter speed, as the time in seconds the shutter stays open for
    # each frame. Only affects exposure while the camera state's
    # `PhysicalCameraWeight` is above `0.5`.
    ShutterSpeed<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Represents the physical body, lens of the camera and other cinematographic
  # qualities, such as sensor size, aspect ratio lock/constraint, focal length,
  # focus distance, post-process settings, etc.
  camera_component<public><native> := class<final_super><abstract>(component) {
    AddCameraModifier<epic_internal><native_callable>(Modifier: camera_modifier): cancelable = external {}

    @editable
    @replicated("")
    # Camera modifiers allow the behavior of a camera to be modified with
    # custom logic.
    # A camera modifier has an Evaluate function that takes in the current state
    # of the camera (taking into account all previously executed modifiers) and
    # returns the desired output camera state
    CameraModifiers<public><native>: modifier_stack(camera_state) = external {}

    # Get transition to use when entering this camera mode from `SourceCamera`.
    # Only used if `GetExitTransition` of `SourceCamera` fails.
    # Fails if this camera does not provide an enter transition, in which case
    # the camera system instantly transitions to this `camera_component` without
    # a blend.
    # The default implementation never fails, and returns a `camera_transition`
    # with a quick linear blend.
    GetEnterTransition<public><native_callable>(
      SourceCamera: camera_component
    )<transacts><decides>: camera_transition = external {}

    GetEnterTransition_Internal<epic_internal><native_callable>(
      SourceCamera: camera_component
    )<transacts><decides>: camera_transition = external {}

    # Get transition to use when exiting this camera mode to transition to
    # `DestinationCamera`. `GetExitTransition` of the outgoing
    # `camera_component` will always take precedence over the
    # `GetEnterTransition` of the incoming `camera_component`.
    # Fails if this camera does not provide an exit transition, in which case
    # the transition returned by `GetEnterTransition` of the incoming
    # `camera_component` is used.
    # The default implementation always fails, which is expected to be the most
    # typical use case. Override this function to successfully return a
    # `camera_transition` if you want to explicitly control how this camera
    # transitions out to another.
    GetExitTransition<public><native_callable>(
      DestinationCamera: camera_component
    )<transacts><decides>: camera_transition = external {}

    @editable
    @replicated("")
    # Optionally override the far clipping plane distance, in centimeters. If
    # not set then use the default settings.
    var FarClippingPlaneDistance<epic_internal><native>: ?float = external {}

    @editable
    @replicated("")
    # Optionally override the near clipping plane distance, in centimeters. If
    # not set then use the default settings.
    var NearClippingPlaneDistance<public><native>: ?float = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  @hide_in_editor
  camera_component_impl_modifier<epic_internal><native> := class(camera_modifier) {
    Evaluate<override>(InValue: camera_state)<reads>: camera_state = external {}

    NativeEvaluate<epic_internal><native>(InValue: camera_state)<reads>: camera_state
  }

  @available { MinUploadedAtFNVersion := 4110 }
  camera_director_camera_entry<epic_internal><native> := class<epic_internal>(cancelable) {
    @replicated("")
    CameraComponent<public><native>: camera_component

    Cancel<native><override>()<transacts>: void

    @replicated("")
    DirectorComponent<public><native>: camera_director_component

    @replicated("")
    Priority<public><native>: rational

    @replicated("")
    var Transition<public><native>: camera_transition = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Responsible for selecting a camera and blending when the active
  # camera changes.
  # The execution of the camera director is split into multiple layers.
  #
  #  * The Pre-Camera layer - These modifiers run before everything else and
  #    allow default values to be set before the rest of the camera
  #    system evaluates.
  #  * The Main layer - The camera_component with the highest priority (defined
  #    by the priority given to AddCamera) executes here.
  #  * The Post-Camera layer - These modifiers run on the accumulated result of
  #    the PreCamera and Main layers. This layer runs after any blending that
  #    may occur between active cameras, if we are currently transitioning
  #    between active camera_components. Intended to be the final Gameplay state
  #    of the camera system.
  #  * The Presentation layer - These modifiers run on the accumulated result of
  #    the PreCamera, Main layer and Post-Camera layers. Intended for cosmetic
  #    effects like camera shake, that don't affect gameplay.
  #
  # Since a camera_director_component is a camera_component, camera directors
  # can be nested.
  # If the active camera is a camera director, then each layer of the entire
  # active camera system will be evaluated in order.
  # The entire Pre-Camera layer of all directors will evaluate, starting with
  # the outermost director.
  # The active camera of the innermost director will then evaluate.
  # The entire Post-Camera layer of all directors will evaluate, starting with
  # the outermost director.
  # The entire Presentation layer of all directors will evaluate, starting with
  # the outermost director.
  #
  # The CameraModifiers modifier stack that a camera_director_component inherits
  # from camera_component never runs on the cameras added to the director.
  # It only defines the camera that a nested director shows while it has no
  # active camera. That camera starts from the global transform of the
  # director's entity.
  # A director that isn't nested, such as a player's own director, returns
  # control to the game's own camera when it has no cameras, so its
  # CameraModifiers have no effect.
  # To apply modifiers to every camera a director shows, add them to
  # PostCameraModifiers or PresentationCameraModifiers instead.
  camera_director_component<public><native> := class<final_super>(camera_component) {
    # Add a camera to the director. The camera with the highest priority will be
    # chosen to be the active camera.
    # Fails if:
    #  * `Camera` is not added to an entity.
    #  * The entity `Camera` is attached to is not in the scene.
    #  * Adding `Camera` would (directly or indirectly) result in this
    #    `camera_director_component` being recursively added to itself.
    # Since a `camera_director_component` is a `camera_component`, camera
    # directors can be nested to support more complex scenarios.
    AddCamera<public><native>(Camera: camera_component, Priority: rational)<transacts><decides>: cancelable

    @available { MinUploadedAtFNVersion := 4230 }
    AddPostCameraLayerModifier<epic_internal><native_callable>(Modifier: camera_modifier): cancelable = external {}

    @available { MinUploadedAtFNVersion := 4230 }
    AddPreCameraLayerModifier<epic_internal><native_callable>(Modifier: camera_modifier): cancelable = external {}

    @available { MinUploadedAtFNVersion := 4230 }
    AddPresentationLayerModifier<epic_internal><native_callable>(Modifier: camera_modifier): cancelable = external {}

    # Returns the current camera transform if available.
    GetActiveCameraTransform<epic_internal><native>()<decides><reads>: (/Verse.org/SpatialMath:)transform

    @editable
    @replicated("")
    @available { MinUploadedAtFNVersion := 4230 }
    # Modifier stack containing modifiers that should run after the Pre-Camera
    # and Main layers (the active camera_component) have been evaluated.
    # In the case where we are blending between cameras, the Post Camera
    # modifiers will run on the blended output state after all blending cameras
    # have been evaluated.
    # The Post Camera layer is useful for modifiers that you don't want to run
    # multiple times when blending. Such as collision detection, or
    # weapon recoil.
    PostCameraModifiers<public><native>: modifier_stack(camera_state) = external {}

    @editable
    @replicated("")
    @available { MinUploadedAtFNVersion := 4230 }
    # Modifier stack containing modifiers that should run on the Pre-Camera
    # layer before any camera_components are evaluated.
    # Useful for setting default values that you want to be shared by the entire
    # camera system.
    PreCameraModifiers<public><native>: modifier_stack(camera_state) = external {}

    @editable
    @replicated("")
    @available { MinUploadedAtFNVersion := 4230 }
    # Modifier stack containing modifiers that should run after the Pre-Camera,
    # Main and Post-Camera layers.
    # The Presentation layer is intended to be used for purely cosmetic effects
    # like camera shake. In future the intention is that you can use the
    # PostCameraModifiers layer to define the "Gameplay" state of the camera
    # system (for uses like aiming and character movement).
    # Purely cosmetic effects that you don't want to affect the player's aim or
    # movement direction can live in the Presentation layer.
    PresentationCameraModifiers<public><native>: modifier_stack(camera_state) = external {}

    @replicated("")
    @available { MinUploadedAtFNVersion := 4230 }
    var ShouldUseCameraLocationAsAudioListenerPosition<epic_internal><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Camera lens settings
  camera_lens<public><native> := class<computes> {
    @replicated("")
    # Number of blades of diaphragm.
    BladeCount<public><native>: int = external {}

    @replicated("")
    # Aperture of the lens in FStop.
    FStop<public><native>: float = external {}

    @replicated("")
    # Focal length of the lens in millimeters.
    FocalLengthMillimeters<public><native>: float = external {}

    @replicated("")
    # Focus distance in centimeters. If not set, then depth of field will
    # be disabled
    FocusDistance<public><native>: ?float = external {}

    @replicated("")
    # Squeeze factor for anamorphic lenses.
    SqueezeFactor<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  @hide_in_editor
  # Configurable blend between two camera modes.
  camera_mode_blend<public><native> := class<concrete> {}

  @available { MinUploadedAtFNVersion := 4110 }
  # Linear blend between camera modes.
  camera_mode_blend_linear<public><native> := class<concrete>(camera_mode_blend) {}

  @available { MinUploadedAtFNVersion := 4110 }
  # Camera mode blend that attempts to orbit around the camera's pivot point.
  camera_mode_blend_orbit<public><native> := class<concrete>(camera_mode_blend) {
    @replicated("")
    # The underlying blend used by the orbit blend. This controls how the
    # interpolation is performed during the orbit blend.
    DrivingBlend<public><native>: camera_mode_blend = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Instantly snap to target mode.
  camera_mode_blend_pop<public><native> := class<concrete>(camera_mode_blend) {}

  @available { MinUploadedAtFNVersion := 4110 }
  # Camera mode blend that uses the smootherstep function to blend between the
  # two camera modes.
  camera_mode_blend_smootherstep<public><native> := class<concrete>(camera_mode_blend) {}

  @available { MinUploadedAtFNVersion := 4110 }
  # Camera mode blend that uses the smoothstep function to blend between the two
  # camera modes.
  camera_mode_blend_smoothstep<public><native> := class<concrete>(camera_mode_blend) {}

  @available { MinUploadedAtFNVersion := 4110 }
  # Base class for objects that can modify the output state of a camera.
  camera_modifier<public><native> := class(modifier(camera_state)) {
    Evaluate<override><native_callable>(InValue: camera_state)<reads>: camera_state = external {}

    NativeCameraRigAsset<epic_internal><native>: camera_rig_asset = external {}

    Tick<epic_internal><native_callable>(DeltaTime: float)<transacts>: void = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Modifier stack for camera state.
  camera_modifier_stack<public><native> := class(modifier_stack(camera_state)) {
    # Returns a camera_state which is the input evaluated against each modifier
    # in the stack, executed in stack order.
    Evaluate<native><override>(InValue: camera_state)<reads>: camera_state
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  camera_offset_space<epic_internal><native> := enum<open> {
    CameraSpace

    GlobalSpace

    PivotSpace
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Describes the projection mode of a camera: Perspective, or Orthographic.
  camera_projection_mode<public><native> := enum<open> {
    # Orthographic projection, where objects appear the same size regardless of
    # their distance from the camera. Visible width is controlled
    # by `orthographic_camera_component.OrthographicProjectionWidth`.
    Orthographic

    # Perspective projection, where objects further from the camera appear
    # smaller. Field of view is controlled
    # by `perspective_camera_component.FieldOfView`.
    Perspective
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Represents the entire state of a camera. It is used by the camera modifier
  # API to allow modification of the output state of a camera.
  camera_state<public><native> := class<final><computes> {
    @replicated("")
    # Physical camera body settings.
    Body<public><native>: camera_body = external {}

    @replicated("")
    # Far clipping plane distance override, in centimeters. If not set then use
    # the default settings.
    FarClippingPlaneDistance<epic_internal><native>: ?float = external {}

    @replicated("")
    # Physical camera lens settings.
    Lens<public><native>: camera_lens = external {}

    @replicated("")
    # Near clipping plane distance override, in centimeters. If not set then use
    # the default settings.
    NearClippingPlaneDistance<public><native>: ?float = external {}

    @replicated("")
    # Determines how wide the camera projects in orthographic mode, in
    # centimeters - Used only if projection mode is orthographic.
    OrthographicProjectionWidth<public><native>: float = external {}

    @replicated("")
    # How much to apply physical camera settings, from `0.0` (not applied) to
    # `1.0` (fully applied). Values outside this range are clamped.
    PhysicalCameraWeight<public><native>: float = external {}

    @replicated("")
    # Projection mode - perspective or orthographic.
    ProjectionMode<public><native>: camera_projection_mode = external {}

    @replicated("")
    # Render location of the camera. This render location can be modified by
    # camera directions (like camera shakes), without modifying the physical
    # location of any camera entity.
    RenderLocation<public><native>: (/Verse.org/SpatialMath:)vector3

    @replicated("")
    # Render rotation of the camera. This render rotation can be modified by
    # camera directions (like camera shakes), without modifying the physical
    # location of any camera entity.
    RenderRotation<public><native>: (/Verse.org/SpatialMath:)rotation
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Controls how a camera mode transitions to another.
  camera_transition<public><native> := class<concrete> {
    @editable
    @replicated("")
    # Controls how the camera transition blends between the outgoing camera and
    # incoming camera.
    Blend<public><native>: camera_mode_blend = external {}

    @editable
    @replicated("")
    # Sets the duration of the camera transition, in seconds.
    Duration<public><native>: float = external {}

    @editable
    @replicated("")
    InitialTargetOrientation<epic_internal><native>: ?camera_transition_initial_orientation = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Controls the initial orientation of the incoming camera when a
  # `camera_transition` starts.
  camera_transition_initial_orientation<public><native> := enum<open> {
    # Make the incoming camera point at the same target as the outgoing camera's
    # target on its last frame.
    PreviousAbsoluteTarget

    # Make the incoming camera point at the outgoing camera's target on its last
    # frame, offset by how much the camera's context has moved and turned since
    # that frame.
    PreviousRelativeTarget

    # Orient the incoming camera in the same direction as the outgoing camera.
    PreviousYawPitch
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # A camera value interpolator allows a camera modifier to control how a given
  # value is interpolated to a given target.
  camera_value_interpolation_settings<epic_internal><native> := class<concrete> {}

  @available { MinUploadedAtFNVersion := 4200 }
  @experimental
  cancelable_impl_internal<epic_internal> := class<epic_internal>(cancelable) {
    Cancel<override>()<transacts>: void = external {}

    Cancelable<epic_internal>: cancelable
  }

  using { /UnrealEngine.com/Temporary/UI }
  using { /Verse.org/Restricted }
  # Verse path: /Verse.org/SceneGraph
  # A `capsule_light_component` emits light in all directions into the scene
  # from a capsule shaped source with a specified radius and length. A radius
  # and length of 0 makes it a point light. You can use these to simulate any
  # kind of light sources that emit in all directions and need an elongated
  # source shape, such as a long light bulb.
  capsule_light_component<public><native> := class<final>(light_component, bounded) {
    # Returns the bounded box of this component, in world space.
    GetBoundedGlobalBox<override><native>()<reads>: bounded_box

    # Returns the bounded box of this component, in local space.
    GetBoundedLocalBox<override><native>()<reads>: bounded_box

    # The bounds of the light's visible influence. This clamping of the light's
    # influence is not physically correct but very important for performance,
    # larger lights cost more. The light falloff is based on Inverse Square law.
    # Towards the tail end of the AttenuationRadius, there is an additional
    # smoothing factor to fade out the light contribution to 0 to avoid a
    # hard cutoff.
    var AttenuationRadius<public>: ?float = external {}

    # Set the visible light intensity emitted in SI unit Candela.
    # Specified before ColorFilter (which multiplies each color component after
    # the intensity calculation and can change the effective intensity of
    # the light).
    var Intensity<public>: float = external {}

    # Length of the source capsule shape in centimeters along the local Z axis.
    # Note that light shapes which intersect shadow casting geometry can cause
    # shadowing artifacts.
    var SourceLength<public>: float = external {}

    # Radius of the source capsule shape in centimeters around the local Z axis.
    # Note that light shapes which intersect shadow casting geometry can cause
    # shadowing artifacts.
    var SourceRadius<public>: float = external {}
  }

  @experimental
  # Procedural capsule geometry.
  capsule_mesh_component<epic_internal><native> := class<epic_internal><final_super>(mesh_component) {
    OnInitializedInternal<native><override>(): void

    # Sets `Radius` and `Height` together.
    SetSize<epic_internal><native>(InRadius: float, InHeight: float)<transacts>: void

    # Length of the cylindrical mid-section in centimeters.
    var Height<epic_internal>: float = external {}

    # Translation applied to the capsule in the component's local space,
    # in centimeters.
    var Offset<epic_internal>: (/Verse.org/SpatialMath:)vector3 = external {}

    # Radius of the capsule in centimeters.
    var Radius<epic_internal>: float = external {}
  }

  change_icon_component_event<epic_internal> := class(scene_event) {
    Entity<public>: entity

    IconComponent<public>: ?icon_component = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  change_max_stack_size_result<public><native> := class<epic_internal> {
    CurrentMaxStackSize<public><native>: ?int

    PreviousMaxStackSize<public><native>: ?int

    StackableComponent<public><native>: stackable_component
  }

  @available { MinUploadedAtFNVersion := 4000 }
  change_rarity_component_event<epic_internal> := class(scene_event) {
    Entity<public>: entity

    RarityComponent<public>: ?rarity_component = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  change_stack_size_result<public><native> := class<epic_internal> {
    CurrentStackSize<public><native>: int

    PreviousStackSize<public><native>: int

    StackableComponent<public><native>: stackable_component
  }

  @available { MinUploadedAtFNVersion := 4000 }
  change_stackable_component_event<epic_internal> := class(scene_event) {
    Entity<public>: entity

    StackableComponent<public>: ?stackable_component = external {}
  }

  # Child entities client streaming modes
  children_streaming_policy<public><native> := enum {
    # Child entities are loaded atomically with their parent.
    Atomic

    # Child entities are loaded independently from their parent.
    Discrete
  }

  # An axis-aligned collision box.
  collision_box<public><native> := class(collision_element) {
    var Extents<public>: (/Verse.org/SpatialMath:)vector3
  }

  # A collision capsule aligned along the Z axis.
  collision_capsule<public><native> := class(collision_element) {
    # The length of the capsule's cylindrical section (distance between the two
    # end cap centers)
    var Length<public>: float = external {}

    # The radius of the capsule
    var Radius<public>: float = external {}
  }

  # Every volume has a collision channel as part of its collision_profile. It is
  # used to determine how two volumes interact. See collision_profile.
  collision_channel<public><native> := class<epic_internal><concrete> {}

  # An alias for the function type used to map a collision_channel to a
  # collision_interaction used by  collision_profile.
  collision_channel_to_interaction<public> := type { _(: collision_channel)<computes>: collision_interaction }

  # Base class for collision_volumes that consist of a single volume with a
  # single collision_profile and collision_material for the whole volume. This
  # covers most volume types used in queries and physics, except compound types
  # like a mesh. A query will always return an element rather than a general
  # volume. For example when colliding with a mesh, the element will be a
  # collision_triangle, which is a collision_element and has a single material,
  # rather than a collision_triangle_mesh, which is not an element and has a
  # material palette.
  collision_element<public><native> := class<abstract>(collision_volume) {
    # The collision_profile for this volume.
    var CollisionProfile<public>: collision_profile = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  # The result of a collision in the physics engine.
  # See has_collision::GetCollisionEvent()
  collision_hit<public><native> := struct<epic_internal> {
    # Array of physical contact points between the two meshes/mesh_parts.
    ContactPoints<public><native>: []contact_point

    @available { MinUploadedAtFNVersion := 4300 }
    # Handle to the mesh part on the source end of the hit
    SourceMeshHandle<public>: mesh_part_handle

    @available { MinUploadedAtFNVersion := 4300 }
    # Handle to the mesh part on the target end of the hit
    TargetMeshHandle<public>: mesh_part_handle
  }

  # Specifies how a collision volume pair should interact.
  # See collision_profile.
  collision_interaction<public><native> := enum {
    # The pair will be detected by Overlap and Sweep queries. The pair will
    # collide in the physics simulation.
    Block

    # The pair will not be detected by Overlap and Sweep queries. The pair will
    # not collide in the physics simulation.
    Ignore

    # The pair will be detected by Overlap and Sweep queries. The pair will not
    # collide in the physics simulation.
    Overlap
  }

  @replicatable
  collision_material<epic_internal><native> := struct<epic_internal> {
    # Friction coefficient for sliding contacts
    DynamicFriction<native>: float = external {}

    # Bounciness of the object
    Restitution<native>: float = external {}

    # Friction coefficient for stationary contacts
    StaticFriction<native>: float = external {}
  }

  # A collision point.
  collision_point<public><native> := class<concrete>(collision_element) {}

  # A collision profile determines how a volume interacts with other volumes for
  # Overlap queries, Sweep queries, and physics simulation. When two volumes are
  # being tested to see how they interact, the algorithm looks like this:
  #    GetInteraction(A:collision_profile, B:collision_profile):collision_interaction =
  #        InteractionA = B.GetChannelInteraction(A.Channel)
  #        InteractionB = A.GetChannelInteraction(B.Channel)
  #        return Min(InteractionA, InteractionB)
  collision_profile<public><native> := class<concrete> {
    # The collision channel for the owning object.
    Channel<public><native>: collision_channel = external {}

    # How the owning object should interact with other
    # objects.GetChannelInteraction is a function which maps a collision_channel
    # to a collision_interaction. It can be implemented as an simple sequence of
    # if statements. For example, to block all channels except camera:
    #     BlockAllIgnoreCamera(Channel:collision_channel)<computes>:collision_interaction =
    #         if (CollisionChannels.camera[Channel]):
    #             return collision_interaction.Ignore
    #         return collision_interaction.Block
    #     MyProfile<public>:collision_profile = MakeCollisionProfile(CollisionChannels.dynamic, BlockAllIgnoreCamera)
    GetChannelInteraction<public><native>: collision_channel_to_interaction = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # Camera modifier that pushes the camera out of world collision.
  collision_push_camera_modifier<epic_internal><native> := class<concrete>(camera_modifier) {
    @experimental
    @replicated("")
    @editable
    # Interpolation settings to use when pulling camera in, towards the
    # pivot point.
    PullInterpolationSettings<public><native>: camera_value_interpolation_settings = external {}

    @experimental
    @replicated("")
    @editable
    # Interpolation settings to use when pushing camera out, away from the
    # pivot point.
    PushInterpolationSettings<public><native>: camera_value_interpolation_settings = external {}

    @experimental
    @replicated("")
    @editable
    # Sphere radius to use for collision shape cast.
    var CollisionSphereRadius<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # Collision will ignore the specified entities only.
    var IgnoreEntities<public><native>: []entity = external {}

    @experimental
    @replicated("")
    @editable
    # Collision will ignore the specified entities and all their descendants. If
    # an entity is in both arrays, then this one takes precedence as being in
    # IgnoreEntities doesn't specifically exclude an entity's descendants from
    # being included, it just doesn't add them'.
    var IgnoreEntitiesAndDescendants<public><native>: []entity = external {}

    @experimental
    @replicated("")
    @editable
    # Global-space offset from the target to the line trace's end..
    var SafeLocationOffset<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}
  }

  # A collision sphere.
  collision_sphere<public><native> := class(collision_element) {
    # The radius of the sphere
    var Radius<public>: float = external {}
  }

  # Collision Volumes represent the collision shapes of meshes. They can be
  # detected by Overlap and Sweep queries and generate collisions in the
  # physics simulation.
  collision_volume<public><native> := class<abstract> {
    # Get the transform of this volume in the space of its owner (usually a
    # component on an entity)
    GetLocalTransform<public>()<transacts>: (/Verse.org/SpatialMath:)transform = external {}

    # Set the transform of this volume in the space of its owner (usually a
    # component on an entity)
    SetLocalTransform<public>(NewLocalTransform: (/Verse.org/SpatialMath:)transform)<transacts>: void = external {}

    # Enable/disable collision on this volume.
    var Collidable<public>: logic = external {}

    # Enable/disable spatial queries against this volume.
    var Queryable<public>: logic = external {}
  }

  collision_volume_internal<epic_internal><native> := class<epic_internal><concrete>(collision_element) {}

  @available { MinUploadedAtFNVersion := 4100 }
  collision_volume_pair<epic_internal><native> := struct<epic_internal> {
    SourceComponent<public><native>: component

    SourceVolume<public><native>: collision_element

    TargetComponent<public><native>: component

    TargetVolume<public><native>: collision_element
  }

  @available { MinUploadedAtFNVersion := 4000 }
  common_rarity<public> := class<allocates>(rarity) {}

  # Base class for authoring logic and data in the SceneGraph. Using components
  # you can author re-usable building blocks of logic and data which can then be
  # added to entities in the scene.
  #
  # Components are a very low level building block which can be used in
  # many ways.
  # For example:
  #   * Exposing engine level concepts like mesh or sound
  #   * Adding gameplay capabilities like damage or interaction
  #   * Storing an inventory for a character in the game
  #
  # As components are generic there is no specific way that they must be used.
  # It is up to the needs of your experience if you use one big game component
  # or if you break up logic into many small components.
  #
  # Classes deriving from component must also specify `<final_super>` to be
  # added to entities. This ensures the class will always derive directly
  # from `component`.
  # Further subclassing of the initial derived component is allowed and does not
  # require specifying `<final_super>` on the derived classes.
  #
  # Only one instance of a component from each subclass group can be added to an
  # entity at a time. For example, given this group of components, only one
  # light_component can exist on a single entity. To create multiple lights you
  # should use multiple entities.
  #
  #   light_component             := class<final_super>(component){}
  #   capsule_light_component     := class<final>(light_component){}
  #   directional_light_component := class<final>(light_component){}
  #   spot_light_component        := class<final>(light_component){}
  #   sphere_light_component      := class<final>(light_component){}
  #   rect_light_component        := class<final>(light_component){}
  #
  # ==============================================================================
  # Component Lifetime
  #
  #   Components move through a series of lifetime functions as they are added
  #   to entities, added to the scene, and begin running in the simulation.
  #   Components should override these methods to perform setup and run
  #   their simulation.
  #
  #   As a component shuts down it will then move through shutdown version of
  #   these functions, giving users the opportunity to clean up any retained
  #   state on the component before it is disposed
  # .
  #   Lifetime Methods:
  #      OnAddedToScene
  #        OnBeginSimulation -> OnSimulate<suspends>
  #        OnEndSimulation
  #      OnRemovingFromScene
  # ==============================================================================
  component<public><native> := class<abstract><unique><castable><final_super_base>(diagnosable) {
    @allow_self_reference
    @experimental_always_overridden
    @predicts_extern
    # The parent entity of this component.
    #   * Components must have a parent entity pointer provided when
    #     being constructed.
    #   * Components cannot be moved between parents.
    Entity<public><native><predicts>: entity

    GetDiagnostic<override><native>()<reads>: diagnostic

    # Succeeds if the component is currently in the scene.
    #   * After `OnAddedToScene` is called this call succeeds.
    #   * After `OnRemovingFromScene` is called this call fails.
    IsInScene<public><final><native>()<decides><reads><predicts>: void

    # Succeeds if the component is currently initialized with its parent entity.
    #   * After `OnInitialized` is called this call succeeds.
    #   * After `OnUninitializing` is called this call fails.
    IsInitialized<epic_internal><final><native>()<decides><reads>: void

    # Succeeds if the component is currently simulating.
    #   * After `OnBeginSimulation` is called this call succeeds.
    #   * After `OnEndSimulation` is called this call fails.
    IsSimulating<public><final><native>()<decides><reads>: void

    # Called when the component is added to the scene by parenting it under the
    # simulation entity or another entity already in the scene.
    #   * Querying for components in the scene is valid after this
    #     phase completes.
    OnAddedToScene<protected><native><native_callable>(): void

    OnAddedToSceneInternal<epic_internal><native><native_callable>(): void

    # Called when the component begins simulating within the scene.
    #   * Use this to set up TickEvent callbacks or other setup that must be
    #     guaranteed to complete immediately.
    #   * `OnAddedToScene` is guaranteed to run before `OnBeginSimulation`.
    OnBeginSimulation<protected><native><native_callable>(): void

    OnBeginSimulationInternal<epic_internal><native><native_callable>(): void

    # Called when the component ends simulation within the scene.
    #   * Simulation ends on a component when the experience resets, the parent
    #     entity is removed from the scene.
    #   * Cached TickEvents cancelables should be canceled in `OnEndSimulation`.
    #   * `OnSimulate` task will be canceled before `OnEndSimulation` is called.
    #   * `OnEndSimulation` is only called on components that have already had
    #     `OnBeginSimulation` called.
    OnEndSimulation<protected><native><native_callable>(): void

    OnEndSimulationInternal<epic_internal><native><native_callable>(): void

    # Called when the component is added to an entity
    # using `entity.AddComponents`.
    #   * Components can check for dependent sibling components at this stage
    #     through `entity.GetComponents`.
    #   * Components can add additional components at this stage
    #     using `entity.AddComponents`
    OnInitialized<epic_internal><native><native_callable>(): void

    OnInitializedInternal<epic_internal><native><native_callable>(): void

    @available { MinUploadedAtFNVersion := 4000 }
    # Respond to a scene event. Return true to consume the event and halt
    # propagation to the next entity.
    OnReceive<protected><native_callable>(SceneEvent: scene_event): logic = external {}

    # Called when the component is about to be removed from the scene.
    #   * Components are removed from a scene when the parent entity is removed
    #     from the scene.
    #   * `OnRemovingFromScene` is only called on components that have already
    #     had `OnAddedToScene` called.
    OnRemovingFromScene<protected><native><native_callable>(): void

    OnRemovingFromSceneInternal<epic_internal><native><native_callable>(): void

    # Called when the component begins simulating within the scene.
    #   * Use this to add asynchronous/suspends update logic for a component.
    #   * `OnBeginSimulation` is guaranteed to run before `OnSimulate`.
    #   * `OnSimulate` will be cancelled before `OnEndSimulation`
    OnSimulate<protected><native_callable>()<suspends>: void = external {}

    # Called when the component is about to be removed from the parent entity.
    #   * `OnUninitializing` is only called on components that have already had
    #     `OnInitialized` called.
    OnUninitializing<epic_internal><native><native_callable>(): void

    OnUninitializingInternal<epic_internal><native><native_callable>(): void

    # Removes the component from the entity.
    #   * Removed components are removed from the scene and can only be added
    #     back to the same entity.
    #   * Flows through `OnEndSimulation`-> `OnRemovingFromScene`.
    RemoveFromEntity<public><final><native>(): void

    # Send a scene event to this component, invoking OnReceive.  Returns true if
    # any participant consumed the event.
    SendDown<public><final><native><native_callable>(SceneEvent: scene_event): logic

    # Set callbacks to `TickEvents.PrePhysics` and `TickEvents.PostPhysics` to
    # receive per-frame updates before and after physics is updated on
    # your object.
    var<private> TickEvents<protected>: tick_events = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Refers to a component of type `t` without granting access to it.
  component_handle<public>(t: subtype(component)) := class<epic_internal><computes>(entity_handle) {
    Component<epic_internal>: ?t = external {}

    # Returns the component this handle refers to. Fails if it is unset or
    # not accessible.
    GetComponent<public>()<decides><reads>: t = external {}

    (/Verse.org/SceneGraph/component_handle:)SceneGraph_component_handle_Variance<private>(): tuple(t, t) = external {}
  }

  component_query_iterator_interface<epic_internal><native> := interface<epic_internal> {
    NextValue<public><native_callable>()<transacts><decides>: component
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  contact_point<public><native> := struct<epic_internal> {
    ContactDepth<public><native>: float = external {}

    ContactImpulse<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    ContactNormal<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    ContactPosition<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}
  }

  # Internal component used to flag an entity as the source of a Content Scope
  content_scope_component<epic_internal><native> := class<final><final_super>(component) {}

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # A value interpolator that uses a spring-mass system to converge towards the
  # target value.
  critical_damper_camera_value_interpolation_settings<epic_internal><native> := class<concrete>(
    camera_value_interpolation_settings
  ) {
    @experimental
    @replicated("")
    # The damping factor of the spring-mass system.
    DampingFactor<public><native>: float = external {}
  }

  @experimental
  damageable_component<epic_internal><native> := class<final_super>(component) {
    @experimental
    Damage<public><native>(Amount: float): void

    @experimental
    DamagedEvent<public><final><native>: listenable(float) = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # Camera modifier that smooths the camera's rotation using a critically damped
  # spring. Each axis is damped independently, so a camera can ease into a new
  # yaw while pitching immediately. A damping factor of zero leaves that
  # axis undamped.
  dampen_rotation_camera_modifier<epic_internal><native> := class<concrete>(camera_modifier) {
    @experimental
    @replicated("")
    @editable
    # Damping factor for the camera pitch.
    var PitchDampingFactor<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # Damping factor for the camera roll.
    var RollDampingFactor<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # Damping factor for the camera yaw.
    var YawDampingFactor<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # Camera modifier that smooths the camera's movement using a critically damped
  # spring. Each axis is damped independently, so a camera can lag behind
  # vertically while tracking laterally without delay. A damping factor of zero
  # leaves that axis undamped.
  dampen_translation_camera_modifier<epic_internal><native> := class<concrete>(camera_modifier) {
    @experimental
    @replicated("")
    @editable
    # The space the damping axes are measured in.
    DampenSpace<public><native>: camera_offset_space = external {}

    @experimental
    @replicated("")
    @editable
    # Damping factor for camera movement along the Forward axis.
    var ForwardDampingFactor<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # Damping factor for camera movement along the Left axis.
    var LeftDampingFactor<public><native>: float = external {}

    @experimental
    @replicated("")
    @editable
    # Damping factor for camera movement along the Up axis.
    var UpDampingFactor<public><native>: float = external {}
  }

  # Used to place a decal in the scene.
  decal_component<epic_internal><native> := class<final_super>(component, property_changed_interface) {
    Material<epic_internal><native>: material = external {}

    OnAddedToSceneInternal<native><override>(): void

    OnInitializedInternal<native><override>(): void

    OnPropertyChangedFromVerse<native><override>(PropertyName: string)<transacts>: void

    OnRemovingFromSceneInternal<native><override>(): void

    OnUninitializingInternal<native><override>(): void
  }

  # Detail level tier required for a `mesh_component` to be rendered. Mirrors
  # UE's `EDetailMode` so the ordinals line up with the `r.DetailMode`
  # scalability CVar (Low=0, Medium=1, High=2, Epic=3).
  detail_mode<epic_internal><native> := enum {
    # Rendered only when `r.DetailMode` is 3. Equivalent to UE's `DM_Epic`.
    Epic

    # Rendered when `r.DetailMode` is at least 2. Equivalent to UE's `DM_High`.
    High

    # Always rendered. Equivalent to UE's `DM_Low`.
    Low

    # Rendered when `r.DetailMode` is at least 1. Equivalent to
    # UE's `DM_Medium`.
    Medium
  }

  # A `directional_light_component` simulates light that is being emitted from a
  # source that is infinitely far away. This means that all shadows cast by this
  # light will be parallel, making this the ideal choice for
  # simulating sunlight.
  directional_light_component<public><native> := class<final>(light_component) {
    @editable_slider(float) { EpicOnly := true; MinValue := option { 0.000000 }; MaxValue := option { 1.000000 } }
    @category("Epic Internal")
    # Controls the size of the fade out region at the far extent of the dynamic
    # shadow's influence
    CascadeDistanceFadeoutFraction<epic_internal><native>: float = external {}

    @editable_slider(float) { EpicOnly := true; MinValue := option { 1.000000 }; MaxValue := option { 4.000000 } }
    @category("Epic Internal")
    # Controls whether the cascades are distributed closer to the camera (larger
    # exponent) or further from the camera (smaller exponent)
    CascadeDistributionExponent<epic_internal><native>: float = external {}

    @editable_slider(float) { EpicOnly := true; MinValue := option { 0.000000 }; MaxValue := option { 0.300000 } }
    @category("Epic Internal")
    # Proportion of the fade region between cascades
    CascadeTransitionFraction<epic_internal><native>: float = external {}

    @editable { EpicOnly := true }
    @category("Epic Internal")
    # How far, in centimeters, cascaded shadow map dynamic shadows will cover,
    # measured in units from the camera. A value of 0 disables the
    # dynamic shadow
    DynamicShadowDistance<epic_internal><native>: float = external {}

    @editable { EpicOnly := true }
    @category("Epic Internal")
    # Distance at which the far shadow cascade should end
    EnableLightShaftOcclusion<epic_internal><native>: logic = external {}

    @editable_slider(int) { EpicOnly := true; MinValue := option { 0 }; MaxValue := option { 4 } }
    @category("Epic Internal")
    # The number of cascades between DynamicShadowDistance and FarShadowDistance
    # that are covered by Far Shadow Cascades, or zero to disable far
    # shadow cascades
    FarShadowCascadeCount<epic_internal><native>: int = external {}

    @editable { EpicOnly := true }
    @category("Epic Internal")
    # Distance, in centimeters, at which the far shadow cascade should end
    FarShadowDistance<epic_internal><native>: float = external {}

    @editable_slider(int) { EpicOnly := true; MinValue := option { 0 }; MaxValue := option { 4 } }
    @category("Epic Internal")
    # Number of cascades to split the view frustum into for the whole scene
    # dynamic shadow
    NumDynamicShadowCascades<epic_internal><native>: int = external {}

    @editable { EpicOnly := true }
    @category("Epic Internal")
    # Everything closer to the camera than this distance, measured in
    # centimeters, will occlude light shafts
    OcclusionDepthRange<epic_internal><native>: float = external {}

    @editable { EpicOnly := true }
    @category("Epic Internal")
    # Controls how dark the occlusion masking is
    OcclusionMaskDarkness<epic_internal><native>: float = external {}

    OnAddedToSceneInternal<native><override>(): void

    # Intensity of the light hitting the surface. In Lux (Lumen per
    # square meter).
    var Illuminance<public>: float = external {}

    # Angle subtended by light source in degrees (also known as angular
    # diameter). Defaults to 0.5357 which is the angle for our sun.
    var SourceAngleDegrees<public>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # Camera modifier that frames a target by moving along a sideways rail
  # (left/right relative to the camera transform) and optionally also up
  # and down..
  dolly_framing_camera_modifier<epic_internal><native> := class<concrete>(base_framing_camera_modifier) {
    @experimental
    @replicated("")
    @editable
    # Whether the dolly can move horizontally.
    CanMoveHorizontally<public><native>: logic = external {}

    @experimental
    @replicated("")
    @editable
    # Whether the dolly can move vertically.
    CanMoveVertically<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  #  Double infinite impulse response filter interpolator.
  double_iir_camera_value_interpolation_settings<epic_internal><native> := class<concrete>(
    camera_value_interpolation_settings
  ) {
    @experimental
    @replicated("")
    # The intermediate speed of interpolation.
    IntermediateSpeed<public><native>: float = external {}

    @experimental
    @replicated("")
    # The primary speed of interpolation.
    PrimarySpeed<public><native>: float = external {}

    @experimental
    @replicated("")
    # Whether to use fixed-step evaluation.
    ShouldUseFixedStep<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  # Interface used to trigger easing behaviors
  easeable<public> := interface<epic_internal>(cancelable) {
    # Trigger an ease-in.
    # Triggering an ease-in again when already easing-in or when fully eased-in
    # has no effect unless a different target weight is specified.
    (/Verse.org/SceneGraph/easeable:)EaseIn<epic_internal>()<transacts>: void

    # Trigger an ease-in providing a new ease-in window, overriding any
    # previously provided window.
    # Triggering an ease-in again when already easing-in or when fully eased-in
    # has no effect unless a different target weight is specified.
    (/Verse.org/SceneGraph/easeable:)EaseIn<epic_internal>(EaseInWindow: easing_window)<transacts>: void

    # Event that gets called when an ease in is started.
    EaseInEvent<epic_internal>: listenable(tuple())

    # Trigger an ease-out.
    # Triggering an ease-out again when already easing-out, or when fully
    # eased-out has no effect
    (/Verse.org/SceneGraph/easeable:)EaseOut<public>()<transacts>: void

    # Trigger an ease-out. If an easing_window is provided here, then it will
    # override any previously provided window.
    # Triggering an ease-out again when already easing-out, or when fully
    # eased-out has no effect
    (/Verse.org/SceneGraph/easeable:)EaseOut<public>(EaseOutWindow: easing_window)<transacts>: void

    # Event that gets called when an ease out starts.
    EaseOutEvent<epic_internal>: listenable(tuple())

    # Event that gets called when an ease in is finished.
    PostEaseInEvent<epic_internal>: listenable(tuple())

    # Event that gets called when an ease out finishes.
    PostEaseOutEvent<epic_internal>: listenable(tuple())
  }

  @available { MinUploadedAtFNVersion := 4200 }
  @experimental
  easeout_impl_internal<epic_internal> := class<epic_internal> {
    EasingModifier<epic_internal>: easing_modifier(skeleton)
  }

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  # Modifier that eases in and out based around a duration, with timing based on
  # a clock.
  # The internal timeline begins when the modifier is eased-in and ends either:
  # - When a timer of finite length expires.
  # - When the modifier is removed from the stack via cancelable.Cancel().
  # - When the modifier is eased out by calling EaseOut and the ease-out
  #   window completes.
  # Target weight transitions from 0.0 to 1.0 over the duration of the ease-in
  # window, then transitions from 1.0 to 0.0 over the duration of the easing
  # away window.
  # If the ease in/out windows overlap when applied relative to the target
  # modifier's timeline, then the weight is the product of each window’s weight.
  # The easing out window is applied when either the internal timeline reaches
  # the window, or the modifier is cancelled on the stack, whichever
  # occurs earlier.
  easing_modifier<epic_internal><native>(t: type) := class<epic_internal><final>(
    easing_modifier_base,
    modifier(t),
    easeable
  ) {
    Cancel<override>()<transacts>: void = external {}

    # Trigger an ease-in providing a new ease-in window, overriding any
    # previously provided window.
    # Triggering an ease-in again when already easing-in or when fully eased-in
    # has no effect unless a different target weight is specified.
    (/Verse.org/SceneGraph/easeable:)EaseIn<native><override>((local:)EaseInWindow: easing_window)<transacts>: void

    # Trigger an ease-in.
    # Triggering an ease-in again when already easing-in or when fully eased-in
    # has no effect unless a different target weight is specified.
    (/Verse.org/SceneGraph/easeable:)EaseIn<native><override>()<transacts>: void

    # Event that gets called when an ease in is started.
    EaseInEvent<native><override>: listenable(tuple()) = external {}

    # Easing to apply when easing in (i.e. 'towards' the target).
    EaseInWindow<epic_internal><native>: easing_window = external {}

    # Trigger an ease-out. If an easing_window is provided here, then it will
    # override any previously provided window.
    # Triggering an ease-out again when already easing-out, or when fully
    # eased-out has no effect
    (/Verse.org/SceneGraph/easeable:)EaseOut<native><override>((local:)EaseOutWindow: easing_window)<transacts>: void

    # Trigger an ease-out.
    # Triggering an ease-out again when already easing-out, or when fully
    # eased-out has no effect
    (/Verse.org/SceneGraph/easeable:)EaseOut<native><override>()<transacts>: void

    # Event that gets called when an ease out starts.
    EaseOutEvent<native><override>: listenable(tuple()) = external {}

    # Easing to apply when easing out (i.e. 'away from' the target).
    EaseOutWindow<epic_internal><native>: easing_window = external {}

    Evaluate<native><override>(InValue: t)<reads>: t

    # Event that gets called when an ease in is finished.
    PostEaseInEvent<native><override>: listenable(tuple()) = external {}

    # Event that gets called when an ease out finishes.
    PostEaseOutEvent<native><override>: listenable(tuple()) = external {}

    (/Verse.org/SceneGraph/easing_modifier:)SceneGraph_easing_modifier_Variance<private>(
      : t,
      : t
    ): tuple(t, t) = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    (/Verse.org/SceneGraph/easing_modifier:)SceneGraph_easing_modifier_Variance_Inherited<private>(
      : t,
      : t
    ): tuple(t, t) = external {}

    @editable
    @replicated("RepNotify")
    # Target to transition into or out from
    Target<epic_internal><native>: modifier(t)
  }

  @import_as("/Script/EntityModifiers.UEntityEasingModifierBase")
  easing_modifier_base<epic_internal><native> := class<epic_internal> {}

  using { /Verse.org/Native }
  using { /Verse.org/Simulation }
  using { /Verse.org/Temporary/EpicGamesRestricted/Network }
  # Verse path: /Verse.org/SceneGraph
  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  # An easing function combined with a relative time window
  easing_window<public><native> := struct<concrete> {
    @editable
    # Duration of the easing window in seconds
    Duration<native>: float = external {}

    # Easing function to apply
    (/Verse.org/SceneGraph/easing_window:)Easing<native>: type { _(: float)<reads>: float } = external {}

    @editable
    # Offset of the easing window in seconds
    # The offset allows the window to be moved later or earlier relative to the
    # easing modifier’s internal timeline.
    # For example, moving the ease-in window later (ie +Offset) would cause the
    # blend to happen later - ie delay it.
    # For -ve offsets to ease-in and +ve offsets to ease-out, this has the
    # effect of allowing ‘frozen’ states of targets to be observed (for
    # time-varying targets).
    Offset<native>: float = external {}
  }

  # Entities are the base object in the SceneGraph.
  #   * Objects in experiences are constructed of one or more entities.
  #   * Entities are hierarchical. You can query your parent using `GetParent`
  #     and add child entities using `AddEntities`.
  #   * Behavior is added to entities
  #     through `component`s. You can add new components using `AddComponents`.
  #   * The structure and content of entities is dynamic and be changed at any
  #     time through your experience
  # .
  # ==============================================================================
  # Deriving from entity
  #
  #   In the SceneGraph system a class that derives from `entity` is also known
  #   as a prefab. Prefabs are useful when you want to spawn/re-use a collection
  #   of entities and components many times within your game. Primarily prefabs
  #   are authored through the editor, with their Verse classes generated as
  #   part of the build into the projects
  #   Assets.digest.verse file.
  #
  #   While you can create base prefabs for common game object types like a
  #   vehicle or character, we highly recommended that you do not add code
  #   directly to the entity class, and instead keep logic in components.
  #   Keeping logic and data in components allows you to restructure your
  #   prefabs throughout production of your experience, without needing to
  #   massively refactor your class structure.
  entity<public><native> := class<concrete><unique><transacts><castable>(
    diagnosable,
    has_tags,
    @available { MinUploadedAtFNVersion := 4400 }
    origin
  ) {
    # Adds the provided components to the entity.
    #   * A component should only be added to the entity it was constructed
    #     with. Adding it to a different entity is not supported and should not
    #     be relied upon.
    #   * If a component is not allowed to be added to this entity it
    #     is skipped.
    #   Note: When called during the AddedToScene or BeginSimulation phase, it
    #         will make sure the added component has achieved the
    #         corresponding phase.
    #   * Components are added following these rules:
    #       1. All components are added to the entity child list.
    #       2. All components have `OnAddedToScene` called (if this entity is in
    #          the scene).
    #       3. All components have `OnBeginSimulation` called (if this entity
    #          is simulating).
    AddComponents<public><final><native>(Components: []component): void

    # Adds the provided entities as children of this entity.
    #   * If child entity already has a parent, removes the entity from its
    #     current parent and adds it to the new one.
    #   * Added child entities will move through their lifetime methods until
    #     they match the state of the new parent.
    AddEntities<public><final><native>(NewChildEntities: []entity): void

    # Adds a `tag` instance to this entity. Returns a `tag_key` that is uniquely
    # associated with the added instance.
    AddTag<final><override><native>(Tag: tag)<transacts>: tag_key

    # Fails if at least one type in `tag_types` cannot be found in this
    # container, succeeds otherwise. Note that this means that if `tag_types` is
    # empty this call succeeds.
    ContainsAllTags<final><override><native>(tag_types: []castable_subtype(tag))<decides><reads>: void

    # Succeeds if at least of the types in `tag_types` is found in this
    # container, fails otherwise. Note that this means that if `tag_types` is
    # empty this call fails.
    ContainsAnyTag<final><override><native>(tag_types: []castable_subtype(tag))<decides><reads>: void

    # Succeeds if at least one tag of type `tag_type` is found in this
    # container, fails otherwise.
    ContainsTag<final><override><native>(tag_type: castable_subtype(tag))<decides><reads>: void

    # Succeeds and returns the child component of type `component_type` if it
    # exists and is accessible from the calling context.
    #   Note: When called during the AddedToScene or BeginSimulation phase, it
    #         will make sure the returned component has achieved the
    #         corresponding phase.
    #   Fails if no component of `component_type` exists or can be accessed.
    GetComponent<public><final><native>(
      component_type: castable_subtype(component)
    )<decides><reads><predicts>: component_type

    # Returns the child components belonging to this entity which are accessible
    # from the calling context.
    GetComponents<public><final><native>()<reads><predicts>: []component

    GetDiagnostic<override><native>()<reads>: diagnostic

    # Returns the child entities belonging to this entity which are accessible
    # from the calling context.
    #   * This method only gets the direct entity children. To query multiple
    #     levels down the entity structure use the Find* query methods instead.
    GetEntities<public><final><native>()<reads>: []entity

    # Returns the parent entity of this entity.
    #   * The parent entity controls the lifetime of its child entities and
    #     components. When an entity is removed from the scene, all its child
    #     entities and components will be removed as well.
    #   * Method fails if there is currently no parent entity.
    GetParent<public><final><native>()<decides><reads>: entity

    @available { MinUploadedAtFNVersion := 4400 }
    # Returns the global transform of this entity so that it can be used
    # directly as the origin of another entity. See `transform_component`.
    GetTransform<override>()<transacts>: (/Verse.org/SpatialMath:)transform = external {}

    # Removes all tag instances of type `tag_type`, succeeds if at least one
    # instance was removed, fails otherwise.
    RemoveAllTags<final><override><native>(tag_type: castable_subtype(tag))<transacts><decides>: void

    # Removes all tag instances that are not of type `tag_type`, succeeds if at
    # least one instance was removed, fails otherwise.
    RemoveAllTagsExcept<final><override><native>(tag_type: castable_subtype(tag))<transacts><decides>: void

    # Removes all tag instances that are not of any of the types in `tag_types`,
    # succeeds if at least one instance was removed, fails otherwise.
    RemoveAllTagsExcept<final><override><native>(tag_types: []castable_subtype(tag))<transacts><decides>: void

    # Removes this entity from its parent. This is used to remove entities from
    # the scene.
    #   * Components on this entity and its children will run through
    #     `OnEndSimulation` -> `OnRemovingFromScene`.
    #   * Entity can be added back later by using `NewParent.AddEntities`.
    RemoveFromParent<public><final><native>(): void

    # Removes the tag instance associated with the `tag_key`, succeeds if an
    # instance was removed, fails otherwise.
    RemoveTag<final><override><native>(Key: tag_key)<transacts><decides>: void

    # Send a scene event to this entity and then down the hierarchy. First,
    # SendDown/OnReceive will be invoked on each component on this entity. Next,
    # SendDown will be invoked on each child entity.  Consuming the event at any
    # point will halt propagation. Returns true if any participant consumed
    # the event.
    SendDown<public><final><native><native_callable>(SceneEvent: scene_event): logic

    # Send a scene event to this entity and then up the hierarchy. First,
    # SendDown/OnReceive will be invoked on each component on this entity. Next,
    # SendUp will be invoked on this entity's parent. Consuming the event at any
    # point will halt propagation. Returns true if any participant consumed
    # the event.
    SendUp<public><final><native><native_callable>(SceneEvent: scene_event): logic
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Refers to an entity without granting access to it.
  entity_handle<public> := class<epic_internal><computes> {
    Entity<epic_internal>: ?entity = external {}

    # Returns the entity this handle refers to. Fails if the entity is
    # not accessible.
    GetEntity<public>()<decides><reads>: entity = external {}
  }

  # class to provide alternative origin to the 'transform_component' as
  # an entity
  entity_origin<public><native> := class<final>(origin, origin_proxy) {
    @editable
    @replicated("RepNotify")
    Entity<public><native>: entity

    GetTransform<override>()<transacts>: (/Verse.org/SpatialMath:)transform = external {}

    OnRep_Entity<epic_internal><native>(): void
  }

  # Internal class for entity based origin replication
  entity_origin_proxy<epic_internal><native> := class<final>(origin, origin_proxy) {
    @replicated("RepNotify")
    Entity<epic_internal><native>: entity

    GetTransform<override>()<transacts>: (/Verse.org/SpatialMath:)transform = external {}

    OnRep_Entity<epic_internal><native>(): void
  }

  @predicts_compatible
  # Reference type to editor defined prefab. Only generated digest code should
  # reference this type.
  entity_prefab<public><native> := class<epic_internal><computes>(asset) {}

  entity_query_iterator<epic_internal><native> := class<epic_internal>(entity_query_iterator_interface) {
    NextValue<native><override>()<transacts><decides>: entity
  }

  entity_query_iterator_interface<epic_internal><native> := interface<epic_internal> {
    NextValue<public><native_callable>()<transacts><decides>: entity
  }

  @hide_in_editor
  entity_registry_component<epic_internal><native> := class<epic_internal><final_super>(component) {}

  # Entity client streaming modes
  entity_streaming_policy<public><native> := enum {
    # Entity will be non-spatially loaded.
    NonSpatial

    # Entity will be always loaded.
    Persistent

    # Entity will be spatially loaded.
    Spatial
  }

  @available { MinUploadedAtFNVersion := 4000 }
  epic_rarity<public> := class<allocates>(rare_rarity) {
    Color<override>: color = external {}
  }

  # Used to subscribe a callback or await an event based callback.
  execution_event<epic_internal><native> := class<epic_internal>(listenable(tuple())) {
    # Suspends the current task until resumed by a matching call
    # to `signalable.Signal`.
    Await<native><override>()<suspends>: tuple()

    # Subscribe a callback function to this event.
    Subscribe<native><override>(Callback: type { _(): void })<transacts>: cancelable
  }

  @predicts_compatible
  # Users to subscribe to, or await on, a DeltaTime based callback from one of
  # the phases in a component's `TickEvents` object.
  execution_listenable<public><native> := class<epic_internal>(listenable(float)) {
    # Suspends the current task until resumed by a matching call to
    # `signalable.Signal`. Returns the event `payload`.
    Await<native><override>()<suspends>: float

    # Subscribe a callback function to this TickEvent phase. The input parameter
    # to your function (DeltaTime) is the time that has passed between the last
    # update and the current update.
    Subscribe<native><override>(Callback: type { _(: float): void })<transacts>: cancelable
  }

  # Verse path: /Verse.org/SceneGraph
  execution_subscription<epic_internal><native> := class(cancelable) {
    Cancel<native><override>()<transacts>: void

    RunAfter<epic_internal><native>(__dupe___unnamed_parameter_0: execution_subscription): void

    RunBefore<epic_internal><native>(__dupe___unnamed_parameter_0: execution_subscription): void
  }

  @available { MinUploadedAtFNVersion := 4000 }
  exotic_rarity<epic_internal> := class<allocates>(mythic_rarity) {
    Color<override>: color = external {}
  }

  @experimental
  @replicatable
  # A range with a minimum and maximum value. For a value to fall inside of this
  # range, the min value must be less than or equal to the max value.
  float_range<public><native> := struct<concrete> {
    @editable
    Maximum<public><native>: float = external {}

    Minimum<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  has_collision<epic_internal><native> := interface<epic_internal>(has_mesh_part_support) {
    @available { MinUploadedAtFNVersion := 4300 }
    @experimental
    GetBeginCollisionEvent<epic_internal><final><native_callable>(): listenable(generator(collision_hit)) = external {}

    @experimental
    GetBeginOverlapEvent<epic_internal><final><native_callable>(): listenable(generator(overlap_hit)) = external {}

    # True if any associated physics objects are physically collidable
    GetCollidable<epic_internal><final><native_callable>()<reads>: logic = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    @deprecated
    @experimental
    GetCollisionEnteredEvent<epic_internal><final><native_callable>(): listenable(generator(
      collision_hit
    )) = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    @experimental
    GetCollisionEvent<epic_internal><final><native_callable>(): listenable(generator(collision_hit)) = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    @deprecated
    @experimental
    GetCollisionExitedEvent<epic_internal><final><native_callable>(): listenable(generator(collision_hit)) = external {}

    GetCollisionMaterial<epic_internal><final><native_callable>()<reads>: collision_material = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    @experimental
    GetEndCollisionEvent<epic_internal><final><native_callable>(): listenable(generator(collision_hit)) = external {}

    @experimental
    GetEndOverlapEvent<epic_internal><final><native_callable>(): listenable(generator(overlap_hit)) = external {}

    @deprecated
    @experimental
    GetOverlapEnteredEvent<epic_internal><final><native_callable>(): listenable(generator(overlap_hit)) = external {}

    @deprecated
    @experimental
    GetOverlapExitedEvent<epic_internal><final><native_callable>(): listenable(generator(overlap_hit)) = external {}

    # Set the physics collidability for all associated physics objects
    SetCollidable<epic_internal><final><native_callable>(In: logic): void = external {}

    SetCollisionMaterial<epic_internal><final><native_callable>(In: collision_material): void = external {}
  }

  @available { MinUploadedAtFNVersion := 4100 }
  has_collision_impl<epic_internal><native> := class<epic_internal><final> {
    @experimental
    @available { MinUploadedAtFNVersion := 4300 }
    CollisionEnteredEventImpl<epic_internal><final><native>: listenable(generator(collision_hit)) = external {}

    @experimental
    @available { MinUploadedAtFNVersion := 4300 }
    CollisionEnteredEventProxy<epic_internal><final>: listenable(generator(collision_hit)) = external {}

    @experimental
    @available { MinUploadedAtFNVersion := 4300 }
    CollisionEventImpl<epic_internal><final><native>: listenable(generator(collision_hit)) = external {}

    @experimental
    @available { MinUploadedAtFNVersion := 4300 }
    CollisionEventProxy<epic_internal><final>: listenable(generator(collision_hit)) = external {}

    @experimental
    @available { MinUploadedAtFNVersion := 4300 }
    CollisionExitedEventImpl<epic_internal><final><native>: listenable(generator(collision_hit)) = external {}

    @experimental
    @available { MinUploadedAtFNVersion := 4300 }
    CollisionExitedEventProxy<epic_internal><final>: listenable(generator(collision_hit)) = external {}

    GetCollidableImpl<epic_internal><native>()<reads>: logic

    GetCollisionMaterialImpl<epic_internal><native>()<reads>: collision_material

    @experimental
    OverlapEnteredEventImpl<epic_internal><final><native>: listenable(generator(overlap_hit)) = external {}

    @experimental
    OverlapEnteredEventProxy<epic_internal><final>: listenable(generator(overlap_hit)) = external {}

    @experimental
    OverlapExitedEventImpl<epic_internal><final><native>: listenable(generator(overlap_hit)) = external {}

    @experimental
    OverlapExitedEventProxy<epic_internal><final>: listenable(generator(overlap_hit)) = external {}

    SetCollidableImpl<epic_internal><native>(In: logic): void

    SetCollisionMaterialImpl<epic_internal><native>(In: collision_material): void
  }

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  has_dynamics<epic_internal><native> := interface<epic_internal>(has_mesh_part_support) {
    ApplyAngularImpulse<epic_internal><final><native_callable>(
      AngularImpulse: (/Verse.org/SpatialMath:)vector3
    ): void = external {}

    ApplyForce<epic_internal><final><native_callable>(Force: (/Verse.org/SpatialMath:)vector3): void = external {}

    ApplyLinearImpulse<epic_internal><final><native_callable>(
      LinearImpulse: (/Verse.org/SpatialMath:)vector3
    ): void = external {}

    ApplyTorque<epic_internal><final><native_callable>(Torque: (/Verse.org/SpatialMath:)vector3): void = external {}

    GetAngularVelocity<epic_internal><final><native_callable>(): (/Verse.org/SpatialMath:)vector3 = external {}

    # By default, true if any associated physics objects are
    # physically simulated
    GetDynamic<epic_internal><final><native_callable>()<reads>: logic = external {}

    GetLinearVelocity<epic_internal><final><native_callable>(): (/Verse.org/SpatialMath:)vector3 = external {}

    GetMass<epic_internal><final><native_callable>(): float = external {}

    SetAngularVelocity<epic_internal><final><native_callable>(
      AngularVelocity: (/Verse.org/SpatialMath:)vector3
    ): void = external {}

    # By default, set the dynamic state for all associated physics objects
    SetDynamic<epic_internal><final><native_callable>(In: logic): void = external {}

    SetLinearVelocity<epic_internal><final><native_callable>(
      LinearVelocity: (/Verse.org/SpatialMath:)vector3
    ): void = external {}
  }

  @available { MinUploadedAtFNVersion := 4100 }
  has_dynamics_impl<epic_internal><native> := class<epic_internal><final> {
    ApplyAngularImpulseImpl<epic_internal><native>(AngularImpulse: (/Verse.org/SpatialMath:)vector3): void

    ApplyForceImpl<epic_internal><native>(Force: (/Verse.org/SpatialMath:)vector3): void

    ApplyLinearImpulseImpl<epic_internal><native>(LinearImpulse: (/Verse.org/SpatialMath:)vector3): void

    ApplyTorqueImpl<epic_internal><native>(Torque: (/Verse.org/SpatialMath:)vector3): void

    GetAngularVelocityImpl<epic_internal><native>(): (/Verse.org/SpatialMath:)vector3

    GetDynamicImpl<epic_internal><native>()<reads>: logic

    GetLinearVelocityImpl<epic_internal><native>(): (/Verse.org/SpatialMath:)vector3

    GetMassImpl<epic_internal><native>(): float

    SetAngularVelocityImpl<epic_internal><native>(AngularVelocity: (/Verse.org/SpatialMath:)vector3): void

    SetDynamicImpl<epic_internal><native>(In: logic): void

    SetLinearVelocityImpl<epic_internal><native>(LinearVelocity: (/Verse.org/SpatialMath:)vector3): void
  }

  # Merge Rules Interface. Implemented by components that want to participate in
  # entity mergeability checks.
  has_merge_rules<public> := interface<unique> {
    AllowMergeInto<public>(TargetEntity: entity)<decides><reads>: void = external {}

    OnMergeInto<public>(TargetEntity: entity, MergeAmount: int)<transacts>: void = external {}
  }

  has_mesh_part_support<epic_internal><native> := interface<epic_internal> {}

  @available { MinUploadedAtFNVersion := 4200 }
  @experimental
  has_origin<epic_internal><native> := interface<epic_internal>(has_mesh_part_support) {
    # Returns the origin of the socket this mesh_part is attached to, or false
    # if no socket is associated/resolvable
    GetPartOrigin<epic_internal><final><native_callable>()<reads>: ?origin = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  @experimental
  has_origin_impl<epic_internal><native> := class<epic_internal><final> {
    GetOriginImpl<epic_internal><native>()<decides><reads>: presentation_origin
  }

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  # A owner of a modifier of skeletons, used to animate meshes using
  # skeletal animation
  has_skeletal_animation<epic_internal><native> := interface<epic_internal> {
    GetSkeletalAnimation<epic_internal><native_callable>(): modifier_stack(skeleton) = external {}

    @editable
    @category("Animation")
    SkeletalAnimation<epic_internal>: modifier_stack(skeleton)
  }

  has_uaf_shared_variables<epic_internal><native> := interface<epic_internal> {
    InternalAsset<epic_internal>: animation_asset

    SetProperty<epic_internal>(PropertyName: string, NewValue: any)<transacts>: void = external {}
  }

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  has_ue_physics_properties<epic_internal><native> := interface<epic_internal> {
    GetCollisionProfileName<epic_internal><native_callable>()<reads>: string = external {}

    GetGravityEnabled<epic_internal><native_callable>()<reads>: logic = external {}

    GetGravityGroupIndex<epic_internal><native_callable>()<reads>: int = external {}

    GetLinearEtherDrag<epic_internal><native_callable>()<reads>: float = external {}

    GetMassOverride<epic_internal><native_callable>()<reads>: float = external {}

    GetMaxAngularVelocityDegs<epic_internal><native_callable>()<reads>: float = external {}

    GetOverridesMaxAngularVelocity<epic_internal><native_callable>()<reads>: logic = external {}

    GetSleepType<epic_internal><native_callable>()<reads>: ue_phys_sleep_type = external {}

    GetStartAwake<epic_internal><native_callable>()<reads>: logic = external {}

    GetUE_CollisionMaterial<epic_internal><native_callable>(): ue_collision_material = external {}

    GetUseCCD<epic_internal><native_callable>()<reads>: logic = external {}

    SetCollisionProfileName<epic_internal><native_callable>(In: string): void = external {}

    # Enables or disables gravity on the physics body and records the change in
    # the resim buffer. Safe to call from a <predicts> context
    SetGravityEnabled<epic_internal><native_callable>(In: logic)<transacts><predicts>: void = external {}

    SetGravityGroupIndex<epic_internal><native_callable>(In: int): void = external {}

    SetLinearEtherDrag<epic_internal><native_callable>(In: float): void = external {}

    SetMassOverride<epic_internal><native_callable>(In: float): void = external {}

    SetMaxAngularVelocityDegs<epic_internal><native_callable>(In: float): void = external {}

    SetOverridesMaxAngularVelocity<epic_internal><native_callable>(In: logic): void = external {}

    # Teleports the physics body to InTranslation/InRotation and records the
    # change in the resim buffer. Safe to call from a <predicts> context. Resets
    # linear and angular velocity
    SetPhysicsTransform<epic_internal><native_callable>(
      InTranslation: (/Verse.org/SpatialMath:)vector3,
      InRotation: (/Verse.org/SpatialMath:)rotation
    )<transacts><predicts>: void = external {}

    SetSleepType<epic_internal><native_callable>(In: ue_phys_sleep_type): void = external {}

    SetStartAwake<epic_internal><native_callable>(In: logic): void = external {}

    SetUE_CollisionMaterial<epic_internal><native_callable>(In: ue_collision_material): void = external {}

    SetUseCCD<epic_internal><native_callable>(In: logic): void = external {}

    UpdateMassProperties<epic_internal><native_callable>(): void = external {}
  }

  @available { MinUploadedAtFNVersion := 4100 }
  has_ue_physics_properties_impl<epic_internal><native> := class<final><predicts> {
    GetCollisionProfileNameImpl<epic_internal><native>()<reads>: string

    GetGravityEnabledImpl<epic_internal><native>()<reads>: logic

    GetGravityGroupIndexImpl<epic_internal><native>()<reads>: int

    GetLinearEtherDragImpl<epic_internal><native>()<reads>: float

    GetMassOverrideImpl<epic_internal><native>()<reads>: float

    GetMaxAngularVelocityDegsImpl<epic_internal><native>()<reads>: float

    GetOverridesMaxAngularVelocityImpl<epic_internal><native>()<reads>: logic

    GetSleepTypeImpl<epic_internal><native>()<reads>: ue_phys_sleep_type

    GetStartAwakeImpl<epic_internal><native>()<reads>: logic

    GetUE_CollisionMaterialImpl<epic_internal><native>(): ue_collision_material

    GetUseCCDImpl<epic_internal><native>()<reads>: logic

    SetCollisionProfileNameImpl<epic_internal><native>(In: string): void

    SetGravityEnabledImpl<epic_internal><native>(In: logic)<transacts><predicts>: void

    SetGravityGroupIndexImpl<epic_internal><native>(In: int): void

    SetLinearEtherDragImpl<epic_internal><native>(In: float): void

    SetMassOverrideImpl<epic_internal><native>(In: float): void

    SetMaxAngularVelocityDegsImpl<epic_internal><native>(In: float): void

    SetOverridesMaxAngularVelocityImpl<epic_internal><native>(In: logic): void

    SetPhysicsTransformImpl<epic_internal><native>(
      InTranslation: (/Verse.org/SpatialMath:)vector3,
      InRotation: (/Verse.org/SpatialMath:)rotation
    )<transacts><predicts>: void

    SetSleepTypeImpl<epic_internal><native>(In: ue_phys_sleep_type): void

    SetStartAwakeImpl<epic_internal><native>(In: logic): void

    SetUE_CollisionMaterialImpl<epic_internal><native>(In: ue_collision_material): void

    SetUseCCDImpl<epic_internal><native>(In: logic): void

    UpdateMassPropertiesImpl<epic_internal><native>(): void
  }

  @experimental
  hit_result<epic_internal><native> := struct {
    @experimental
    HitLocation<public><native>: (/Verse.org/SpatialMath:)vector3

    @experimental
    HitNormal<public><native>: (/Verse.org/SpatialMath:)vector3

    @experimental
    OtherComponent<public><native>: ?component

    @experimental
    OtherEntity<public><native>: ?entity

    @experimental
    ThisComponent<public><native>: ?component

    @experimental
    ThisEntity<public><native>: ?entity
  }

  # Component that holds an icon for an entity.
  icon_component<public><native> := class<final_super>(component, has_icon) {
    OnBeginSimulation<override>(): void = external {}

    OnEndSimulation<override>(): void = external {}

    OnIconChanged<epic_internal><native_callable>(): void = external {}

    var Icon<override>: texture = external {}

    @validator_ignore_access_specifiers
    var<private> HasChangedFields<epic_internal><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # Infinite impulse response filter interpolator.
  iir_camera_value_interpolation_settings<epic_internal><native> := class<concrete>(
    camera_value_interpolation_settings
  ) {
    @experimental
    @replicated("")
    # Whether to use fixed-step evaluation.
    ShouldUseFixedStep<public><native>: logic = external {}

    @experimental
    @replicated("")
    # The speed of interpolation.
    Speed<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  @experimental
  impossible_rarity<epic_internal> := class<allocates>(exotic_rarity) {
    Color<override>: color = external {}
  }

  # Used to handle general interaction.
  interactable_component<public><native> := class<final_super>(component, enableable) {
    # Returns whether the specified agent can interact.
    CanInteract<public><native><native_callable>(Agent: agent)<decides><reads>: void

    # Event fires when an interaction has ended before completing successfully.
    # Sends the formerly interacting agent. interactable_component cannot be
    # canceled, this event is provided for subclasses to fire where appropriate.
    CanceledEvent<public><native>: listenable(agent) = external {}

    # Disable interaction with the component. Disabled components do not provide
    # interaction prompts.
    Disable<native><override>(): void

    # Enable interaction with the component.
    Enable<native><override>(): void

    # Returns an appropriate message to display to players to communicate the
    # current state of the interactable.
    InteractMessage<public><native><native_callable>(Agent: agent)<decides><reads>: message

    # Succeeds if the component is enabled, fails if it’s disabled.
    IsEnabled<native><override>()<transacts><decides>: void

    OnBeginSimulationInternal<native><override>(): void

    OnEndSimulationInternal<native><override>(): void

    OnInitializedInternal<native><override>(): void

    # Called from Start if CanInteract pass successfully to start the
    # interaction. Overriding this function will allow you to create a custom
    # interaction behaviour.
    OnStarted<protected><native><native_callable>(Agent: agent)<transacts><decides>: void

    OnUninitializingInternal<native><override>(): void

    # Fires the CanceledEvent event.
    SignalCancelEvent<protected><native>(Agent: agent)<transacts>: void

    # Fires the StartedEvent event.
    SignalStartEvent<protected><native>(Agent: agent)<transacts>: void

    # Fires the SucceededEvent event.
    SignalSucceedEvent<protected><native>(Agent: agent)<transacts>: void

    # Attempt to start an interaction. Fails if the agent does not pass the
    # CanInteract function.
    Start<public><final>(Agent: agent)<transacts><decides>: void = external {}

    # Event fires when a successful interaction starts. Sends the interacting
    # agent. InteractDuration at or below 0 makes this event identical
    # to InteractSucceededEvent.
    StartedEvent<public><native>: listenable(agent) = external {}

    # Event fires when an interaction has completed successfully. Sends the
    # formerly interacting agent. InteractDuration at or below 0 makes this
    # event identical to InteractStartedEvent.
    SucceededEvent<public><native>: listenable(agent) = external {}
  }

  # Used to set a cooldown when interacted.
  interactable_cooldown<public><native> := class<concrete> {
    # Event which fires when the shared cooldown expires.
    ExpiredEvent<public><native>: listenable(tuple()) = external {}

    # Get the remaining shared cooldown duration in seconds, affecting
    # all agents.
    GetRemainingDuration<epic_internal><native>(__dupe___unnamed_parameter_0: accessor)<transacts>: float

    # Set the remaining shared cooldown duration in seconds, affecting
    # all agents.
    SetRemainingDuration<epic_internal><native>(
      __dupe___unnamed_parameter_0: accessor,
      InRemainingDuration: float
    )<transacts>: void

    @editable
    # The number of seconds after a successful interaction, before being able to
    # initiate a subsequent interaction for anyone.
    # This is only used if duration is greater than 0.0. Modifying this does not
    # affect the RemainingDuration.
    # When a cooldown starts on the component all other interactions
    # are canceled.
    var Duration<public><native>: float = external {}

    # The remaining cooldown, in seconds, before new interactions can be
    # initiated on this component.
    var<public> RemainingDuration<public>: float = external {}
  }

  # Used to set a cooldown per agent when interacted.
  interactable_cooldown_per_agent<public><native> := class<concrete> {
    # Event which fires when the per agent cooldown expires. Sends the agent
    # which was previously affected by the cooldown.
    ExpiredEvent<public><native>: listenable(agent) = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    # Get the remaining per agent cooldown duration in seconds, for the agent
    # supplied. Returns zero when that agent has no cooldown running.
    GetRemainingDurationForAgent<public><final><native>(Agent: agent)<transacts>: float

    @available { MinUploadedAtFNVersion := 4300 }
    # Set the remaining per agent cooldown duration in seconds, for the agent
    # supplied.When a cooldown starts on the component for an agent, if there is
    # an in progress interaction for that agent, it is canceled.
    SetRemainingDurationForAgent<public><final><native>(Agent: agent, InRemainingDuration: float)<transacts>: void

    @editable
    # The duration in seconds after a successful interaction, before the
    # interacting agent can initiate a subsequent interaction.
    # This is only used if the duration is greater than 0.0. Modifying this does
    # not affect the cooldown remaining for an agent already on cooldown.
    # This property gives other agents time to interact, when there is a limited
    # number of Simultaneous Interactors.
    var Duration<public><native>: float = external {}

    @deprecated { Message := "Use `GetRemainingDurationForAgent` instead." }
    # Deprecated. The cooldown remaining, in seconds, before a particular agent
    # is able to initiate an interaction on this component. Use
    # GetRemainingDurationForAgent instead.
    var<private> RemainingDuration<public><native>: [agent]float = external {}
  }

  # Used to set an interaction duration.
  interactable_duration<public><native> := class<concrete> {
    # InteractDuration getter.
    GetInteractDuration<epic_internal><native>(__dupe___unnamed_parameter_0: accessor)<transacts>: float

    # MaxSimultaneousInteractors getter.
    GetMaxSimultaneousInteractors<epic_internal><native>(__dupe___unnamed_parameter_0: accessor)<transacts>: ?int

    # Returns an agent’s remaining duration, in seconds, for interaction. Fails
    # if the agent is not interacting with this component.Returns the same value
    # when called multiple times within a transaction.
    GetRemainingInteractDurationForAgent<public><final><native>(Agent: agent)<decides><reads>: float

    # InteractDuration setter.
    SetInteractDuration<epic_internal><native>(
      __dupe___unnamed_parameter_0: accessor,
      InInteractDuration: float
    )<transacts>: void

    # MaxSimultaneousInteractors setter.
    SetMaxSimultaneousInteractors<epic_internal><native>(
      __dupe___unnamed_parameter_0: accessor,
      InMaxSimultaneousInteractors: ?int
    )<transacts>: void

    # Sets an agent’s remaining duration, in seconds, for interaction. Fails if
    # the agent is not interacting with this component.
    SetRemainingInteractDurationForAgent<public><final><native>(Agent: agent, RemainingDuration: float)<transacts>: void

    # The number of seconds an agent must spend interacting with the object to
    # successfully complete an interaction.
    # 0.0 or less results in an immediate successful interaction.
    # If set during an interaction, the value given will be used for the next
    # interaction and the remaining duration will be updated subtracting the new
    # given value with the current time elapsed.
    # If the subtraction were zero or less it will immediately conclude.
    var InteractDuration<public>: float = external {}

    # The max number of simultaneous interactors. A value of false is unlimited.
    # This value represents how many agents may have active interactions.
    # If this changes to a value less than the current number of active
    # interactions, those interactions are not canceled but new interactions
    # will not start.
    var MaxSimultaneousInteractors<public>: ?int = external {}
  }

  # Used to set a limit of times to interact.
  interactable_success_limit<public><native> := class<concrete> {
    # Resets the counter for the times this component has had a
    # successful interaction.
    ClearSuccessfulInteractionCount<public><native>()<transacts>: void

    # Get the maximum number of successful interactions possible.
    GetMaxSuccessfulInteractions<epic_internal><native>(__dupe___unnamed_parameter_0: accessor)<transacts>: ?int

    # Get the number of successful interactions.
    GetSuccessfulInteractionCount<epic_internal><native>(__dupe___unnamed_parameter_0: accessor)<transacts>: int

    # Update the maximum number of successful interactions possible, a value of
    # false is unlimited.
    # If the current number of tracked interactions is greater than the value
    # specified here, all current interactions will be canceled.
    SetMaxSuccessfulInteractions<epic_internal><native>(
      __dupe___unnamed_parameter_0: accessor,
      InMaxSuccessfulInteractions: ?int
    )<transacts>: void

    # Set the number of successful interactions.
    SetSuccessfulInteractionCount<epic_internal><native>(
      __dupe___unnamed_parameter_0: accessor,
      InSuccessfulInteractionCount: int
    )<transacts>: void

    # The number of times the component can be successfully interacted with. A
    # value of false is unlimited.
    # When SuccessfulInteractionCount reaches MaxSuccessfulInteractions all
    # active interactions are canceled, and the component cannot be
    # interacted with.
    var MaxSuccessfulInteractions<public>: ?int = external {}

    # The number of times this component has had a successful interaction.
    var SuccessfulInteractionCount<public>: int = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  @experimental
  @hide_in_editor
  # Epic internal-only `camera_modifier` class that is free of the restrictions
  # temporarily in place on `camera_modifier` until we have full
  # `<predicts>` support.
  internal_camera_modifier<epic_internal><native> := class(camera_modifier) {}

  @available { MinUploadedAtFNVersion := 4000 }
  legendary_rarity<public> := class<allocates>(epic_rarity) {
    Color<override>: color = external {}
  }

  @hide_in_editor
  level_entity<epic_internal><native> := class<concrete><unique><transacts>(entity) {}

  level_subsim_component<epic_internal><native> := class<final_super>(component) {
    @editable
    SimulationEntityPrefab<epic_internal><native>: subtype(simulation_entity) = external {}
  }

  # Base class for light components in the SceneGraph.
  #
  # Dependencies:
  #   * `transform_component` on the entity positions the light.
  #
  # Examples of components implementing `light_component`:
  #   * `directional_light_component`
  #   * `capsule_light_component`
  #   * `sphere_light_component`
  #   * `rect_light_component`
  #   * `spot_light_component`
  light_component<public><native> := class<epic_internal><final_super><abstract>(component, enableable) {
    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether the light affects global illumination, when ray-traced global
    # illumination is enabled
    AffectGlobalIllumination<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # After exposure is applied, scene color brightness larger than the max
    # brightness will be rescaled down to the max brightness
    BloomMaxBrightness<epic_internal><native>: float = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Scales the additive color
    BloomScale<epic_internal><native>: float = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Scene color must be larger than this to create bloom in the light shafts
    BloomThreshold<epic_internal><native>: float = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Multiplies against scene color to create the bloom color
    BloomTint<epic_internal><native>: color = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether the light shadows volumetric fog
    CastVolumetricShadow<epic_internal><native>: logic = external {}

    # Disables rendering of this light.
    Disable<native><override>(): void

    # Enables rendering of this light.
    Enable<native><override>(): void

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether to render light shaft bloom from this light
    EnableLightShaftBloom<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether to enable lighting on the default channel for all primitives
    # and lights
    EnableLightingChannel0<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether to enable lighting on the first custom channel
    EnableLightingChannel1<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether to enable lighting on the second custom channel
    EnableLightingChannel2<epic_internal><native>: logic = external {}

    @editable_slider(float) {
      EpicOnly := true;
      EditorIgnoreAccessSpecifiers := true;
      MinValue := option { 0.000000 };
      MaxValue := option { 10.000000 }
    }
    @display_name("IES Intensity Scale")
    @category("Epic Internal")
    # Global scale for IES brightness contribution. Only available when "Use IES
    # Intensity" is selected, and a valid IES profile texture is set.
    IESIntensityScale<epic_internal><native>: float = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @display_name("IES Profile Texture")
    @category("Epic Internal")
    # If true, take light brightness from IES profile texture. If false, use the
    # light brightness. The maximum light in one direction is used to define no
    # masking. Will be disabled if a valid IES profile texture is not supplied.
    IESProfileTexture<epic_internal><native>: ?texture = external {}

    @editable_slider(float) {
      EpicOnly := true;
      EditorIgnoreAccessSpecifiers := true;
      MinValue := option { 0.000000 };
      MaxValue := option { 6.000000 }
    }
    @category("Epic Internal")
    # Scales the indirect lighting contribution from this light
    IndirectLightingIntensity<epic_internal><native>: float = external {}

    # Succeeds if the component is enabled, fails if it's disabled.
    IsEnabled<native><override>()<transacts><decides>: void

    @editable_slider(float) {
      EpicOnly := true;
      EditorIgnoreAccessSpecifiers := true;
      MinValue := option { 0.000000 };
      MaxValue := option { 1.000000 }
    }
    @category("Epic Internal")
    # Brightness factor applied to the light when the light function is
    # specified but disabled
    LightFunctionDisabledBrightness<epic_internal><native>: float = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Distance, in centimeters, at which the light function should be completely
    # faded to the configured disabled brightness
    LightFunctionFadeDistance<epic_internal><native>: float = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # The light function material to be applied to this light
    LightFunctionMaterial<epic_internal><native>: ?material = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Scales the light function projection. X and Y scale in the directions
    # perpendicular to the light's direction, Z scales along the
    # light direction.
    LightFunctionScale<epic_internal><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    OnAddedToSceneInternal<native><override>(): void

    OnInitializedInternal<native><override>(): void

    OnRemovingFromSceneInternal<native><override>(): void

    OnUninitializingInternal<native><override>(): void

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @display_name("Use IES Intensity")
    @category("Epic Internal")
    # If true, take light brightness from IES profile texture. If false, use the
    # light brightness. The maximum light in one direction is used to define no
    # masking. Will be disabled if a valid IES profile texture is not supplied.
    UseIESIntensity<epic_internal><native>: logic = external {}

    @editable_slider(float) {
      EpicOnly := true;
      EditorIgnoreAccessSpecifiers := true;
      MinValue := option { 0.000000 };
      MaxValue := option { 4.000000 }
    }
    @category("Epic Internal")
    # Intensity of the volumetric scattering from this light
    VolumetricScatteringIntensity<epic_internal><native>: float = external {}

    # Whether the light should cast any shadows.
    var CastShadows<public>: logic = external {}

    # Set the filter color of the light. This acts as a colored filter in front
    # of the light source. Note that this can change the light's effective
    # intensity. In normalized range 0-1.
    var ColorFilter<public>: color = external {}

    # Multiplier on diffuse lighting. Any value besides 1.0 is not physical. 0.0
    # means no diffuse contribution from this light.
    var DiffuseScale<public>: float = external {}

    # Multiplier on specular highlights. Can be used to artistically remove
    # highlights mimicking polarizing filters or photo touch up. Any value
    # besides 1.0 is not physical. 0.0 means no specular contribution from
    # this light.
    var SpecularScale<public>: float = external {}
  }

  map_ready_component<epic_internal><native> := class<final_super>(component) {
    AddDependency<public><native_callable>(Event: sticky_event(void)): void = external {}

    MapReadyEvent<public>: sticky_event(void) = external {}
  }

  # Used to render a `mesh` at the location of this entity. A mesh is a set of
  # polygons that can be used to represent shapes in the world such as:
  #   * foliage and terrain decorations
  #   * movers (for example, doors and lifts)
  #   * procedurally created buildings
  #
  # Dependencies:
  #   * `transform_component` on the entity positions the mesh.
  mesh_component<public><native> := class<epic_internal><final_super>(
    component,
    enableable,
    bounded,
    property_changed_interface
  ) {
    @experimental
    @experimental_always_overridden
    # Cached bounds used when the owning entity is not initialized.
    CachedLocalBounds<epic_internal><native>: bounded_box = external {}

    @experimental
    @transient
    @available { MinUploadedAtFNVersion := 4300 }
    CollisionEnteredEvent<epic_internal><native>: listenable(generator(collision_hit)) = external {}

    @experimental
    @transient
    @available { MinUploadedAtFNVersion := 4300 }
    CollisionEvent<epic_internal><native>: listenable(generator(collision_hit)) = external {}

    @experimental
    @transient
    @available { MinUploadedAtFNVersion := 4300 }
    CollisionExitedEvent<epic_internal><native>: listenable(generator(collision_hit)) = external {}

    # Disables rendering of this mesh.
    Disable<native><override>(): void

    # Enables rendering of this mesh.
    Enable<native><override>(): void

    @transient
    # Triggered at the beginning of each tick when another entity first overlaps
    # this entity.
    EntityEnteredEvent<public><native>: listenable(entity) = external {}

    @transient
    # Triggered at the beginning of each tick when another entity is no longer
    # overlapping this entity
    EntityExitedEvent<public><native>: listenable(entity) = external {}

    # Returns the bounded box of this component, in world space.
    GetBoundedGlobalBox<override><native>()<reads>: bounded_box

    GetBoundedGlobalBoxPredicts<epic_internal><native>()<reads><predicts>: bounded_box

    # Returns the bounded box of this component, in local space.
    GetBoundedLocalBox<override><native>()<reads>: bounded_box

    GetBoundedLocalBoxPredicts<epic_internal><native>()<reads><predicts>: bounded_box

    # Get an array of the materials assigned to this mesh's slots.
    GetMaterials<epic_internal><native>()<transacts>: generator(material)

    @available { MinUploadedAtFNVersion := 4110 }
    @experimental
    # Get mesh_part's on this mesh_component.
    GetMeshParts<epic_internal><native>()<transacts>: []mesh_part

    @available { MinUploadedAtFNVersion := 4110 }
    @experimental
    GetMeshPartsPredicts<epic_internal><native>()<transacts><predicts>: []mesh_part

    @experimental
    GetRigidBody<epic_internal><native>()<transacts>: rigid_body

    # Succeeds if the component is enabled, fails if it's disabled.
    IsEnabled<native><override>()<transacts><decides>: void

    @validator_ignore_access_specifiers
    # The `mesh` to be rendered by this `mesh_component`.
    Mesh<epic_internal><native>: mesh = external {}

    OnAddedToSceneInternal<native><override>(): void

    OnBeginSimulationInternal<native><override>(): void

    OnEndSimulationInternal<native><override>(): void

    OnInitializedInternal<native><override>(): void

    OnPropertyChangedFromVerse<native><override>(PropertyName: string)<transacts>: void

    OnRemovingFromSceneInternal<native><override>(): void

    OnUninitializingInternal<native><override>(): void

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Controls whether the mesh should influence indirect lighting.
    var AffectDynamicIndirectLighting<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Controls whether the mesh should affect indirect lighting when hidden.
    var AffectIndirectLightingWhileHidden<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether this component should be affected by lighting in channel 0.
    var AffectedByLightingChannel0<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether this component should be affected by lighting in channel 1.
    var AffectedByLightingChannel1<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether this component should be affected by lighting in channel 2.
    var AffectedByLightingChannel2<epic_internal><native>: logic = external {}

    # When enabled, this mesh's collision can contribute to AI navigation. Still
    # requires collision that blocks pawns. Use with care: NPCs will not route
    # around meshes that do not affect navigation. Server-authoritative: this
    # value is not replicated.
    var CanAffectNavigation<public>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether this component should cast contact shadows.
    var CastContactShadow<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # When enabled, the component will be rendering into the far shadow cascades
    # (only for directional lights).
    var CastFarShadow<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # If true, the mesh will cast shadows even if HiddenInGame is true.
    var CastHiddenShadow<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether this component should create a per-object shadow that gives higher
    # effective shadow resolution.
    var CastInsetShadow<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Controls whether this mesh should cast a shadow or not.
    var CastShadow<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether this mesh should cast dynamic shadows as if it were a two
    # sided material.
    var CastShadowAsTwoSided<epic_internal><native>: logic = external {}

    # Enable/disable collision on this mesh. If enabled, meshes may collide in
    # the physics simulation.
    var Collidable<public>: logic = external {}

    @editable { EpicOnly := true }
    @category("Epic Internal")
    # Value (0-255) written to the stencil buffer in the CustomDepth pass when
    # RenderCustomDepth is enabled (requires project setting or
    # r.CustomDepth == 3).
    var CustomDepthStencilValue<epic_internal><native>: int = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    @experimental
    # Minimum scalability `r.DetailMode` tier required to render this mesh. If
    # the current scalability tier is lower than this value, no render scene
    # proxy is created. Re-evaluated automatically when the player's quality
    # settings change.
    var DetailMode<epic_internal><native>: detail_mode = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    @experimental
    # Whether to hide this mesh in game, if the mesh is Visible.
    var HiddenInGame<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    @experimental
    # When enabled this mesh will never be culled by distance.
    var NeverDistanceCull<epic_internal><native>: logic = external {}

    # Enable/disable spatial queries against this mesh. Disabling this field
    # will also disable EntityEnteredEvent/EntityExitedEvent.
    var Queryable<public>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    @experimental
    # Whether this mesh should allow decals.
    var ReceivesDecals<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true }
    @category("Epic Internal")
    # If true, this mesh is rendered into the CustomDepth pass (used for
    # outlines and other stencil-based effects).
    var RenderCustomDepth<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Controls the sort priority of this mesh if it is translucent.
    var TranslucencySortPriority<epic_internal><native>: int = external {}

    # Enable/disable visibility of this mesh.
    var Visible<public>: logic = external {}

    @editable { EpicOnly := true }
    @category("Epic Internal")
    # If true, this component will be visible in hardware ray tracing effects
    # (ray traced reflections, shadows, hardware Lumen and the path tracer).
    # Software Lumen and screen space effects ignore this flag
    var VisibleInRayTracing<epic_internal><native>: logic = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # If true, this component will be visible in ray traced reflections. Screen
    # space traces will ignore this flag, as they directly sample SceneColor
    var VisibleInReflections<epic_internal><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  mesh_part<epic_internal><native> := class<epic_internal><abstract><unique>(diagnosable) {
    @available { MinUploadedAtFNVersion := 4200 }
    ApplyShow<epic_internal><native>(NewShow: logic)<transacts>: void

    GetDiagnostic<override><native>()<reads>: diagnostic

    HasCollisionImpl<epic_internal><native>: has_collision_impl = external {}

    HasDynamicsImpl<epic_internal><native>: has_dynamics_impl = external {}

    @available { MinUploadedAtFNVersion := 4200 }
    HasOriginImpl<epic_internal><native>: has_origin_impl = external {}

    HasUEPhysicsPropertiesImpl<epic_internal><native><predicts>: has_ue_physics_properties_impl = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  mesh_part_cache<epic_internal><native> := class<epic_internal> {
    var DummyMeshPartHandle<epic_internal>: ?mesh_part_handle = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Refers to the mesh_component and optional mesh_part at one end of a
  # sweep_hit, overlap_hit or collision_hit, without granting access to them.
  mesh_part_handle<public> := class<epic_internal><final><computes>(component_handle(mesh_component)) {
    @available { MinUploadedAtFNVersion := 4300 }
    @experimental
    # Returns the mesh_part this handle refers to. Fails if it is unset or
    # not accessible.
    GetMeshPart<epic_internal>()<decides><reads>: mesh_part = external {}

    @experimental
    @available { MinUploadedAtFNVersion := 4300 }
    MeshPart<epic_internal>: ?mesh_part = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  mesh_part_handle_data<epic_internal><native> := struct<epic_internal> {
    Entity<public><native>: ?entity

    MeshComponent<public><native>: ?mesh_component

    @experimental
    @available { MinUploadedAtFNVersion := 4300 }
    MeshPart<public><native>: ?mesh_part
  }

  @available { MinUploadedAtFNVersion := 4000 }
  mythic_rarity<epic_internal> := class<allocates>(legendary_rarity) {
    Color<override>: color = external {}
  }

  network_physics_settings_component<epic_internal><native> := class<epic_internal><final_super>(component) {
    @editable {}
    # The NetworkPhysicsSettingsData Asset to use for this entity
    var NetworkedPhysicsSettingsData<epic_internal><native>: network_physics_settings_data = external {}
  }

  null_component_query_iterator<epic_internal><native> := class<epic_internal>(component_query_iterator_interface) {
    NextValue<native><override>()<transacts><decides>: component
  }

  null_entity_query_iterator<epic_internal><native> := class<epic_internal>(entity_query_iterator_interface) {
    NextValue<native><override>()<transacts><decides>: entity
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # A component that lets its entity be occupied by one other entity, and
  # possessed by that occupant's agent.
  occupancy_component<public><native> := class<final_super>(possessable_component, enableable) {
    # Reports whether this component can be occupied, i.e. not disabled or
    # already occupied.
    CanOccupy<public>(NewOccupant: entity)<decides><reads>: void = external {}

    # Commits NewOccupant into this component; on failure Occupant is
    # left untouched.
    CommitOccupy<epic_internal><native_callable>(NewOccupant: entity)<transacts><decides>: void = external {}

    # Releases FormerOccupant from this component
    CommitVacate<epic_internal><native_callable>(FormerOccupant: entity)<transacts>: void = external {}

    # Disable this. A disabled occupancy_component cannot be occupied; an
    # existing occupant is left alone.
    Disable<native><override>(): void

    # Enable this, allowing it to be occupied.
    Enable<native><override>(): void

    # Fires when this is enabled or disabled.
    EnabledChangedEvent<epic_internal><final><native>: listenable(occupancy_component) = external {}

    # Succeeds if this can take an occupant right now: enabled and unoccupied.
    # This is the rule an
    #  occupancy search uses to pick a candidate and to decide whether to offer
    #  a prompt.
    IsAvailable<epic_internal>()<transacts><decides>: void = external {}

    # Succeeds if this is enabled, fails if it's disabled.
    IsEnabled<native><override>()<transacts><decides>: void

    # Fires when an occupant takes this. Payload is (this component, the
    # occupant entity).
    OccupiedEvent<public><final><native>: listenable(tuple(occupancy_component, entity)) = external {}

    # Occupies this with NewOccupant. Fails if this this component is disabled,
    # already occupied.
    Occupy<public><final>(NewOccupant: entity)<transacts><decides>: void = external {}

    # Clear the occupant. No-op when unoccupied.
    Vacate<public><final>()<transacts>: void = external {}

    # Fires when an occupant leaves. Payload is (this component, the former
    # occupant entity).
    VacatedEvent<public><final><native>: listenable(tuple(occupancy_component, entity)) = external {}

    @editable {}
    @category("Occupancy")
    @replicated("RepNotify")
    # Whether this can be occupied. A disabled occupancy_component is skipped by
    # occupancy searches.
    var Enabled<epic_internal><native>: logic = external {}

    # The entity currently occupying this component.
    var<private> Occupant<public><final><native>: ?entity = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # Camera modifier that offsets the camera in the specified space.
  offset_camera_modifier<epic_internal><native> := class<concrete>(camera_modifier) {
    @experimental
    @replicated("")
    @editable
    # The space in which to apply the offset.
    OffsetSpace<public><native>: camera_offset_space = external {}

    @experimental
    @replicated("")
    @editable
    # The rotation offset to apply to the camera.
    var RotationOffset<public><native>: (/Verse.org/SpatialMath:)rotation = external {}

    @experimental
    @replicated("")
    @editable
    # The translation offset to apply to the camera.
    var TranslationOffset<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}
  }

  # Interface to provide alternative origin to an entity which is defaulted to
  # its parent. See `transform_component`
  origin<public><native> := interface<epic_internal> {
    GetTransform<public><native_callable>()<transacts>: (/Verse.org/SpatialMath:)transform
  }

  # Internal class for origin replication.
  origin_proxy<epic_internal><native> := class<epic_internal> {
    OnRep_FallbackTransform<epic_internal><native>(): void

    @replicated("RepNotify")
    @transient
    var FallbackTransform<epic_internal><native>: (/Verse.org/SpatialMath:)transform = external {}
  }

  # Interface to provide an origin_proxy
  origin_proxy_provider<epic_internal><native> := interface<epic_internal> {
    GetOrCreateOriginProxy<epic_internal><native_callable>(Follower: entity)<transacts>: origin_proxy
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Simple orthographic camera.
  orthographic_camera_component<public><native> := class<final_super>(camera_component) {
    @editable
    @replicated("")
    # Determines how wide the camera projects in orthographic mode,
    # in centimeters
    var OrthographicProjectionWidth<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  @hide_in_editor
  orthographic_camera_component_impl_modifier<epic_internal><native> := class<final>(camera_component_impl_modifier) {
    NativeEvaluate<override><native>(InValue: camera_state)<reads>: camera_state
  }

  # The results of an overlap query. See entity.FindOverlapHits(). We will get
  # one overlap_hit for each intersection of any volume in SourceVolumes with
  # any other volume.
  overlap_hit<public><native> := struct<epic_internal> {
    # The source component and volume (query input). For compound inputs (like
    # an entity hierarchy) this will be a component/volume in that hierarchy.
    # The SourceTransform is the transform of SourceVolume used for the overlap
    # test. For single volume inputs like a sphere, the Source volume and
    # transform are just the inputs to the overlap test, and the component
    # is false.
    SourceComponent<public><native>: ?component

    # The source volume transform
    SourceGlobalTransform<public><native>: (/Verse.org/SpatialMath:)transform

    @available { MinUploadedAtFNVersion := 4300 }
    # Handle to the mesh part on the source end of the hit
    SourceMeshHandle<public>: mesh_part_handle

    # The source volume (query input)
    SourceVolume<public><native>: collision_volume

    # The component that was hit by SourceVolume
    TargetComponent<public><native>: component

    @available { MinUploadedAtFNVersion := 4300 }
    # Handle to the mesh part on the target end of the hit
    TargetMeshHandle<public>: mesh_part_handle

    # The volume that was hit by SourceVolume
    TargetVolume<public><native>: collision_element
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # Camera modifier that frames a target by rotating in place.
  panning_framing_camera_modifier<epic_internal><native> := class<concrete>(base_framing_camera_modifier) {
    @experimental
    @replicated("")
    @editable
    # Whether the camera can rotate vertically (pitch).
    CanPitch<public><native>: logic = external {}

    @experimental
    @replicated("")
    @editable
    # Whether the camera can rotate laterally (yaw).
    CanYaw<public><native>: logic = external {}
  }

  # Used to spawn a `particle_system` at the location of this entity. The
  # `particle_system` will simulate while the `particle_system_component` is in
  # the scene.
  #
  # Dependencies:
  #   * `transform_component` on the entity positions the `particle_system`.
  particle_system_component<public><native> := class<epic_internal><final_super>(
    component,
    enableable,
    property_changed_interface
  ) {
    # Disables the simulation and rendering of this `particle_system`.
    Disable<override><native>(): void

    # Enables the simulation and rendering of this `particle_system`.
    Enable<override><native>(): void

    # Succeeds if the component is enabled, fails if it’s disabled.
    IsEnabled<override><native>()<transacts><decides>: void

    @validator_ignore_access_specifiers
    LoopsInternal<epic_internal><native>: logic = external {}

    OnAddedToSceneInternal<native><override>(): void

    OnBeginSimulationInternal<native><override>(): void

    OnInitializedInternal<native><override>(): void

    OnPropertyChangedFromVerse<native><override>(PropertyName: string)<transacts>: void

    OnRemovingFromSceneInternal<native><override>(): void

    OnUninitializingInternal<native><override>(): void

    @validator_ignore_access_specifiers
    ParticleSystem<epic_internal><native>: particle_system = external {}

    Play<public><native>()<predicts>: void

    SetVariableArrayBool<epic_internal><native>(
      PropertyName: string,
      Values: []logic,
      MarkDirty: logic
    )<transacts>: void

    SetVariableArrayColor<epic_internal><native>(
      PropertyName: string,
      Values: []color,
      MarkDirty: logic
    )<transacts>: void

    SetVariableArrayFloat<epic_internal><native>(
      PropertyName: string,
      Values: []float,
      MarkDirty: logic
    )<transacts>: void

    SetVariableArrayInt32<epic_internal><native>(PropertyName: string, Values: []int, MarkDirty: logic)<transacts>: void

    SetVariableArrayPosition<epic_internal><native>(
      PropertyName: string,
      Values: [](/Verse.org/SpatialMath:)vector3,
      MarkDirty: logic
    )<transacts>: void

    SetVariableArrayVec2<epic_internal><native>(
      PropertyName: string,
      Values: [](/UnrealEngine.com/Temporary/UI:)vector2,
      MarkDirty: logic
    )<transacts>: void

    SetVariableArrayVec3<epic_internal><native>(
      PropertyName: string,
      Values: [](/Verse.org/SpatialMath:)vector3,
      MarkDirty: logic
    )<transacts>: void

    SetVariableBool<epic_internal><native>(PropertyName: string, Value: logic, MarkDirty: logic)<transacts>: void

    SetVariableColor<epic_internal><native>(PropertyName: string, Value: color, MarkDirty: logic)<transacts>: void

    SetVariableEntity<epic_internal><native>(PropertyName: string, Value: ?entity, MarkDirty: logic)<transacts>: void

    SetVariableFloat<epic_internal><native>(PropertyName: string, Value: float, MarkDirty: logic)<transacts>: void

    SetVariableInt32<epic_internal><native>(PropertyName: string, Value: int, MarkDirty: logic)<transacts>: void

    SetVariableMaterial<epic_internal><native>(
      PropertyName: string,
      Value: ?material,
      MarkDirty: logic
    )<transacts>: void

    SetVariablePosition<epic_internal><native>(
      PropertyName: string,
      Value: (/Verse.org/SpatialMath:)vector3,
      MarkDirty: logic
    )<transacts>: void

    SetVariableTexture<epic_internal><native>(PropertyName: string, Value: ?texture, MarkDirty: logic)<transacts>: void

    SetVariableVec2<epic_internal><native>(
      PropertyName: string,
      Value: (/UnrealEngine.com/Temporary/UI:)vector2,
      MarkDirty: logic
    )<transacts>: void

    SetVariableVec3<epic_internal><native>(
      PropertyName: string,
      Value: (/Verse.org/SpatialMath:)vector3,
      MarkDirty: logic
    )<transacts>: void

    Stop<public><native>()<predicts>: void

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Should the niagara component tick pre (default) or post physics?
    TickPostPhysicsInternal<epic_internal><native>: logic = external {}

    @editable
    @replicated("")
    # Controls if the `particle_system_component` should play the simulation
    # automatically when added to the scene, or when enabled from a
    # disabled state.
    var<private> AutoPlay<public><native>: logic = external {}

    @editable
    @replicated("RepNotify")
    # Controls if the `particle_system_component` should start enabled.
    var<private> Enabled<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Simple perspective camera.
  perspective_camera_component<public><native> := class<final_super>(camera_component) {
    @editable
    @replicated("")
    @units("Radians")
    # Horizontal field of view in radians, specified for an aspect ratio of
    # 16:9. This is then used to calculate an effective horizontal field of view
    # for the display’s real aspect ratio.
    # If for example the screen is an ultrawide (21:9, or 32:9 being common
    # ultrawide aspect ratios), then in practice the actual horizontal field of
    # view will be wider.
    # This is known as the Hor+ view scaling method and is generally accepted to
    # be the best solution for ultrawide displays.
    var FieldOfView<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  @hide_in_editor
  perspective_camera_component_impl_modifier<epic_internal><native> := class<final>(camera_component_impl_modifier) {
    NativeEvaluate<override><native>(InValue: camera_state)<reads>: camera_state
  }

  @available { MinUploadedAtFNVersion := 4110 }
  # Camera that is physically based, determining its view properties in a manner
  # more consistent with a physical camera
  physical_camera_component<public><native> := class<final_super>(camera_component) {
    OnInitializedInternal<native><override>(): void

    OnUninitializingInternal<native><override>(): void

    # Camera’s body settings.
    #  This contains sensor settings, e.g. film or digital camera sensor,
    #  shutter speed, etc
    var Body<public>: camera_body = external {}

    # Lens of the camera
    var Lens<public>: camera_lens = external {}
  }

  @available { MinUploadedAtFNVersion := 4110 }
  @hide_in_editor
  physical_camera_component_impl_modifier<epic_internal><native> := class<final>(camera_component_impl_modifier) {
    NativeEvaluate<override><native>(InValue: camera_state)<reads>: camera_state
  }

  @experimental
  physics_component<epic_internal><native> := class<final><final_super>(component, enableable) {
    # Disable this object.
    Disable<native><override>(): void

    # Enable this object.
    Enable<native><override>(): void

    @experimental
    # Event signaled when the component experiences a blocking hit
    HitEvent<public><native>: listenable(hit_result) = external {}

    # Succeeds if the component is enabled, fails if it’s disabled.
    IsEnabled<native><override>()<transacts><decides>: void

    OnAddedToSceneInternal<native><override>(): void

    OnInitializedInternal<native><override>(): void

    OnRemovingFromSceneInternal<native><override>(): void

    OnUninitializingInternal<native><override>(): void
  }

  @hide_in_editor
  physics_replication_component<epic_internal><native> := class<epic_internal><final_super>(component) {
    OnAddedToSceneInternal<native><override>(): void

    OnBeginSimulationInternal<native><override>(): void

    OnEndSimulationInternal<native><override>(): void

    OnInitializedInternal<native><override>(): void

    OnRemovingFromSceneInternal<native><override>(): void

    OnUninitializingInternal<native><override>(): void

    @replicated("RepNotify")
    var ReplicatedScale<epic_internal><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    @replicated("RepNotify")
    var VerseReplicatedMovement<epic_internal><native>: VerseRepMovement = external {}

    @replicated("RepNotify")
    var bReplicatedScaleValid<epic_internal><native>: logic = external {}
  }

  physics_scene_component<epic_internal><native> := class<epic_internal><final><final_super>(component) {
    FindEntityOverlaps<public><native>(
      QueryEntity: entity,
      QueryTransform: (/Verse.org/SpatialMath:)transform
    )<transacts>: generator(overlap_hit)

    FindEntitySweepHits<public><native>(
      QueryEntity: entity,
      QueryTransform: (/Verse.org/SpatialMath:)transform,
      QueryTraceVector: (/Verse.org/SpatialMath:)vector3
    )<transacts>: generator(sweep_hit)

    FindShapeOverlaps<public><native>(
      QueryShape: collision_volume,
      QueryTransform: (/Verse.org/SpatialMath:)transform
    )<transacts>: generator(overlap_hit)

    FindShapeOverlapsPredicts<epic_internal><native>(
      QueryShape: collision_volume,
      QueryTransform: (/Verse.org/SpatialMath:)transform
    )<transacts><predicts>: generator(overlap_hit)

    FindShapeSweepHits<public><native>(
      QueryShape: collision_volume,
      QueryTransform: (/Verse.org/SpatialMath:)transform,
      QueryTraceVector: (/Verse.org/SpatialMath:)vector3
    )<transacts>: generator(sweep_hit)

    FindShapeSweepHitsPredicts<epic_internal><native>(
      QueryShape: collision_volume,
      QueryTransform: (/Verse.org/SpatialMath:)transform,
      QueryTraceVector: (/Verse.org/SpatialMath:)vector3
    )<transacts><predicts>: generator(sweep_hit)

    OnAddedToSceneInternal<native><override>(): void

    OnInitializedInternal<native><override>(): void

    OnRemovingFromSceneInternal<native><override>(): void

    OnUninitializingInternal<native><override>(): void
  }

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  play_skeletal_animation_result<public> := struct<epic_internal> {
    # The skeletal_animation that was played
    Animation: skeletal_animation

    # An easeable interface used to control blending
    Easeable: easeable
  }

  # Computes per-client Custom Primitive Data for the sibling mesh_component,
  # letting each client render a different value for a CPD-bound
  # material parameter.
  player_primitive_data_component<epic_internal><native> := class<final_super>(component) {
    @transient
    # Subscribe to set the sibling mesh's custom primitive data per local
    # player. The server triggers it with InvalidatePlayerPrimitiveData.
    ComputePlayerPrimitiveDataEvent<epic_internal><native><predicts>: listenable(
      player_primitive_data_context
    ) = external {}

    # Triggers ComputePlayerPrimitiveDataEvent on each client, once per local
    # player, passing UserData to the callbacks.
    InvalidatePlayerPrimitiveData<epic_internal>(UserData: player_primitive_data_payload): void = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # A simple value interpolator that immediately "pops" to the target value.
  pop_value_camera_value_interpolation_settings<epic_internal><native> := class<concrete>(
    camera_value_interpolation_settings
  ) {}

  @hide_in_editor
  # Marks an entity that can be possessed by an agent.
  possessable_component<public><native> := class<epic_internal><final_super>(component) {
    # Notify when the possessing agent changes.
    AgentChangeEvent<epic_internal><final><native>: listenable(agent_changed_result) = external {}

    # Internal function to call when possessing for updating status and
    # triggering the AgentChangeEvent.
    BeginPossess<epic_internal><final>(NewPossessingAgent: agent)<transacts>: void = external {}

    # Entity's opinion on whether it can be possessed by a specific agent.
    #  By default it fails if the entity is already possessed.
    CanBePossessedBy<epic_internal><native_callable>(AgentToCheck: agent)<decides><reads>: void = external {}

    # Internal function to call when unpossessing for updating status and
    # triggering the AgentChangeEvent.
    EndPossess<epic_internal><final>()<transacts>: void = external {}

    OnEndSimulation<override>(): void = external {}

    # Signals the AgentChangeEvent.
    SignalAgentChangeEvent<epic_internal><final>(PreviousAgent: ?agent)<transacts>: void = external {}

    # Internal function that signals the AgentChangeEvent.
    SignalAgentChangeEventInternal<epic_internal><final><native>(
      AgentChangedResult: agent_changed_result
    )<transacts>: void

    @replicated("")
    # Which agent is this entity currently possessed by.
    var<private> Agent<public><final><native>: ?agent = external {}
  }

  presentation_component<epic_internal><native> := class<final_super>(component) {}

  @available { MinUploadedAtFNVersion := 4200 }
  @experimental
  # Positions an entity at a named bone or socket on another entity's
  # mesh.Assign this as the `Origin` of a `transform_component` to have an
  # entity follow a socket/bone.
  presentation_origin<epic_internal><native> := class(origin) {
    GetTransform<override><native>()<transacts>: (/Verse.org/SpatialMath:)transform

    @replicated("")
    SocketName<epic_internal><native>: string

    @replicated("")
    var MeshEntity<epic_internal><native>: ?entity = external {}
  }

  @available { MinUploadedAtFNVersion := 4240 }
  @experimental
  # Follows the skeletal animation of another entity's animation source, so e.g.
  # this mesh follows another mesh. SourceEntity's skeletal-animation stack
  # output is republished as this stack's incoming skeleton.
  proxy_skeleton_modifier<epic_internal><native> := class<epic_internal><final>(
    proxy_skeleton_modifier_base,
    modifier(skeleton)
  ) {
    Evaluate<native><override>(InValue: skeleton)<reads>: skeleton

    @editable
    # The retargeting method applied to the followed skeletal animation. Unset
    # means plain remapping.
    var RetargetMethod<epic_internal><native>: ?skeletal_animation_retarget_method = external {}

    @editable
    @replicated("RepNotify")
    # The entity whose skeletal animation to follow. While unset or unresolved,
    # this mesh stays on its reference pose.
    var SourceEntity<epic_internal><native>: ?entity = external {}
  }

  @import_as("/Script/EntitySkeletalAnimation.UEntityProxySkeletonModifierBase")
  proxy_skeleton_modifier_base<epic_internal><native> := class<epic_internal> {}

  @available { MinUploadedAtFNVersion := 4000 }
  rare_rarity<public> := class<allocates>(uncommon_rarity) {
    Color<override>: color = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # Rarity may be used by gameplay and presentation systems to classify and
  # rank things.
  rarity<public><native> := class<castable><concrete><unique><allocates> {
    @editable
    Color<public><native>: color = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # Component that denotes the rarity of an entity.
  rarity_component<public><native> := class<final_super>(component) {
    GetRarity<epic_internal><native>(__dupe___unnamed_parameter_0: accessor)<transacts>: rarity

    OnBeginSimulation<override>(): void = external {}

    OnEndSimulation<override>(): void = external {}

    SetRarity<epic_internal><native>(__dupe___unnamed_parameter_0: accessor, InRarity: rarity)<transacts>: void

    # The rarity of this entity. An entity can have only one rarity.
    var Rarity<public>: rarity = external {}

    @validator_ignore_access_specifiers
    var<private> HasChangedFields<epic_internal><native>: logic = external {}
  }

  # A `rect_light_component` emits light into the scene from a rectangular plane
  # with a specified width and height. You can use these to simulate any kind of
  # light sources that have rectangular areas, such as televisions or monitor
  # screens, overhead lighting fixtures, or wall sconces.
  rect_light_component<public><native> := class<final>(light_component, bounded) {
    # Returns the bounded box of this component, in world space.
    GetBoundedGlobalBox<override><native>()<reads>: bounded_box

    # Returns the bounded box of this component, in local space.
    GetBoundedLocalBox<override><native>()<reads>: bounded_box

    # The bounds of the light's visible influence, in centimeters. This clamping
    # of the light's influence is not physically correct but very important for
    # performance, larger lights cost more. The light falloff is based on
    # Inverse Square law. Towards the tail end of the AttenuationRadius, there
    # is an additional smoothing factor to fade out the light contribution to 0
    # to avoid a hard cutoff.
    var AttenuationRadius<public>: ?float = external {}

    # The angle of the barn door in degrees attached to the light source rect.
    # Clamped between 0.0 and 90.0 degrees.
    var BarnDoorAngleDegrees<public>: float = external {}

    # The length of the barn door attached to the light source rect,
    # in centimeters.
    var BarnDoorLength<public>: float = external {}

    # Set the visible light intensity emitted in SI unit Candela.
    # Specified before ColorFilter (which multiplies each color component after
    # the intensity calculation and can change the effective intensity of
    # the light).
    var Intensity<public>: float = external {}

    # The height of the light source rect, in centimeters. Note that light
    # source's shapes which intersect shadow casting geometry can cause
    # shadowing artifacts.
    var SourceHeight<public>: float = external {}

    # The width of the light source rect, in centimeters. Note that light source
    # shapes which intersect shadow casting geometry can cause
    # shadowing artifacts.
    var SourceWidth<public>: float = external {}
  }

  replication_component<epic_internal><native> := class<final_super>(component) {
    @category("Epic Internal")
    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    # Internal only - Flag to make this entity always relevant for replication
    # to clients
    AlwaysRelevant<epic_internal><native>: logic = external {}

    ClearNetCullDistanceOverride<epic_internal><native>()<transacts>: void

    @category("Epic Internal")
    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    # Internal only - Flag to enable or disable replication
    EnableReplication<epic_internal><native>: logic = external {}

    OnAddedToSceneInternal<native><override>(): void

    OnBeginSimulationInternal<native><override>(): void

    OnEndSimulationInternal<native><override>(): void

    OnRemovingFromSceneInternal<native><override>(): void

    SetNetCullDistanceOverride<epic_internal><native>(Override: float)<transacts>: void

    var NetCullDistance<epic_internal>: float = external {}
  }

  rigid_body<epic_internal><native> := class<final> {
    AddAngularImpulse<public><native>(AngularImpulseVector: (/Verse.org/SpatialMath:)vector3)<transacts>: void

    AddLinearImpulse<public><native>(LinearImpulseVector: (/Verse.org/SpatialMath:)vector3)<transacts>: void

    var AngularVelocity<public>: (/Verse.org/SpatialMath:)vector3 = external {}

    var GlobalMassTranslation<public>: (/Verse.org/SpatialMath:)vector3 = external {}

    var GlobalRotation<public>: (/Verse.org/SpatialMath:)rotation = external {}

    var GlobalTranslation<public>: (/Verse.org/SpatialMath:)vector3 = external {}

    var Inertia<public>: (/Verse.org/SpatialMath:)vector3 = external {}

    var IsDynamic<public>: logic = external {}

    var LinearVelocity<public>: (/Verse.org/SpatialMath:)vector3 = external {}

    var LocalMassRotation<public>: (/Verse.org/SpatialMath:)rotation = external {}

    var LocalMassTranslation<public>: (/Verse.org/SpatialMath:)vector3 = external {}

    var Mass<public>: float = external {}
  }

  @hide_in_editor
  @experimental
  rigid_body_component<epic_internal><native> := class<epic_internal><final><final_super>(component) {
    OnAddedToSceneInternal<native><override>(): void

    OnBeginSimulationInternal<native><override>(): void

    OnEndSimulationInternal<native><override>(): void

    OnInitializedInternal<native><override>(): void

    OnRemovingFromSceneInternal<native><override>(): void

    OnUninitializingInternal<native><override>(): void

    @experimental
    # Enable/Disable simulation of this body.
    var Dynamic<public>: logic = external {}

    @experimental
    @editable
    # The gravity group index to use for component.
    var GravityGroupIndex<public>: int = external {}

    @experimental
    @editable
    # The mass to use for component.
    var MassInKg<public>: float = external {}

    @experimental
    @editable
    # The max angular velocity to use for component.
    var MaxAngularVelocityInRadians<public>: float = external {}
  }

  rotator_quantization<epic_internal><native> := enum<open> {
    ByteComponents

    ShortComponents
  }

  # An event which can be sent through the scene graph.
  scene_event<public><native> := interface {}

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # Camera modifier that sets the camera's rotation, replacing whatever the
  # camera state arrived with rather than offsetting it. The rotation is always
  # in global-space.
  set_rotation_camera_modifier<epic_internal><native> := class<concrete>(camera_modifier) {
    @experimental
    @replicated("")
    @editable
    # The global-space rotation to set on the camera.
    var Rotation<public><native>: (/Verse.org/SpatialMath:)rotation = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @hide_in_editor
  # Camera modifier that sets the camera's translation, replacing whatever the
  # camera state arrived with rather than offsetting it. The translation is
  # always in global-space.
  set_translation_camera_modifier<epic_internal><native> := class<concrete>(camera_modifier) {
    @experimental
    @replicated("")
    @editable
    # The global-space translation to set on the camera.
    var Translation<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}
  }

  @hide_in_editor { CVar := "SimulationEntity.AllowCustomSimulationEntities"; Hidden := false }
  simulation_entity<epic_internal><native> := class<concrete><unique><transacts>(entity) {}

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  # A modifier of skeletons, used to animate meshes using skeletal animation
  skeletal_animation<public><native> := class<epic_internal><castable>(skeletal_animation_base, modifier(skeleton)) {
    @replicated("")
    # Controls if the `skeletal_animation` should play automatically
    # when created.
    AutoPlay<epic_internal><native>: logic = external {}

    BeginTime<epic_internal><native>: float = external {}

    EndTime<epic_internal><native>: float = external {}

    Evaluate<native><override>(InValue: skeleton)<reads>: skeleton

    # Get this animation's lifetime, in seconds.Fails if an animation has an
    # indefinite duration (i.e. it is not possible at the point of the call to
    # tell how long the animation is)Animations can be of infinite length (such
    # as a looping animation)
    GetDuration<epic_internal><native_callable>()<decides><reads>: float = external {}

    GetIsLooping<epic_internal><native_callable>()<reads>: logic = external {}

    GetSeconds<epic_internal><native>()<reads>: float

    @replicated("RepNotify")
    InternalAsset<epic_internal><native>: animation_asset = external {}

    Pause<epic_internal><native>()<transacts>: void

    PauseEvent<epic_internal><native>: listenable(tuple()) = external {}

    Play<epic_internal><native>()<transacts>: void

    PlayEvent<epic_internal><native>: listenable(tuple()) = external {}

    # Get a listenable event that will fire Offset seconds before this animation
    # finishes.This can be useful for triggering crossfades as animations
    # naturally finishFails if this animation has an indefinite duration (i.e.
    # it is not possible at the point of the call to tell how long the animation
    # is)If this animation has an infinite duration, then this event will
    # never fire.
    PreFinishEvent<epic_internal><native>(Offset: float)<transacts><decides>: listenable(tuple())

    SetProperty<epic_internal><native>(PropertyName: string, NewValue: any)<transacts>: void

    Stop<epic_internal><native>()<transacts>: void

    StopEvent<epic_internal><native>: listenable(tuple()) = external {}

    var<private> IsPlaying<epic_internal><native>: logic = external {}
  }

  @import_as("/Script/EntitySkeletalAnimation.UEntitySkeletalAnimationBase")
  skeletal_animation_base<epic_internal><native> := class<epic_internal> {}

  @experimental
  # A method used to retarget skeletal animation between different skeletons.
  # Unset on a proxy_skeleton_modifier means plain remapping.
  skeletal_animation_retarget_method<epic_internal><native> := class<epic_internal><abstract>(
    skeletal_animation_retarget_method_base
  ) {}

  @import_as("/Script/EntitySkeletalAnimation.USkeletalAnimationRetargetMethodBase")
  skeletal_animation_retarget_method_base<epic_internal><native> := class<epic_internal> {}

  @available { MinUploadedAtFNVersion := 4100 }
  @experimental
  # Skeletons are collections of bones & sets/chains
  skeleton<public><native> := class<epic_internal> {}

  slow_component_array_copy_query_iterator<epic_internal><native> := class<epic_internal>(
    component_query_iterator_interface
  ) {
    NextValue<native><override>()<transacts><decides>: component
  }

  slow_entity_array_copy_query_iterator<epic_internal><native> := class<epic_internal>(
    entity_query_iterator_interface
  ) {
    NextValue<native><override>()<transacts><decides>: entity
  }

  @experimental
  @hide_in_editor
  # Used to attach entities to a socket on an actor.
  socket_origin<epic_internal><native> := class(actor_origin) {
    @editable
    @replicated("")
    var SocketName<public><native>: string
  }

  sound_component<public><native> := class<epic_internal><final_super><abstract>(
    component,
    property_changed_interface,
    enableable
  ) {
    # Disable the sound component.
    Disable<override><native>(): void

    # Enable the sound component.
    Enable<override><native>(): void

    @validator_ignore_access_specifiers
    # The path to the sound asset
    InternalMetaSoundAssetPath<epic_internal><native>: metasound = external {}

    # Succeeds if the sound component is enabled, fails if it is disabled.
    IsEnabled<override><native>()<transacts><decides>: void

    @validator_ignore_access_specifiers
    LoopsInternal<epic_internal><native>: logic = external {}

    OnAddedToSceneInternal<native><override>(): void

    OnBeginSimulationInternal<native><override>(): void

    OnInitializedInternal<native><override>(): void

    OnPropertyChangedFromVerse<native><override>(PropertyName: string)<transacts>: void

    OnRemovingFromSceneInternal<native><override>(): void

    OnUninitializingInternal<native><override>(): void

    # Play the sound asset
    Play<public><native>()<predicts>: void

    # Stop the sound asset
    Stop<public><native>()<predicts>: void

    @editable
    @replicated("")
    var<private> AutoPlay<public><native>: logic = external {}

    @editable
    @replicated("RepNotify")
    var<private> Enabled<public><native>: logic = external {}
  }

  # A `sphere_light_component` emits light in all directions into the scene from
  # a spherical source shape with a specified radius. A radius of 0 makes it a
  # point light. You can use these to simulate any kind of light sources that
  # emit in all directions, such as a light bulb.
  sphere_light_component<public><native> := class<final>(light_component, bounded) {
    # Returns the bounded box of this component, in world space.
    GetBoundedGlobalBox<override><native>()<reads>: bounded_box

    # Returns the bounded box of this component, in local space.
    GetBoundedLocalBox<override><native>()<reads>: bounded_box

    @editable_slider(float) {
      EpicOnly := true;
      EditorIgnoreAccessSpecifiers := true;
      MinValue := option { 2.000000 };
      MaxValue := option { 16.000000 }
    }
    @category("Epic Internal")
    # Controls the radial falloff of the light when UseInverseSquaredFalloff
    # is disabled
    LightFalloffExponent<epic_internal><native>: float = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether to use physically based inverse squared distance falloff
    UseInverseSquaredFalloff<epic_internal><native>: logic = external {}

    # The bounds of the light's visible influence, in centimeters. This clamping
    # of the light's influence is not physically correct but very important for
    # performance, larger lights cost more. The light falloff is based on
    # Inverse Square law. Towards the tail end of the AttenuationRadius, there
    # is an additional smoothing factor to fade out the light contribution to 0
    # to avoid a hard cutoff.
    var AttenuationRadius<public>: ?float = external {}

    # Set the visible light intensity emitted in SI unit Candela.
    # Specified before ColorFilter (which multiplies each color component after
    # the intensity calculation and can change the effective intensity of
    # the light).
    var Intensity<public>: float = external {}

    # Radius of the source shape, in centimeters. Note that light shapes which
    # intersect shadow casting geometry can cause shadowing artifacts.
    var SourceRadius<public>: float = external {}
  }

  # A `spot_light_component` emits light from a single point in a cone shape.
  # The shape of the light is defined by two cones: the `InnerConeAngleDegrees`
  # and `OuterConeAngleDegrees`. Within the `InnerConeAngleDegrees` the light
  # achieves full brightness. As you go from the extent of the inner radius to
  # the extents of the `OuterConeAngleDegrees` a falloff takes place, creating a
  # penumbra, or softening around the `spot_light_component`'s disc of
  # illumination. The Radius of the light defines the length of the cones. More
  # simply, this will work like a flash light or stage can light.
  spot_light_component<public><native> := class<final>(light_component, bounded) {
    # Returns the bounded box of this component, in world space.
    GetBoundedGlobalBox<override><native>()<reads>: bounded_box

    # Returns the bounded box of this component, in local space.
    GetBoundedLocalBox<override><native>()<reads>: bounded_box

    @editable_slider(float) {
      EpicOnly := true;
      EditorIgnoreAccessSpecifiers := true;
      MinValue := option { 2.000000 };
      MaxValue := option { 16.000000 }
    }
    @category("Epic Internal")
    # Controls the radial falloff of the light when UseInverseSquaredFalloff
    # is disabled
    LightFalloffExponent<epic_internal><native>: float = external {}

    @editable { EpicOnly := true; EditorIgnoreAccessSpecifiers := true }
    @category("Epic Internal")
    # Whether to use physically based inverse squared distance falloff
    UseInverseSquaredFalloff<epic_internal><native>: logic = external {}

    # The bounds of the light's visible influence, in centimeters. This clamping
    # of the light's influence is not physically correct but very important for
    # performance, larger lights cost more. The light falloff is based on
    # Inverse Square law. Towards the tail end of the AttenuationRadius, there
    # is an additional smoothing factor to fade out the light contribution to 0
    # to avoid a hard cutoff.
    var AttenuationRadius<public>: ?float = external {}

    # The light's inner cone shaped angle in degrees. Clamped between 0.0
    # and 80.0.
    var InnerConeAngleDegrees<public>: float = external {}

    # Set the visible light intensity emitted in SI unit Candela.
    # Specified before ColorFilter (which multiplies each color component after
    # the intensity calculation and can change the effective intensity of
    # the light).
    var Intensity<public>: float = external {}

    # The light's outer cone shaped angle in degrees. Clamped between 1.0
    # and 80.0.
    var OuterConeAngleDegrees<public>: float = external {}

    # Radius of the source shape, in centimeters. Note that light shapes which
    # intersect shadow casting geometry can cause shadowing artifacts.
    var SourceRadius<public>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # A component that when attached to an entity allows for it to merge or
  # 'stack' with other entities with compatible components.
  stackable_component<public><native> := class<final_super><abstract>(component) {
    # Succeeds if this entity can be merged into the target entity. Merging an
    # entity with itself will always fail. Note that merging should be checked
    # in both directions!
    CanMergeInto<public><native_callable>(TargetEntity: entity)<decides><reads>: void = external {}

    CanMergeIntoInternal<epic_internal><final><native>(TargetEntity: entity)<reads>: ?logic

    ChangeMaxStackSizeEvent<public><final><native>: listenable(change_max_stack_size_result) = external {}

    ChangeStackSizeEvent<public><final><native>: listenable(change_stack_size_result) = external {}

    # Attempts to merge this entity into the specified entity. Fails if entities
    # cannot be merged.
    #  If TargetAmount is specified, only that amount will try to be merged into
    #  this entity. By default, the entire stack will try to merge.
    #  If the specified amount is invalid, the merge will fail.
    MergeInto<public><native_callable>(
      TargetEntity: entity,
      ?TargetAmount: ?int = external {}
    )<transacts><decides>: void = external {}

    MergeIntoInternal<epic_internal><final><native>(TargetEntity: entity, TargetAmount: int)<transacts><decides>: int

    OnBeginSimulation<override>(): void = external {}

    OnEndSimulation<override>(): void = external {}

    # Sets the maximum stack size for this component. If NewMaxStackSize is
    # false, stack size is unlimited. If ClampStackSize is true, StackSize will
    # be clamped to NewMaxStackSize.
    SetMaxStackSize<public><final><native>(NewMaxStackSize: ?int, ?ClampStackSize: logic = external {})<transacts>: void

    # Sets the stack size of this component. If the provided stack size is
    # invalid, e.g. negative or exceeding MaxStackSize, stack size will
    # not change.
    SetStackSize<public><final><native>(NewStackSize: int)<transacts>: void

    Split<public><native_callable>(Amount: int)<transacts><decides>: entity

    @validator_ignore_access_specifiers
    var<private> HasChangedFields<epic_internal><native>: logic = external {}

    @replicated("RepNotify")
    @editable
    # The maximum amount this component can hold. If unset, it holds an
    # unlimited amount.
    var<private> MaxStackSize<public><native>: ?int = external {}

    @replicated("RepNotify")
    @editable_number(int) { MinValue := option { 1 } }
    # The current amount of this entity held in the stack.
    var<private> StackSize<public><native>: int = external {}
  }

  @experimental
  streaming_component<epic_internal><native> := class<final_super>(component) {
    @editable
    # Determines how the entity will stream its children on clients.
    ChildrenStreamingPolicy<epic_internal><native>: ?children_streaming_policy = external {}

    @editable
    # Determines how the entity will be streamed on clients with regards to
    # its parent.
    EntityStreamingPolicy<epic_internal><native>: ?entity_streaming_policy = external {}

    @editable
    # Determines the streaming distance at which the entity will be loaded on
    # clients, in meters.
    StreamingDistance<epic_internal><native>: ?float = external {}
  }

  # The results of a sweep query. See entity.FindSweepHits(). We will get one
  # sweep_hit for each intersection of any volume in SourceVolumes with any
  # other volume.
  sweep_hit<public><native> := struct<epic_internal> {
    # If TargetVolume is a polygonal object (mesh, convex hull, etc.) and the
    # contact point is on an edge or vertex, this is the most-opposing face
    # normal of the faces that share that edge or vertex. Otherwise it is the
    # same as HitNormal.
    ContactFaceNormal<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    # The normal on TargetVolume at the HitPosition.
    ContactNormal<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    # The point of contact between SourceVolume and TargetVolume.
    ContactPosition<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    # The source component and volume (query input). For compound inputs (like
    # an entity hierarchy) this will be a component/volume in that hierarchy.
    # The SourceGlobalTransform is the transform of SourceVolume at the start of
    # the sweep. For single volume inputs like a sphere, the volume and
    # transform are just the inputs to the sweep, and the component is false.
    SourceComponent<public><native>: ?component

    # The Distance along the sweep at which SourceVolume touches TargetVolume.
    SourceHitDistance<public><native>: float = external {}

    # The world-space translation (relative to SourceStartGlobalTransform) of
    # SourceVolume when it touches TargetVolume.
    SourceHitTranslation<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    # Handle to the mesh part on the source end of the hit
    SourceMeshHandle<public>: mesh_part_handle

    # The source volume transform at the start of the sweep.
    SourceStartGlobalTransform<public><native>: (/Verse.org/SpatialMath:)transform

    # The source volume (query input).
    SourceVolume<public><native>: collision_volume

    # The component that was hit by SourceVolume.
    TargetComponent<public><native>: component

    @available { MinUploadedAtFNVersion := 4300 }
    # Handle to the mesh part on the target end of the hit
    TargetMeshHandle<public>: mesh_part_handle

    # The volume that was hit by SourceVolume.
    TargetVolume<public><native>: collision_element
  }

  @experimental
  @deprecated { Message := "Use /Verse.org/SceneGraph/UI instead." }
  # Used to render a string at the location of this entity.
  #
  # Dependencies:
  #   * `transform_component` on the entity positions
  #     the `text_display_component`.
  text_display_component<epic_internal><native> := class<final_super>(component, enableable) {
    # Disable this object.
    Disable<native><override>(): void

    # Enable this object.
    Enable<native><override>(): void

    # Succeeds if the component is enabled, fails if it is disabled.
    IsEnabled<native><override>()<transacts><decides>: void

    OnAddedToSceneInternal<native><override>(): void

    OnInitializedInternal<native><override>(): void

    OnRemovingFromSceneInternal<native><override>(): void

    @editable
    @replicated("RepNotify")
    # The color with which to display the text.
    var Color<public><native>: color = external {}

    @editable
    @replicated("RepNotify")
    # The time in seconds for the text to fully fade in.
    var FadeInTime<epic_internal><native>: float = external {}

    @editable
    @replicated("RepNotify")
    # The time in seconds for the text to fully fade out.
    var FadeOutTime<epic_internal><native>: float = external {}

    @experimental
    @editable
    @replicated("RepNotify")
    # Message to be displayed on the entity.
    var Message<public><native>: message = external {}
  }

  # Describes discrete phases of a frame update. Subscribe to members of the
  # tick_events object to run code before or after the physics system has
  # updated your object, allowing you to affect or react to these updates.
  tick_events<public><native> := class<epic_internal> {
    DuringPhysics<epic_internal><native>: execution_listenable = external {}

    EndFrame<epic_internal><native>: execution_listenable = external {}

    EndPhysics<epic_internal><native>: execution_listenable = external {}

    # Listen `PostPhysics` to run your code after the physics system has updated
    # your object this frame.
    PostPhysics<public><native>: execution_listenable = external {}

    # Listen `PrePhysics` to run your code before the physics system has updated
    # your object this frame.
    PrePhysics<public><native>: execution_listenable = external {}

    StartPhysics<epic_internal><native>: execution_listenable = external {}
  }

  # Implemented by entities to select the origin mirrored by a
  # transform_component_bridge. If the entity doesn't select an origin, the
  # world's default origin for the actor is used. The selection is read when the
  # bridge binds and when its capsule is resized.
  transform_bridge_offset_interface<epic_internal><native> := interface {
    # Returns where the entity transform sits relative to the actor, or false to
    # leave the origin unspecified.
    GetTransformOrigin<protected><native_callable>()<reads>: ?transform_bridge_origin
  }

  # Verse path: /Verse.org/SceneGraph
  # Where the entity transform sits relative to the actor mirrored by
  # a transform_component_bridge.
  transform_bridge_origin<epic_internal><native> := enum {
    # The entity transform matches the actor transform; for a pawn, the middle
    # of its capsule.
    Center

    # The entity transform sits at the bottom of the actor's collision; for a
    # pawn, the bottom of its capsule.
    Ground
  }

  # Stores the transforms for an entity, which are used to position the entity.
  transform_component<public><native> := class<final><final_super>(component) {
    OnInitializedInternal<native><override>(): void

    OnUninitializingInternal<native><override>(): void

    # Current transform of the entity, globally referenced. Any value set at
    # construction will be overrridden with the calculation from the
    # Local Transform
    var GlobalTransform<public>: (/Verse.org/SpatialMath:)transform = external {}

    # LocalTransform to its parent/origin
    var LocalTransform<public>: (/Verse.org/SpatialMath:)transform = external {}

    # alternate origin than the default parent entity
    var Origin<public>: ?origin = external {}
  }

  @display_name("Translation Retarget")
  @experimental
  # Retargets bone translations using the per-bone retarget modes authored on
  # the target skeleton.
  translation_retarget_method<epic_internal><native> := class<epic_internal><final>(
    skeletal_animation_retarget_method
  ) {}

  @available { MinUploadedAtFNVersion := 4100 }
  @replicatable
  ue_collision_material<epic_internal><native> := struct<epic_internal><predicts> {
    DynamicFriction<native>: float = external {}

    FrictionCombineMode<native>: ue_phys_mat_combine_mode = external {}

    Restitution<native>: float = external {}

    RestitutionCombineMode<native>: ue_phys_mat_combine_mode = external {}

    SleepCounterThreshold<native>: int = external {}

    SleepingAngularThreshold<native>: float = external {}

    SleepingLinearThreshold<native>: float = external {}

    StaticFriction<native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4100 }
  ue_phys_mat_combine_mode<epic_internal><native> := enum<open> {
    EAvg

    EMax

    EMin

    EMultiply
  }

  @available { MinUploadedAtFNVersion := 4100 }
  ue_phys_sleep_type<epic_internal><native> := enum<open> {
    MaterialSleep

    NeverSleep
  }

  @available { MinUploadedAtFNVersion := 4000 }
  uncommon_rarity<public> := class<allocates>(common_rarity) {
    Color<override>: color = external {}
  }

  # The component responsible for managing Networked Physics Replication
  # for entities.
  vector_quantization<epic_internal><native> := enum<open> {
    RoundOneDecimal

    RoundTwoDecimals

    RoundWholeNumber
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @replicatable
  # A target entity paired with the weight it contributes to a
  # framing calculation.
  weighted_target_entity<epic_internal><native> := struct<concrete> {
    @editable
    Entity<public><native>: entity = external {}

    @editable
    Weight<public><native>: float = external {}
  }
}

# Verse path: /Verse.org
# Module import path: /Verse.org/Simulation
Simulation<public> := module {
  @available { MinUploadedAtFNVersion := 3800 }
  (Session: session).Environment<public><native>()<transacts>: session_environment

  # Returns the `session` corresponding to the current round.  The result can be
  # used with `weak_map` to implement global variables.
  # Note: may be changed in a future release to return a single instance per
  # game. Round-local behavior should not be relied upon.
  GetSession<public><native>()<reads>: session

  # Get the seconds that have elapsed since the world began simulating
  GetSimulationElapsedTime<public><native>()<transacts>: float

  (/Verse.org/Simulation:)MakeLocalizableValue<epic_internal>(Agent: agent): localizable_agent = external {}

  # Waits specified number of seconds and then resumes. If `Seconds` = 0.0 then
  # it waits until next tick/frame/update. If `Seconds` = Inf then it waits
  # forever and only calls back if canceled - such as via `race`. If `Seconds`
  # < 0.0 then it completes immediately and does not yield to other
  # aysnc expressions.
  # Waiting until the next update (0.0) is especially useful in a loop of a
  # coroutine that needs to do some work every update and this yields to other
  # coroutines so that it doesn't hog a processor's resources.
  # Waiting forever (Inf) will have any expression that follows never be
  # evaluated. Occasionally it is desireable to have a task never complete such
  # as the last expression in a `race` subtask where the task must never win the
  # race though it still may be canceled earlier.
  # Immediately completing (less than 0) is useful when you want programmatic
  # control over whether an expression yields or not.
  Sleep<public><native>(Seconds: float)<suspends>: void

  # Verse path: /Verse.org/Simulation
  # Module import path: /Verse.org/Simulation/Tags
  Tags<public> := module {
    # Succeeds if Left and Right are equal.
    Equals<epic_internal><native>(Left: tag, Right: tag)<transacts><decides>: void

    @deprecated { Message := "Part of the old `tag_container` API. To \"compare\" sets of tags use `tag_set` in combination with a setup of `[]castable_concrete_subtype(tag)`." }
    # Succeeds if all tags in Left are found in Right and all tags in Right are
    # found in Left.
    Equals<epic_internal><native>(Left: tag_container, Right: tag_container)<transacts><decides>: void

    @experimental
    # Returns the `tag` types selected in `TagTypeInfoContainer`, ready for use
    # with the `has_tags` queries.
    # Entries that do not name a valid, concrete `tag` type are skipped.
    GetTagTypes<epic_internal><native>(
      TagTypeInfoContainer: tag_type_info_container
    )<transacts>: []castable_concrete_subtype(tag)

    # Utility function to allow for easy construction from editor
    # exposable tag_type_info
    MakeTag<epic_internal><native>(TagTypeInfo: tag_type_info)<transacts><decides>: tag

    @deprecated { Message := "Part of the old `tag_container` API. Use `has_tags` via entity or the experimental `tag_set` instead.." }
    # Create a tag container from an array of tags.
    MakeTagContainer<epic_internal><native>(InTags: []tag)<transacts>: tag_container

    @deprecated { Message := "Part of the old `tag_container` API. Use the experimental `GetTagTypes` and the `has_tags` interface instead." }
    # Utility function to allow for easy construction from editor
    # exposable `tag_type_info_container`
    MakeTagContainer<epic_internal><native>(
      TagTypeInfoContainer: tag_type_info_container
    )<transacts><decides>: tag_container

    # Utility function to allow for easy construction from subclass
    MakeTagFromSubClass<epic_internal><native>(tag_type: subtype(tag))<transacts><decides>: tag

    # Get a string representation of the tag. Useful for debugging.
    (/Verse.org/Simulation/Tags:)ToString<epic_internal><native>(__dupe___unnamed_parameter_0: tag)<computes>: string

    @deprecated { Message := "Part of the old `tag_container` API. Use `has_tags` via entity or the experimental `tag_set` instead.." }
    # Returns abbreviated human readable Tag list. Useful for debugging.
    (/Verse.org/Simulation/Tags:)ToString<epic_internal><native>(
      __dupe___unnamed_parameter_0: tag_container
    )<computes>: string

    using { /Verse.org/Native }
    # An interface representing a mutable collection of tags.
    has_tags<public><native> := interface<epic_internal> {
      # Adds a `tag` instance to this container. Returns a `tag_key` that is
      # uniquely associated with the added instance.
      AddTag<public><native_callable>(Tag: tag)<transacts>: tag_key

      # Fails if at least one type in `tag_types` cannot be found in this
      # container, succeeds otherwise. Note that this means that if `tag_types`
      # is empty this call succeeds.
      ContainsAllTags<public><native_callable>(tag_types: []castable_subtype(tag))<decides><reads>: void

      # Succeeds if at least of the types in `tag_types` is found in this
      # container, fails otherwise. Note that this means that if `tag_types` is
      # empty this call fails.
      ContainsAnyTag<public><native_callable>(tag_types: []castable_subtype(tag))<decides><reads>: void

      # Succeeds if at least one tag of type `tag_type` is found in this
      # container, fails otherwise.
      ContainsTag<public><native_callable>(tag_type: castable_subtype(tag))<decides><reads>: void

      # Removes all tag instances of type `tag_type`, succeeds if at least one
      # instance was removed, fails otherwise.
      RemoveAllTags<public><native_callable>(tag_type: castable_subtype(tag))<transacts><decides>: void

      # Removes all tag instances that are not of type `tag_type`, succeeds if
      # at least one instance was removed, fails otherwise.
      RemoveAllTagsExcept<public><native_callable>(tag_type: castable_subtype(tag))<transacts><decides>: void

      # Removes all tag instances that are not of any of the types in
      # `tag_types`, succeeds if at least one instance was removed,
      # fails otherwise.
      RemoveAllTagsExcept<public><native_callable>(tag_types: []castable_subtype(tag))<transacts><decides>: void

      # Removes the tag instance associated with the `tag_key`, succeeds if an
      # instance was removed, fails otherwise.
      RemoveTag<public><native_callable>(Key: tag_key)<transacts><decides>: void
    }

    # A base type used for tagging objects in order to hierarchically evaluate
    # an objects classification.
    tag<public><native> := class<abstract><castable> {}

    @deprecated { Message := "`tag_container` is part of the old tag API. Use `has_tags` via entity or the experimental `tag_set` instead." }
    # A mutable collection of tags.
    tag_container<epic_internal><native> := class<concrete>(tag_view) {
      # Add the specified tag to the container.
      Add<epic_internal><native>(Tag: tag): void

      # Adds all the tags from one container to this container NOTE: From set
      # theory, this effectively is the union of the container this is called on
      # with TagsToAdd.
      Add<epic_internal><native>(TagsToAdd: []tag): void

      # Adds all the tags from one container to this container NOTE: From set
      # theory, this effectively is the union of the container this is called on
      # with TagsToAdd.
      Add<epic_internal><native>(TagsToAdd: tag_container): void

      # Returns a generator for the tags in this container. This is an expensive
      # operation since it will create new tag instances for all tags in the
      # container. Do preferably not use this function for anything else
      # than debugging.
      GetTags<epic_internal><native>()<transacts>: generator(tag)

      # Determine if TagToCheck is present in this container, also checking
      # against parent tags {"A.1"}.Has("A") will return True, {"A"}.Has("A.1")
      # will return False If TagToCheck is not Valid it will always
      # return False.
      Has<native><override>(TagToCheck: tag)<decides><reads>: void

      # Checks if this container contains ALL of the tags in the specified
      # container, also checks against parent tags
      # {"A.1","B.1"}.HasAll({"A","B"}) will return True,
      # {"A","B"}.HasAll({"A.1","B.1"}) will return False If InTags is
      # empty/invalid it will always return True, because there were no
      # failed checks.
      (/Verse.org/Simulation/Tags/tag_container:)HasAll<epic_internal><native>(
        InTags: tag_container
      )<decides><reads>: void

      # Checks if this container contains ALL of the tags in the specified
      # container, also checks against parent tags
      # {"A.1","B.1"}.HasAll({"A","B"}) will return True,
      # {"A","B"}.HasAll({"A.1","B.1"}) will return False If InTags is
      # empty/invalid it will always return True, because there were no
      # failed checks.
      (/Verse.org/Simulation/Tags/tag_view:)HasAll<native><override>(InTags: []tag)<decides><reads>: void

      # Checks if this container contains ANY of the tags in the specified
      # container, also checks against parent tags {"A.1"}.HasAny({"A","B"})
      # will return True, {"A"}.HasAny({"A.1","B"}) will return False If InTags
      # is empty/invalid it will always return False.
      (/Verse.org/Simulation/Tags/tag_container:)HasAny<epic_internal><native>(
        InTags: tag_container
      )<decides><reads>: void

      # Checks if this container contains ANY of the tags in the specified
      # container, also checks against parent tags {"A.1"}.HasAny({"A","B"})
      # will return True, {"A"}.HasAny({"A.1","B"}) will return False If InTags
      # is empty/invalid it will always return False.
      (/Verse.org/Simulation/Tags/tag_view:)HasAny<native><override>(InTags: []tag)<decides><reads>: void

      # Returns the number of explicitly added tags.
      Num<epic_internal><native>()<reads>: int

      # Remove the specified tag from the container.
      Remove<epic_internal><native>(Tag: tag)<decides>: void

      # Removes all tags in TagsToRemove from this container.
      Remove<epic_internal><native>(TagsToRemove: []tag): void

      # Removes all tags in TagsToRemove from this container.
      Remove<epic_internal><native>(TagsToRemove: tag_container): void

      # Remove all tags from the container. Will maintain slack by default.
      Reset<epic_internal><native>(): void

      # Remove all tags from the container. Update the amount of slack
      # pre-allocated for tags.
      ResetWithSlack<epic_internal><native>(slack: int): void
    }

    @import_as("/Script/VerseTags.FVerseTagInstanceContainer")
    tag_instance_container<epic_internal><native> := struct<concrete> {}

    @import_as("/*.FVerseTagKey")
    # A `tag_key` is the return value from adding a `tag` to a container
    # implementing the `has_tags` interface, and is used to selectively remove
    # such an instance from the same container.
    tag_key<public><native> := struct<internal><uht_comparable> {}

    @deprecated { Message := "`tag_search_criteria` is part of the old tag API. Use `FindCreativeObjectsWithTag` with a `tag` type instead." }
    # Advanced tag search criteria
    tag_search_criteria<public><native> := class {
      # Tags that may NOT be on the object. All items with these tags are
      # excluded from the search.
      ExclusionTags<public><native>: []tag = external {}

      # Tags that are used if no required tags are specified. These are treated
      # as if any of them will do.
      PreferredTags<public><native>: []tag = external {}

      # Tags required to be on the object.
      RequiredTags<public><native>: []tag = external {}

      # Flag to request sorting the results by tag.
      SortType<public><native>: tag_search_sort_type = external {}
    }

    tag_search_sort_type<public><native> := enum {
      Sorted

      Unsorted
    }

    @deprecated { Message := "Use `tag_type_info` instead." }
    # Deprecated alias, use `tag_type_info` instead.
    tag_selector<epic_internal> := tag_type_info

    @deprecated { Message := "Use `tag_type_info_container` instead." }
    # Deprecated alias, use `tag_type_info_container` instead.
    tag_selector_container<epic_internal> := tag_type_info_container

    @experimental
    # An experimental replacement for the `tag_container` class that uses the
    # new `has_tags` api. as well as the new underlying overridable serializaion
    # for tag instances.
    tag_set<epic_internal><native> := class(has_tags, diagnosable) {
      # Adds a `tag` instance to this container. Returns a `tag_key` that is
      # uniquely associated with the added instance.
      AddTag<native><override>(Tag: tag)<transacts>: tag_key

      # Fails if at least one type in `tag_types` cannot be found in this
      # container, succeeds otherwise. Note that this means that if `tag_types`
      # is empty this call succeeds.
      ContainsAllTags<native><override>(tag_types: []castable_subtype(tag))<decides><reads>: void

      # Succeeds if at least of the types in `tag_types` is found in this
      # container, fails otherwise. Note that this means that if `tag_types` is
      # empty this call fails.
      ContainsAnyTag<native><override>(tag_types: []castable_subtype(tag))<decides><reads>: void

      # Succeeds if at least one tag of type `tag_type` is found in this
      # container, fails otherwise.
      ContainsTag<native><override>(tag_type: castable_subtype(tag))<decides><reads>: void

      # Returns a human readable version of this `tag_set`.
      GetDiagnostic<override><native>()<reads>: diagnostic

      # Removes all tag instances of type `tag_type`, succeeds if at least one
      # instance was removed, fails otherwise.
      RemoveAllTags<native><override>(tag_type: castable_subtype(tag))<transacts><decides>: void

      # Removes all tag instances that are not of type `tag_type`, succeeds if
      # at least one instance was removed, fails otherwise.
      RemoveAllTagsExcept<native><override>(tag_type: castable_subtype(tag))<transacts><decides>: void

      # Removes all tag instances that are not of any of the types in
      # `tag_types`, succeeds if at least one instance was removed,
      # fails otherwise.
      RemoveAllTagsExcept<native><override>(tag_types: []castable_subtype(tag))<transacts><decides>: void

      # Removes the tag instance associated with the `tag_key`, succeeds if an
      # instance was removed, fails otherwise.
      RemoveTag<native><override>(Key: tag_key)<transacts><decides>: void
    }

    @import_as("/Script/VerseTags.FVerseTagTypeInfo")
    # Utility structure which allows users to select a tag when exposed
    # to editor
    tag_type_info<epic_internal><native> := struct<concrete> {}

    @import_as("/Script/VerseTags.FVerseTagTypeInfoContainer")
    # Utility structure which allows users to select a tag when exposed
    # to editor
    tag_type_info_container<epic_internal><native> := struct<concrete> {}

    @deprecated { Message := "`tag_view` is part of the old tag API. Use the `has_tags` interface instead." }
    # A queryable collection of tags.
    tag_view<public><native> := interface<epic_internal> {
      # Determine if TagToCheck is present in this container, also checking
      # against parent tags {"A.1"}.Has("A") will return True, {"A"}.Has("A.1")
      # will return False If TagToCheck is not Valid it will always
      # return False.
      Has<public>(TagToCheck: tag)<decides><reads>: void

      # Checks if this container contains ALL of the tags in the specified
      # container, also checks against parent tags
      # {"A.1","B.1"}.HasAll({"A","B"}) will return True,
      # {"A","B"}.HasAll({"A.1","B.1"}) will return False If InTags is
      # empty/invalid it will always return True, because there were no
      # failed checks.
      HasAll<public>(InTags: []tag)<decides><reads>: void

      # Checks if this container contains ANY of the tags in the specified
      # container, also checks against parent tags {"A.1"}.HasAny({"A","B"})
      # will return True, {"A"}.HasAny({"A.1","B"}) will return False If InTags
      # is empty/invalid it will always return False.
      HasAny<public>(InTags: []tag)<decides><reads>: void
    }
  }

  @hide_in_editor
  agent<public><native> := class<epic_internal><unique>(entity) {
    User<epic_internal><native>: ?user = external {}
  }

  @attribscope_class
  @attribscope_data
  @customattribhandler
  allow_self_reference<epic_internal> := class<computes>(attribute) {}

  category<epic_internal><constructor>(Category: string)<computes>: category_attribute = external {}

  @attribscope_class
  @attribscope_data
  @attribscope_function
  @customattribhandler
  category_attribute<epic_internal> := class<internal><computes>(attribute) {}

  clamp_max<epic_internal><constructor>(ClampMax: string)<computes>: clamp_max_attribute = external {}

  @attribscope_data
  @customattribhandler
  clamp_max_attribute<epic_internal> := class<internal><computes>(attribute) {}

  clamp_min<epic_internal><constructor>(ClampMin: string)<computes>: clamp_min_attribute = external {}

  @attribscope_data
  @customattribhandler
  clamp_min_attribute<epic_internal> := class<internal><computes>(attribute) {}

  class_and_subclass_group_names<epic_internal><constructor>(
    ClassGroupNames: string
  )<computes>: class_and_subclass_group_names_attribute = external {}

  @attribscope_class
  @attribscope_data
  @attribscope_function
  @customattribhandler
  class_and_subclass_group_names_attribute<epic_internal> := class<internal><computes>(attribute) {}

  display_name<epic_internal><constructor>(DisplayName: string)<computes>: display_name_attribute = external {}

  @attribscope_class
  @attribscope_data
  @attribscope_function
  @customattribhandler
  display_name_attribute<epic_internal> := class<internal><computes>(attribute) {}

  display_priority<epic_internal><constructor>(
    DisplayPriority: string
  )<computes>: display_priority_attribute = external {}

  @attribscope_class
  @attribscope_data
  @attribscope_function
  @customattribhandler
  display_priority_attribute<epic_internal> := class<internal><computes>(attribute) {}

  @attribscope_class
  @attribscope_struct
  @attribscope_data
  @customattribhandler
  editable<public> := class<computes>(attribute) {
    # The categories displayed in the editor.
    Categories<public>: []message = external {}

    EditInline<epic_internal>: logic = external {}

    # If true the editor ignores the field's access specifier, including
    # epic_internal, when deciding whether to show it. Verse code access
    # is unchanged.
    EditorIgnoreAccessSpecifiers<epic_internal>: logic = external {}

    # If true the property will only be displayed if epic developer
    # permission exist.
    EpicOnly<epic_internal>: logic = external {}

    # The short tooltip displayed in the editor.
    ShortToolTip<epic_internal>: message = external {}

    # The thumbnail shown in the content browser.
    ShowThumbnail<epic_internal>: logic = external {}

    # The tooltip displayed in the editor.
    ToolTip<public>: message = external {}
  }

  @attribscope_class
  @attribscope_struct
  @attribscope_data
  @customattribhandler
  editable_container<public> := class<final><computes>(editable) {
    # If true, allows reordering of the container elements in the editor.
    AllowReordering<public>: logic = external {}
  }

  editable_empty_message<epic_internal><localizes>: message = external {}

  @attribscope_class
  @attribscope_struct
  @attribscope_data
  @customattribhandler
  editable_non_concrete<epic_internal> := class<computes>(attribute) {
    EditInline<epic_internal>: logic = external {}
  }

  @attribscope_class
  @attribscope_struct
  @attribscope_data
  @customattribhandler
  editable_number<public>(t: type) := class<final><computes>(editable) {
    # The maximum value the editor allows.
    MaxValue<public>: ?t = external {}

    # The minimum value the editor allows.
    MinValue<public>: ?t = external {}

    (/Verse.org/Simulation/editable_number:)Simulation_editable_number_Variance<private>(): tuple(t, t, t) = external {}

    # Snap the spinbox to the nearest delta.
    SpinBoxDelta<public>: ?t = external {}
  }

  @attribscope_class
  @attribscope_struct
  @attribscope_data
  @customattribhandler
  editable_option<epic_internal>(t: type) := class<final><computes>(editable) {
    # The default value used when creating this value in the editor.
    DefaultValue<epic_internal>: ?t = external {}

    (/Verse.org/Simulation/editable_option:)Simulation_editable_option_Variance<private>(): tuple(t) = external {}
  }

  @attribscope_class
  @attribscope_struct
  @attribscope_data
  @customattribhandler
  editable_slider<public>(t: type) := class<final><computes>(editable) {
    # The maximum value of the editor slider.
    MaxValue<public>: ?t = external {}

    # The minimum value of the editor slider.
    MinValue<public>: ?t = external {}

    # Used to change how sensitive the field value is when moving the slider via
    # mouse cursor.
    MouseLinearDeltaSensitivity<public>: float = external {}

    MouseShiftMovePixelPerDelta<public>: float = external {}

    (/Verse.org/Simulation/editable_slider:)Simulation_editable_slider_Variance<private>(): tuple(
      t,
      t,
      t,
      t
    ) = external {}

    # The amount the slider moves for each step.
    SliderDelta<public>: ?t = external {}

    # Used to scale a slider exponentially. Common values are found within the
    # range of 1-20.
    SliderExponent<public>: ?t = external {}
  }

  @attribscope_class
  @attribscope_struct
  @attribscope_data
  @customattribhandler
  editable_text_box<public> := class<final><computes>(editable) {
    # The maximum length of the text.
    MaxLength<public>: int = external {}

    # True if the editor text box should support multiple lines.
    MultiLine<public>: logic = external {}
  }

  @attribscope_class
  @attribscope_struct
  @attribscope_data
  @customattribhandler
  editable_vector_number<public>(t: type) := class<final><computes>(editable) {
    # The maximum value allowed for each vector element.
    MaxComponentValue<public>: ?t = external {}

    # The minimum value allowed for each vector element.
    MinComponentValue<public>: ?t = external {}

    # Show the button that allows normalizing the vector.
    ShowNormalize<public>: logic = external {}

    # Show the button that allows locking the vector aspect ratio.
    ShowPreserveRatio<public>: logic = external {}

    (/Verse.org/Simulation/editable_vector_number:)Simulation_editable_vector_number_Variance<private>(): tuple(
      t,
      t,
      t
    ) = external {}

    # Snap the spinbox to the nearest delta.
    SpinBoxDelta<public>: ?t = external {}
  }

  @attribscope_class
  @attribscope_struct
  @attribscope_data
  @customattribhandler
  editable_vector_slider<public>(t: type) := class<final><computes>(editable) {
    # The maximum value allowed for each vector element.
    MaxComponentValue<public>: ?t = external {}

    # The minimum value allowed for each vector element.
    MinComponentValue<public>: ?t = external {}

    # Used to change how sensitive the field value is when moving the slider via
    # mouse cursor.
    MouseLinearDeltaSensitivity<public>: float = external {}

    MouseShiftMovePixelPerDelta<public>: float = external {}

    # Show the button that allows normalizing the vector.
    ShowNormalize<public>: logic = external {}

    # Show the button that allows locking the vector aspect ratio.
    ShowPreserveRatio<public>: logic = external {}

    (/Verse.org/Simulation/editable_vector_slider:)Simulation_editable_vector_slider_Variance<private>(): tuple(
      t,
      t,
      t,
      t
    ) = external {}

    # The amount the slider moves for each step.
    SliderDelta<public>: ?t = external {}

    # Used to scale a slider exponentially. Common values are found within the
    # range of 1-20.
    SliderExponent<public>: ?t = external {}
  }

  @attribscope_class
  @customattribhandler
  editor_type<epic_internal> := class<computes>(attribute) {}

  @attribscope_class
  @attribscope_data
  @customattribhandler
  experimental_always_overridden<epic_internal> := class<computes>(attribute) {}

  field<epic_internal><constructor>(FieldName: string)<computes>: field_attribute = external {}

  @attribscope_class
  @attribscope_data
  @customattribhandler
  field_attribute<epic_internal> := class<epic_internal><computes>(attribute) {
    Access<epic_internal>: string = external {}

    AccessScopes<epic_internal>: []string = external {}

    FieldName<epic_internal>: string
  }

  @attribscope_class
  @customattribhandler
  hide_in_editor<epic_internal> := class<computes>(attribute) {
    CVar<epic_internal>: string = external {}

    Hidden<epic_internal>: logic = external {}

    HideInDropDown<epic_internal>: logic = external {}
  }

  localizable_agent<epic_internal><native> := class(localizable_value) {
    Value<epic_internal><native>: agent
  }

  @hide_in_editor
  player<public><native> := class<epic_internal><unique><persistent><module_scoped_var_weak_map_key>(agent) {
    # Succeeds when this `player` may be used as a module-scoped `var`
    # `weak_map` key. This coincides with the corresponding player having joined
    # the game and not yet left. Using a `player` as a module-scope `var`
    # `weak_map` key when this method fails results in a runtime error.
    IsActive<public><native>()<decides><reads>: void
  }

  @predicts_compatible
  player_primitive_data_context<epic_internal><native> := class {
    Entity<epic_internal><native><predicts>: entity

    Player<epic_internal><native><predicts>: player

    UserData<epic_internal><native><predicts>: player_primitive_data_payload = external {}

    WriteFloat<epic_internal><native>(Index: int, Value: float)<predicts>: void

    WriteVector4<epic_internal><native>(Index: int, X: float, Y: float, Z: float, W: float)<predicts>: void
  }

  @predicts_compatible
  # This class is used for the per-player primitive data feature on
  # mesh_components. Users can derive from it and add <predicts> fields  and
  # access this user data in callbacks subscribed
  # to ComputePlayerPrimitiveDataEvent.
  player_primitive_data_payload<epic_internal><native> := class {
    PredictsTransport<epic_internal>()<predicts>: void = external {}

    SubscribeToEvent<epic_internal>(Event: subscribable_event_intrnl(tuple()))<transacts>: cancelable = external {}
  }

  using { /Verse.org/Native }
  # Type for which there is a single instance per round.  Use `GetSession` to
  # get the current round's `session` instance. May be used with `weak_map` to
  # implement global variables.
  # Note: may be changed in a future release to a single instance per game.
  # Round-local behavior should not be relied upon.
  session<public><native> := class<epic_internal><unique><module_scoped_var_weak_map_key> {}

  # Specifies what type of environment the current session is in.
  session_environment<public><native> := enum {
    # The current session is in an Edit environment for an experience, such as a
    # session started within UEFN.
    Edit

    # The current session is in a Live environment for an experience.
    Live

    # The current session is in a Private environment for an experience, such as
    # a playtest.
    Private
  }

  short_tool_tip<epic_internal><constructor>(ShortToolTip: string)<computes>: short_tool_tip_attribute = external {}

  @attribscope_class
  @attribscope_data
  @attribscope_function
  @customattribhandler
  short_tool_tip_attribute<epic_internal> := class<internal><computes>(attribute) {}

  team<public><native> := class<epic_internal><unique> {}

  tool_tip<epic_internal><constructor>(ToolTip: string)<computes>: tool_tip_attribute = external {}

  @attribscope_class
  @attribscope_data
  @attribscope_function
  @customattribhandler
  tool_tip_attribute<epic_internal> := class<internal><computes>(attribute) {}

  @attribscope_class
  @attribscope_data
  @customattribhandler
  transient<epic_internal> := class<computes>(attribute) {}

  ui_max<epic_internal><constructor>(UIMax: string)<computes>: ui_max_attribute = external {}

  @attribscope_data
  @customattribhandler
  ui_max_attribute<epic_internal> := class<internal><computes>(attribute) {}

  ui_min<epic_internal><constructor>(UIMin: string)<computes>: ui_min_attribute = external {}

  @attribscope_data
  @customattribhandler
  ui_min_attribute<epic_internal> := class<internal><computes>(attribute) {}

  units<epic_internal><constructor>(Unit: string)<computes>: units_attribute = external {}

  @attribscope_data
  @customattribhandler
  units_attribute<epic_internal> := class<internal><computes>(attribute) {}

  using { /Verse.org/SceneGraph }
  user<epic_internal><native> := class<epic_internal> {}
}

# Verse path: /Verse.org
# Module import path: /Verse.org/SpatialMath
SpatialMath<public> := module {
  # Returns `Rotation` if it does not contain `NaN`, `Inf` or `-Inf`.
  (Rotation: rotation).(/Verse.org/SpatialMath:)IsFinite<public><native>()<decides><converges><predicts>: rotation

  @available { MinUploadedAtFNVersion := 3600 }
  # Degrees version of GetAngleRadians
  (Rotation: rotation).GetAngleDegrees<public>()<reads><predicts>: float = external {}

  @available { MinUploadedAtFNVersion := 3600 }
  @vm_no_effect_token
  # Returns the radians of right-handed `rotation` around the axis of
  # `rotation`. See also `GetAxis`.
  (Rotation: rotation).GetAngleRadians<public><native>()<reads><converges><predicts>: float

  @vm_no_effect_token
  # Makes a `vector3` from the axis of `rotation` for an right-handed angle.
  # If `rotation` is nearly identity, this will return the +Forward axis. See
  # also `GetAngleRadians`.
  (Rotation: rotation).GetAxis<public><native>()<reads><converges><predicts>: vector3

  @available { MinUploadedAtFNVersion := 3600 }
  # Degrees version of `GetEulerRadians`.
  (Rotation: rotation).GetEulerDegrees<public>()<reads><predicts>: tuple(float, float, float) = external {}

  @available { MinUploadedAtFNVersion := 3600 }
  @vm_no_effect_token
  # Makes a `tuple(float, float, float)` with three elements:
  #  * *left axis* `rotation` in radians
  #  * *up axis* of `rotation` in radians
  #  * *forward axis* of `rotation` in radians
  # using the conventions of `MakeRotationEulerRadians`.
  (Rotation: rotation).GetEulerRadians<public><native>()<reads><converges><predicts>: tuple(float, float, float)

  # Makes a unit `vector3` pointing in the *forward* rotated direction.
  # This is equivalent
  # to: `vector3{Forward:=1.0, Left:=0.0, Up:=0.0} * Rotation`.
  (Rotation: rotation).GetForwardAxis<public>()<reads><predicts>: vector3 = external {}

  # Makes a unit `vector3` pointing in the *left* rotated direction.
  # This is equivalent
  # to: `vector3{Forward:=0.0, Left:=1.0, Up:=0.0} * Rotation`.
  (Rotation: rotation).GetLeftAxis<public>()<reads><predicts>: vector3 = external {}

  # Makes a unit `vector3` pointing in the *up* rotated direction.
  # This is equivalent
  # to: `vector3{Forward:=0.0, Left:=0.0, Up:=1.0} * Rotation`.
  (Rotation: rotation).GetUpAxis<public>()<reads><predicts>: vector3 = external {}

  @available { MinUploadedAtFNVersion := 3600 }
  @vm_no_effect_token
  # Degrees version of `GetYawPitchRollRadians`.
  (Rotation: rotation).GetYawPitchRollDegrees<public><native>()<reads><converges><predicts>: tuple(float, float, float)

  @available { MinUploadedAtFNVersion := 3600 }
  # Makes a `tuple(float, float, float)` with three elements:
  #  * *yaw* of `rotation` in radians
  #  * *pitch* of `rotation` in radians
  #  * *roll* of `rotation` in radians
  # using the conventions of `MakeRotationFromYawPitchRollRadians`.
  (Rotation: rotation).GetYawPitchRollRadians<public>()<reads><predicts>: tuple(float, float, float) = external {}

  @vm_no_effect_token
  # Makes a `rotation` by inverting `Rotation` such
  # that `ApplyRotation(Rotation, Rotation.Invert())) = IdentityRotation`.
  (Rotation: rotation).Invert<public><native>()<reads><converges><predicts>: rotation

  # Succeeds when each component of `V` is within `AbsoluteTolerance` of `0.0`.
  (V: vector3).(/Verse.org/SpatialMath:)IsAlmostZero<public>(
    AbsoluteTolerance: float
  )<computes><decides><predicts>: void = external {}

  # Returns `V` if all components are finite.
  # Fails if any of the components are not finite.
  (V: vector3).(/Verse.org/SpatialMath:)IsFinite<public>()<computes><decides><predicts>: vector3 = external {}

  # Returns the length of `V`.
  (V: vector3).Length<public>()<reads><predicts>: float = external {}

  # Returns the length of `V` as if `V.Up = 0.0`.
  (V: vector3).LengthForwardLeft<public>()<reads><predicts>: float = external {}

  # Returns the squared length of `V`.
  (V: vector3).LengthSquared<public>()<computes><predicts>: float = external {}

  # Returns the squared length of `V` as if `V.Up = 0.0`.
  (V: vector3).LengthSquaredForwardLeft<public>()<reads><predicts>: float = external {}

  # Makes a unit length `vector3` pointing in the same direction of `V`.
  (V: vector3).MakeUnitVector<public>()<reads><predicts>: vector3 = external {}

  @available { MinUploadedAtFNVersion := 3600 }
  # Degrees version of `AngularDistanceRadians`.
  AngularDistanceDegrees<public>(Rotation1: rotation, Rotation2: rotation)<reads><predicts>: float = external {}

  @available { MinUploadedAtFNVersion := 3600 }
  @vm_no_effect_token
  # Returns the smallest angular distance between `Rotation1` and `Rotation2`
  # in radians.
  AngularDistanceRadians<public><native>(Rotation1: rotation, Rotation2: rotation)<reads><converges><predicts>: float

  # Makes a unit `vector3` pointing in the positive Backward axis
  BackwardAxis<epic_internal>()<computes><predicts>: vector3 = external {}

  @available { MinUploadedAtFNVersion := 3600 }
  # Returns the right-handed cross product of `V1` and `V2`.
  CrossProduct<public>(V1: vector3, V2: vector3)<reads><predicts>: vector3 = external {}

  # Returns the left-handed cross product of `V1` and `V2`.
  CrossProductLeftHanded<public>(V1: vector3, V2: vector3)<reads><predicts>: vector3 = external {}

  # Returns radians from `Degrees`.
  DegreesToRadians<public>(Degrees: float)<reads><predicts>: float = external {}

  @vm_no_effect_token
  # Returns the distance between `Rotation1` and `Rotation2`. The result will
  # be between:
  #  * `0.0`, representing equivalent rotations and
  #  * `1.0` representing rotations which are 180 degrees apart (i.e., the
  #    shortest rotation between them is 180 degrees around some axis).
  Distance<public><native>(Rotation1: rotation, Rotation2: rotation)<reads><converges><predicts>: float

  # Returns the Euclidean distance between `V1` and `V2`.
  Distance<public>(V1: vector3, V2: vector3)<reads><predicts>: float = external {}

  # Returns the 2-D Euclidean distance between `V1` and `V2` by ignoring the
  # difference in `Up`.
  DistanceForwardLeft<public>(V1: vector3, V2: vector3)<reads><predicts>: float = external {}

  # Returns the squared Euclidean distance between `V1` and `V2`.
  DistanceSquared<public>(V1: vector3, V2: vector3)<reads><predicts>: float = external {}

  # Returns the squared 2-D Euclidean distance between `V1` and `V2` by ignoring
  # their difference in `Up`.
  DistanceSquaredForwardLeft<public>(V1: vector3, V2: vector3)<reads><predicts>: float = external {}

  # Returns the dot product of `V1` and `V2`.
  DotProduct<public>(V1: vector3, V2: vector3)<reads><predicts>: float = external {}

  # Makes a unit `vector3` pointing in the positive Down axis
  DownAxis<epic_internal>()<computes><predicts>: vector3 = external {}

  # Makes a unit `vector3` pointing in the positive Forward axis
  ForwardAxis<epic_internal>()<computes><predicts>: vector3 = external {}

  # Makes the identity `rotation`.
  IdentityRotation<public><native>()<converges><predicts>: rotation

  # Succeeds when each component of `V1` and `V2` are within `AbsoluteTolerance`
  # of each other.
  (/Verse.org/SpatialMath:)IsAlmostEqual<public>(
    V1: vector3,
    V2: vector3,
    AbsoluteTolerance: float
  )<computes><decides><predicts>: void = external {}

  # Makes a unit `vector3` pointing in the positive Left axis
  LeftAxis<epic_internal>()<computes><predicts>: vector3 = external {}

  # Used to linearly interpolate/extrapolate between `From` (when
  # `Parameter = 0.0`) and `To` (when `Parameter = 1.0`). Expects that all
  # arguments are finite.
  # Returns `From*(1 - Parameter) + To*Parameter`.
  (/Verse.org/SpatialMath:)Lerp<public>(
    From: vector3,
    To: vector3,
    Parameter: float
  )<reads><predicts>: vector3 = external {}

  @available { MinUploadedAtFNVersion := 3600 }
  # Degrees version of `MakeRotationRadians`
  MakeRotationDegrees<public>(Axis: vector3, Angle: float)<reads><predicts>: rotation = external {}

  @available { MinUploadedAtFNVersion := 3600 }
  # Degrees version of `MakeRotationFromEulerRadians`
  MakeRotationFromEulerDegrees<public>(
    LeftAxisAngle: float,
    UpAxisAngle: float,
    ForwardAxisAngle: float
  )<reads><predicts>: rotation = external {}

  @available { MinUploadedAtFNVersion := 3600 }
  @vm_no_effect_token
  # Makes a `rotation` by applying a post-rotation of `LeftAxisAngle` followed
  # by `UpAxisAngle` and then `ForwardAxisAngle `in that order. Right-handed
  # convention (e.g. a positive rotation around Up takes +Forward to Left).
  MakeRotationFromEulerRadians<public><native>(
    LeftAxisAngle: float,
    UpAxisAngle: float,
    ForwardAxisAngle: float
  )<reads><converges><predicts>: rotation

  @vm_no_effect_token
  # Degrees version of `MakeRotationFromYawPitchRollRadians`
  MakeRotationFromYawPitchRollDegrees<public><native>(
    YawAngle: float,
    PitchAngle: float,
    RollAngle: float
  )<reads><converges><predicts>: rotation

  @available { MinUploadedAtFNVersion := 3600 }
  # Makes a `rotation` by applying a pre-rotation of `YawAngle` followed by
  # `PitchAngle` and then `RollAngle`, in that order:
  #  * *yaw* is right-handed rotation about the Down axis,
  #  * *pitch* is right-handed rotation about the Right axis,
  #  * *roll* is right-handed rotation about the Forward axis.
  MakeRotationFromYawPitchRollRadians<public>(
    YawAngle: float,
    PitchAngle: float,
    RollAngle: float
  )<reads><predicts>: rotation = external {}

  @available { MinUploadedAtFNVersion := 3600 }
  @vm_no_effect_token
  # Makes a `rotation` from `Axis` and `Angle` in radians using a right-handed
  # sign convention (e.g. a positive rotation around Up takes Forward to Left).
  MakeRotationRadians<public><native>(Axis: vector3, Angle: float)<reads><converges><predicts>: rotation

  @vm_no_effect_token
  # Makes the smallest angular `rotation` from `InitialVector` to `FinalVector`
  # two vectors of arbitrary length such that:
  # `InitialVector * MakeShortestRotationBetween(InitialVector, FinalVector)
  # = FinalVector` and
  # `MakeShortestRotationBetween(InitialVector, FinalVector)?.GetAngleRadians()`
  # is as small as possible.
  MakeShortestRotationBetween<public><native>(
    InitialVector: vector3,
    FinalVector: vector3
  )<reads><converges><predicts>: rotation

  # Makes a `vector3` with all components `1.0`.
  Ones<epic_internal>()<computes><predicts>: vector3 = external {}

  # Returns degrees from `Radians`.
  RadiansToDegrees<public>(Radians: float)<reads><predicts>: float = external {}

  # Makes a `vector3` by inverting the `SurfaceNormal` component of `Direction`.
  ReflectVector<public>(Direction: vector3, SurfaceNormal: vector3)<reads><predicts>: vector3 = external {}

  # Makes a unit `vector3` pointing in the positive Right axis
  RightAxis<epic_internal>()<computes><predicts>: vector3 = external {}

  @vm_no_effect_token
  # Used to perform spherical linear interpolation between `From` (when
  # `Ratio = 0.0`) and `To` (when `Ratio = 1.0`). Expects `0.0 <= Ratio <= 1.0`.
  Slerp<public><native>(
    InitialRotation: rotation,
    FinalRotation: rotation,
    Ratio: float
  )<reads><converges><predicts>: rotation

  # Makes a `string` representation of `InTransform` where the result is on
  # the form.
  # `"{Translation = {ToString(`InTransform.Translation`)}, Rotation
  # = {ToString(`InTransform.Rotation`)},
  # Scale = {ToString(`InTransform.Scale`)}}".
  (/Verse.org/SpatialMath:)ToString<public>(InTransform: transform)<reads>: string = external {}

  # Makes a `string` representation of `rotation` in axis/degrees format with a
  # right-handed sign convention.
  # `ToString(MakeRotationRadians(vector3{Left:=0.0, Up:=0.0, Forward:=1.0},
  # PiFloat/2.0))` produces the string: `"{Axis = {Left=0.000000, Up=0.000000,
  # Forward=1.000000}, Angle = 90.000000}"`.
  (/Verse.org/SpatialMath:)ToString<public>(Rotation: rotation)<reads>: string = external {}

  # Makes a `string` representation of `V`.
  (/Verse.org/SpatialMath:)ToString<public>(V: vector3)<reads><predicts>: string = external {}

  # Makes a unit `vector3` pointing in the positive Up axis
  UpAxis<epic_internal>()<computes><predicts>: vector3 = external {}

  # Makes a `vector3` with all components `0.0`.
  Zero<epic_internal>()<computes><predicts>: vector3 = external {}

  @available { MinUploadedAtFNVersion := 3600 }
  @vm_no_effect_token
  # Apply a `PreRotation` to `PostRotation` as `v * PreRotation * PostRotation`.
  (/Verse.org/SpatialMath:)operator'*'<public><native>(
    PreRotation: rotation,
    PostRotation: rotation
  )<reads><converges><predicts>: rotation

  @vm_no_effect_token
  # Makes a `vector3` by applying `Rotation` to `Vector`.
  (/Verse.org/SpatialMath:)operator'*'<public><native>(
    Vector: vector3,
    Rotation: rotation
  )<reads><converges><predicts>: vector3

  # Makes a `vector3` by applying `InTransform` to `InVector`.
  (/Verse.org/SpatialMath:)operator'*'<public>(
    InVector: vector3,
    InTransform: transform
  )<reads><predicts>: vector3 = external {}

  # Makes a `vector3` by multiplying the components of `Right` by `Left`.
  (/Verse.org/SpatialMath:)operator'*'<public>(Left: float, Right: vector3)<computes><predicts>: vector3 = external {}

  # Makes a `vector3` by multiplying the components of `Left` by `Right`.
  (/Verse.org/SpatialMath:)operator'*'<public>(Left: vector3, Right: float)<computes><predicts>: vector3 = external {}

  # Makes a `vector3` by component-wise multiplication of `Left` and `Right`.
  (/Verse.org/SpatialMath:)operator'*'<public>(Left: vector3, Right: vector3)<computes><predicts>: vector3 = external {}

  # Makes a `vector3` by component-wise addition of `Left` and `Right`.
  (/Verse.org/SpatialMath:)operator'+'<public>(Left: vector3, Right: vector3)<computes><predicts>: vector3 = external {}

  # Makes a `vector3` by component-wise subtraction of `Right` from `Left`.
  (/Verse.org/SpatialMath:)operator'-'<public>(Left: vector3, Right: vector3)<computes><predicts>: vector3 = external {}

  # Makes a `vector3` by dividing the components of `Left` by `Right`.
  (/Verse.org/SpatialMath:)operator'/'<public>(Left: vector3, Right: float)<computes><predicts>: vector3 = external {}

  # Makes a `vector3` by component-wise division of `Left` by `Right`.
  (/Verse.org/SpatialMath:)operator'/'<public>(Left: vector3, Right: vector3)<computes><predicts>: vector3 = external {}

  # Makes a `vector3` by inverting the signs of `Operand`.
  (/Verse.org/SpatialMath:)prefix'-'<public>(Operand: vector3)<computes><predicts>: vector3 = external {}

  using { /Verse.org/Native }
  using { /Verse.org/Simulation }
  using { /Verse.org/Temporary/EpicGamesRestricted/Network }
  @replicatable
  @import_as("/*.FVRotation")
  # An abstract representation of an orientation change in 3d-space.
  rotation<public><native> := struct<concrete><predicts><uht_comparable> {}

  @replicatable
  @import_as("/*.FVTransform")
  # A combination of scale, rotation, and translation, applied in that order.
  transform<public><native> := struct<concrete><computes><predicts><uht_comparable> {
    @editable
    # The rotation of this `transform`.
    Rotation<public><native><predicts>: rotation = external {}

    @editable
    @units("x")
    # The scale of this `transform`.
    Scale<public><native><predicts>: vector3 = external {}

    @editable
    # The location of this `transform`.
    Translation<public><native><predicts>: vector3 = external {}
  }

  @replicatable
  @import_as("/*.FVVector3")
  # 3-dimensional vector with `float` components.
  vector3<public><native> := struct<concrete><computes><persistable><uht_comparable><predicts> {
    @editable
    # The Forward (was X) component of this vector.
    Forward<public><native><predicts>: float = external {}

    @editable
    # The Left (was -Y) component of this vector.
    Left<public><native><predicts>: float = external {}

    @editable
    # The Up (was Z) component of this vector.
    Up<public><native><predicts>: float = external {}
  }
}

# Verse path: /Verse.org
# Module import path: /Verse.org/StateMachine
StateMachine<public> := module {
  # Wether the leaves are the Parent state, or are a child of the Parent state.
  AreChildStatesOf<epic_internal><native>(Leaves: []state, Parent: state_container)<decides><reads>: void

  # Wether the Leaf is the Parent state, or is a child of the Parent state.
  IsChildStateOf<epic_internal><native>(Leaf: state, Parent: state_container)<decides><reads>: void

  state<epic_internal><native> := class<abstract><unique><final_super_base>(state_container) {
    # Called by the state machine (in correct order) when the state
    # is activated.
    OnEnter<public><native><native_callable>(): void

    # Called by the state machine (in correct order) when the state
    # is deactivated.
    OnExit<public><native><native_callable>(): void

    # The parent of the state.
    Parent<public><native>: state_container

    # Send a scene event to this state. OnReceive will be invoked propagating to
    # the child states. Consuming the event at any point will halt propagation.
    # A state that is not active at any point will halt propagation. Returns
    # true if any participant consumed the event.
    SendDown<public><final><native>(StateEvent: state_event): logic

    # Send a scene event to this state. OnReceive will be invoked propagating to
    # the parent's state. Consuming the event at any point will halt
    # propagation. A state that is not active at any point will halt
    # propagation. Returns true if any participant consumed the event.
    SendUp<public><final><native>(StateEvent: state_event): logic

    # Transition to the new leaf states, replacing all the active states child
    # of this state, and keeping the other leaves active.  Propagating from leaf
    # to root, OnExit will be invoked on active states that are not in the new
    # transition.  Then, propagating from root to leaf, OnEnter will be invoked
    # for the new states that were not previously activated.  Other transitions
    # can occur while invoking OnExit or in OnEnter.  The current OnExit or
    # OnEnter invocation will complete before the new transition executes.  The
    # previous transition will merge with the new transition. In case of
    # conflict, the new transition takes precedence.
    TransitionUnder<public><final>(Leaves: []state): void = external {}
  }

  state_container<epic_internal><native> := class<unique> {
    # Respond to a state event. Return true to consume the event and halt
    # propagation to the next state/state_machine.
    OnReceive<protected><native><native_callable>(StateEvent: state_event): state_receive_result
  }

  state_event<epic_internal><native> := interface {}

  state_machine<epic_internal><native> := class(state_container, diagnosable) {
    GetDiagnostic<override><native>()<reads>: diagnostic

    # Send a scene event to this state machine. OnReceive will be invoked from
    # the root states propagating to the child states. It uses the depth-first
    # pre-order algorithm for progapating the event. Consuming the event at any
    # point will halt propagation. Returns true if any participant consumed
    # the event.
    SendDown<public><final><native>(StateEvent: state_event): logic

    # Send a scene event to this state machine. OnReceive will be invoked on
    # each active leaf states on this state machine propagating to the parent's
    # state. It uses the depth-first post-order algorithm for progapating the
    # event. Consuming the event at any point will halt propagation. Returns
    # true if any participant consumed the event.
    SendUp<public><final><native>(StateEvent: state_event): logic

    # Transition to the new leaf states, replacing all the active states.
    # Propagating from leaf to root, OnExit will be invoked on active states
    # that are not in the new transition.  Then, propagating from root to leaf,
    # OnEnter will be invoked for the new states that were not previously
    # activated.  Other transitions can occur while invoking OnExit or in
    # OnEnter.  The current OnExit or OnEnter invocation will complete before
    # the new transition executes.  The previous transition will merge with the
    # new transition. In case of conflict, the new transition takes precedence.
    TransitionTo<public><final><native_callable>(Leaves: []state): void = external {}

    # Transition to the new leaf states, replacing all the active states child
    # of Parent state, and keeping the other leaves active.  Propagating from
    # leaf to root, OnExit will be invoked on active states that are not in the
    # new transition.  Then, propagating from root to leaf, OnEnter will be
    # invoked for the new states that were not previously activated.  Other
    # transitions can occur while invoking OnExit or in OnEnter.  The current
    # OnExit or OnEnter invocation will complete before the new transition
    # executes.  The previous transition will merge with the new transition. In
    # case of conflict, the new transition takes precedence.
    TransitionUnder<public><final>(Parent: state, Leaves: []state): void = external {}
  }

  state_receive_result<epic_internal><native> := enum {
    Consume

    Continue

    Preserve
  }

  state_tree_node<epic_internal><native> := struct {
    Children<public><native>: []state

    State<public><native>: state_container
  }
}

Temporary<public> := module {
  # Verse path: /Verse.org/Temporary
  # Module import path: /Verse.org/Temporary/EpicGamesRestricted
  EpicGamesRestricted<public> := module {
    # Module import path: /Verse.org/Temporary/EpicGamesRestricted/Network
    Network<public> := module {
      @attribscope_struct
      replicatable<epic_internal> := class<internal><computes>(attribute) {}

      replicated<epic_internal><constructor>(ReplicationArgs: string)<computes>: replicated_attribute = external {}

      @attribscope_data
      @customattribhandler
      replicated_attribute<epic_internal> := class<internal><computes>(attribute) {}
    }
  }
}

@available { MinUploadedAtFNVersion := 4200 }
# Module import path: /Verse.org/Timeline
Timeline<public> := module {
  @available { MinUploadedAtFNVersion := 4410 }
  MakeTimelineUpdateErrorResult<epic_internal><native_callable>(
    Interrupt: ?timeline_update_interrupt
  ): result(void, ?timeline_update_interrupt) = external {}

  @available { MinUploadedAtFNVersion := 4410 }
  MakeTimelineUpdateSuccessResult<epic_internal><native_callable>(): result(
    void,
    ?timeline_update_interrupt
  ) = external {}

  @available { MinUploadedAtFNVersion := 4410 }
  @experimental
  # A timeline is a 1-dimensional arrangement of elements that pertain to
  # specific times or ranges of time that define update behaviorbased on a given
  # update range or delta-time. `timeline` can only be updated with an explicit
  # range and has no discernable 'current'time or other state, allowing them to
  # be composed together.See `playable_timeline` for a timeline implementation
  # that supports playback.
  timeline<public><native> := class(timeline_base) {
    # Add an timeline element to this timeline.To be replaced by
    # AddDynamicField<timeline_element_field> once field reflection
    # is available.
    AddElement<public><final><native>(Element: timeline_element)<transacts><decides>: cancelable

    # End this timeline by calling End on any `timeline_element_span` that has
    # had `Begin` called on it, but has not been ended yet.An optional reason
    # can be provided, indicating why the timeline has ended.
    End<public><final><native>(Reason: ?timeline_finish_reason): void

    # Retrieve all the elements on this timeline
    GetElements<public><final><native>()<reads>: []timeline_element

    # Update this timeline by processing all elements for the specified range,
    # and any end events relating to elements that overlapped the previous
    # update range, but not the new range (if any).The provided range will be
    # dissected at the time of any `timeline_element_point` or
    # `timeline_element_span` Begin/End, with each dissection resulting in a
    # full update of the timelineEvents are raised in chronological order from
    # `Range.BeginTime` to `Range.EndTime`.Recursion/re-entrancy is supported
    # and well defined: outer calls to this function will be immediately
    # interrupted and return an error result,allowing timeline elements to
    # 'jump' to a different time and have the current update cycle
    # be interrupted.
    Update<public><final><native>(Range: timeline_update_range)<transacts>: result(void, ?timeline_update_interrupt)

    # Specifies the order of the first element that can possibly be updated in
    # this timeline. 0 if the timeline is empty.
    var<private> FirstElementOrder<public><native>: rational = external {}

    # Specifies the order of the last element that can possibly be updated in
    # this timeline. 0 if the timeline is empty.
    var<private> LastElementOrder<public><native>: rational = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @import_as("/Script/VerseTimeline.UVerseTimelineBase")
  timeline_base<epic_internal><native> := class {}

  @available { MinUploadedAtFNVersion := 4200 }
  # Abstract definition of any element that can be added to a timeline.See
  # timeline_element_point and timeline_element_span.
  timeline_element<public><native> := class<abstract>(timeline_element_base_cancelable) {
    @editable
    # Defines how this element's behavior should be ordered along with other
    # elements on the same timeline.Element Begin/Update functions are sorted in
    # ascending order using `Order`, while End functions are sorted in
    # descending order.
    Order<public><native>: rational = external {}
  }

  @import_as("/Script/VerseTimeline.UVerseTimelineElementBase")
  timeline_element_base<epic_internal><native> := class<epic_internal> {}

  timeline_element_base_cancelable<epic_internal><native> := class(timeline_element_base, cancelable) {
    Cancel<override>()<transacts>: void = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  # A timeline element that occupies a single point in time.Guaranteed to only
  # update once when updated with continuous update ranges.
  timeline_element_point<public><native> := class<abstract>(timeline_element) {
    @available { MinUploadedAtFNVersion := 4410 }
    @editable
    # Indicates whether this point should be updated when thetimeline is being
    # updated in a backwards direction
    CanUpdateBackwards<public><native>: logic = external {}

    @available { MinUploadedAtFNVersion := 4410 }
    @editable
    # Indicates whether this point should be updated when thetimeline is being
    # updated in a forwards direction
    CanUpdateForwards<public><native>: logic = external {}

    # Sets this point's time.
    SetTime<public><native>(NewTime: float)<transacts>: void

    @available { MinUploadedAtFNVersion := 4410 }
    # Called when the timeline is updated with a range that overlaps this
    # point.Returns an optional interrupt reason that prematurely terminates the
    # current update loop when set.
    Update<public><native><native_callable>(): ?timeline_update_interrupt

    @editable
    @editable {}
    # The time of this point. May be +/-Inf.NaN will never be updated
    # or queried.
    var<private> Time<public><native>: float
  }

  @available { MinUploadedAtFNVersion := 4200 }
  # A timeline element that spans a range of time.Begin/Update/End will be
  # called in that order for each element. For any given update of its owning
  # timeline, span events are called with the following semantics:    - End is
  # called on any elements that have ended this update    - For each element
  # existing at the current range, Begin is called (if necessary), then
  # UpdateZero-duration spans will never have Begin/Update/End called on
  # them.Therefore, spans are guaranteed to have at least one Update call
  # in-between a Begin and End call
  timeline_element_span<public><native> := class<abstract>(timeline_element) {
    @available { MinUploadedAtFNVersion := 4410 }
    # Called when the timeline's update range, specified by `Range` first enters
    # this element's spanReturns an optional interrupt reason that prematurely
    # terminates the current update when set.
    Begin<public><native><native_callable>(): ?timeline_update_interrupt

    @available { MinUploadedAtFNVersion := 4410 }
    # Called when this element will no longer update having previously had
    # `Begin` called.This may happen if an Update occurs that causes the time to
    # leave this span, or if the timeline itself is ended.If this span is being
    # ended by way of a call to `(timeline:)Update` with a well defined range,
    # `Range` specifies what was supplied, otherwise it is unset.`Reason`
    # specifies an optional reason for the element being ended, which includes
    # being interrupted or terminated prematurely.
    End<public><native><native_callable>(Reason: ?timeline_finish_reason): void

    # Called to modify the timeline's range by assigning its begin and
    # end times.
    SetRange<public><native>(NewBeginTime: float, NewEndTime: float)<transacts>: void

    @available { MinUploadedAtFNVersion := 4410 }
    # Called when the timeline is updated with a range that overlaps this span's
    # range.Returns an optional interrupt reason that prematurely terminates the
    # current update loop when set.
    Update<public><native><native_callable>(Range: timeline_update_range): ?timeline_update_interrupt

    @editable
    @editable {}
    # The time this span begins. Defaults to 0.0.Must be <> NaN and <= EndTime
    # in order for it to be updated or queriedMay be +/- Inf
    var<private> BeginTime<public><native>: float = external {}

    @editable
    @editable {}
    # The time this span ends. Defaults to Inf.Must be <> NaN and >= BeginTime
    # in order for it to be updated or queriedMay be +/- Inf.
    var<private> EndTime<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4410 }
  @experimental
  # Indicates that a timeline update was not run because the timeline is
  # currently being ended.
  timeline_end_in_progress_update_interrupt<public><native> := class(timeline_update_interrupt) {}

  using { /Verse.org/Native }
  using { /Verse.org/Simulation }
  @available { MinUploadedAtFNVersion := 4410 }
  # Base class for all finish reasons that are supplied to timeline.End.
  timeline_finish_reason<public><native> := class {}

  @available { MinUploadedAtFNVersion := 4410 }
  @experimental
  # Indicates that a timeline update was interrupted by a re-entrant
  # update call.
  timeline_reentrant_update_interrupt<public><native> := class(timeline_update_interrupt) {}

  @available { MinUploadedAtFNVersion := 4410 }
  # Class that indicates the reason behind why a timeline's update
  # was interrupted.
  timeline_update_interrupt<public><native> := class {}

  @available { MinUploadedAtFNVersion := 4410 }
  # Structure used to represent a playback range within a timeline, encoding
  # both the range and direction as two floatsNote that PreviousTime will be
  # >= CurrentTime when playing in reverse.+/- Inf are valid values.The presence
  # of any NaN is considered invalid. Such ranges will yield no new updates, and
  # will `End` any spans that have been Begun.
  timeline_update_range<public><native> := struct<computes> {
    # The current time. Note this can be <= EndTime when playing in reverse
    CurrentTime<public><native>: float

    # The start of the range. Note this can be >= EndTime when playing
    # in reverse
    PreviousTime<public><native>: float
  }
}

# Verse path: /Verse.org
# Module import path: /Verse.org/Verse
Verse<public> := module {
  @available { MinUploadedAtFNVersion := 3800 }
  @experimental
  # Succeeds if `element_type` is present in `InSet`.
  (InSet: classifiable_subset(t) where t: castable_subtype(k), k: type).Contains<public>(
    element_type: castable_subtype(k)
  )<decides><reads>: void = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @experimental
  # Succeeds if all the `element_types` are present in `InSet`.
  (InSet: classifiable_subset(t) where t: castable_subtype(k), k: type).ContainsAll<public>(
    element_types: []castable_subtype(k)
  )<decides><reads>: void = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @experimental
  # Succeeds if any of the `element_types` are present in `InSet`.
  (InSet: classifiable_subset(t) where t: castable_subtype(k), k: type).ContainsAny<public>(
    element_types: []castable_subtype(k)
  )<decides><reads>: void = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @experimental
  # Returns a new set that contains all the elements in `InSet` that are of
  # type `element_type`.
  (InSet: classifiable_subset(t) where t: castable_subtype(k), k: type).FilterByType<public><native>(
    element_type: castable_subtype(k)
  )<transacts>: classifiable_subset(t)

  @available { MinUploadedAtFNVersion := 3800 }
  @experimental
  # TEMPORARY. Succeeds if `element_type` is present in `InSet`.
  (InSet: classifiable_subset_var(t) where t: castable_subtype(k), k: type).Contains<epic_internal>(
    element_type: castable_subtype(k)
  )<decides><reads>: void = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @experimental
  # TEMPORARY. Succeeds if all the `element_types` are present in `InSet`.
  (InSet: classifiable_subset_var(t) where t: castable_subtype(k), k: type).ContainsAll<epic_internal>(
    element_types: []castable_subtype(k)
  )<decides><reads>: void = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @experimental
  # TEMPORARY. Succeeds if any of the `element_types` are present in `InSet`.
  (InSet: classifiable_subset_var(t) where t: castable_subtype(k), k: type).ContainsAny<epic_internal>(
    element_types: []castable_subtype(k)
  )<decides><reads>: void = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @experimental
  # TEMPORARY. Returns a new set that contains all the elements in `InSet` that
  # are of type `element_type`.
  (InSet: classifiable_subset_var(t) where t: castable_subtype(k), k: type).FilterByType<epic_internal>(
    element_type: castable_subtype(k)
  )<transacts>: classifiable_subset(t) = external {}

  @experimental
  # TEMPORARY. Adds `InElement` to `InSet` and returns a
  # `classifiable_subset_key` for removing that very element from `InSet` again.
  # This function will operate directly on classifiable_subset once
  # https://jira.it.epicgames.com/browse/SOL-7982 is complete.
  (InSet: classifiable_subset_var(t) where t: type).Add<epic_internal><native>(
    InElement: t
  )<transacts>: classifiable_subset_key(t)

  @experimental
  # TEMPORARY. Removes the element corresponding to `InKey` from `InSet`, fails
  # if the element was not present in `InSet` before trying to remove it. This
  # function will operate directly on classifiable_subset once
  # https://jira.it.epicgames.com/browse/SOL-7982 is complete.
  (InSet: classifiable_subset_var(t) where t: type).Remove<epic_internal><native>(
    InKey: classifiable_subset_key(t)
  )<transacts><decides>: void

  # Returns the first index whose element in `Input` equals `ElementToFind`.
  # Fails if ElementToFind does not exist in the array.
  (Input: []t where t: subtype(comparable)).Find<public>(ElementToFind: t)<computes><decides>: int = external {}

  # Makes an `array` by removing all elements that equal `ElementToRemove`
  # from `Input`.
  (Input: []t where t: subtype(comparable)).RemoveAllElements<public>(ElementToRemove: t)<computes>: []t = external {}

  # Makes an `array` by removing the element at the lowest index that equals
  # `ElementToRemove` from `Input`.
  # Fails if `Input` did not contain any instances of `ElementToRemove`.
  (Input: []t where t: subtype(comparable)).RemoveFirstElement<public>(
    ElementToRemove: t
  )<computes><decides>: []t = external {}

  # Makes an `array` by replacing all ranges of elements that equal
  # `ElementsToReplace` with `Replacement` in `Input`.
  # When there are multiple overlapping instances of `ElementsToReplace` in
  # `Input`, only the position with the lowest index is replaced.
  (Input: []t where t: subtype(comparable)).ReplaceAll<public>(
    ElementsToReplace: []t,
    Replacement: []t
  )<transacts>: []t = external {}

  # Makes an `array` by replacing all elements that equal `ElementToReplace`
  # with `ElementToReplaceWith` in `Input`.
  (Input: []t where t: subtype(comparable)).ReplaceAllElements<public>(
    ElementToReplace: t,
    ElementToReplaceWith: t
  )<computes>: []t = external {}

  # Makes an `array` by replacing the element at the lowest index that equals
  # `ElementToReplace` with `ElementToReplaceWith` in `Input`.
  # Fails if `Input` did not contain any instances of `ElementToReplace`.
  (Input: []t where t: subtype(comparable)).ReplaceFirstElement<public>(
    ElementToReplace: t,
    ElementToReplaceWith: t
  )<computes><decides>: []t = external {}

  # Makes an `array` by inserting `ElementsToInsert` into `Input` such that the
  # first element of `ElementsToInsert` is at `InsertionIndex`.
  (Input: []t where t: type).Insert<public>(
    InsertionIndex: int,
    ElementsToInsert: []t
  )<computes><decides>: []t = external {}

  @available { MinUploadedAtFNVersion := 4300 }
  # Returns the last element in `Input` if one exists.
  # Fails if `Input.Length = 0`.
  (Input: []t where t: type).Last<public>()<computes><decides>: t = external {}

  @available { MinUploadedAtFNVersion := 4300 }
  # Returns the element at the position `OffsetFromLast` before the last element
  # of `Input`.
  # Fails if Input.Length <= OffsetFromLast, or if OffsetFromLast is negative.
  (Input: []t where t: type).Last<public>(OffsetFromLast: int)<computes><decides>: t = external {}

  # Makes an `array` by removing `Input`'s elements from `StartIndex`
  # to `StopIndex-1`.
  # Succeeds if `0 <= StartIndex <= StopIndex <= Input.Length`.
  (Input: []t where t: type).Remove<public>(StartIndex: int, StopIndex: int)<computes><decides>: []t = external {}

  # Makes an `array` by removing the element at `IndexToRemove` from `Input`.
  # Succeeds if `0 <= IndexToRemove <= Input.Length-1`.
  (Input: []t where t: type).RemoveElement<public>(IndexToRemove: int)<computes><decides>: []t = external {}

  # Makes an `array` by replacing the element at `IndexToReplace` with
  # `ElementToReplaceWith` in `Input`.
  # Succeeds if `0 <= IndexToReplace <= Input.Length-1`.
  (Input: []t where t: type).ReplaceElement<public>(
    IndexToReplace: int,
    ElementToReplaceWith: t
  )<computes><decides>: []t = external {}

  # Makes an `array` containing `Input`'s elements from `StartIndex`
  # to `Input.Length-1`.
  # Succeeds if `0 <= StartIndex <= Input.Length`.
  (Input: []t where t: type).Slice<public>(StartIndex: int)<computes><decides>: []t = external {}

  # Makes an `array` containing `Input`'s elements from `StartIndex`
  # to `StopIndex-1`.
  # Fails unless `0 <= StartIndex <= StopIndex <= Input.Length`.
  (Input: []t where t: type).Slice<public>(StartIndex: int, StopIndex: int)<computes><decides>: []t = external {}

  # Succeeds if `Val` is within `AbsoluteTolerance` of `0.0`.
  (Val: float).IsAlmostZero<public>(AbsoluteTolerance: float)<computes><decides><predicts>: void = external {}

  # Returns `X` if `X` is finite.
  # Fails if `X` is one of:`
  #  * `+Inf`
  #  * `-Inf`
  #  * `NaN`
  (X: float).IsFinite<public>()<computes><decides><predicts>: float = external {}

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the inverse hyperbolic cosine of `X` if `1.0 <= X`.
  ArCosh<public><native>(X: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the inverse hyperbolic sine of `X` if `IsFinite(X)`.
  ArSinh<public><native>(X: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the inverse hyperbolic tangent of `X` if `IsFinite(X)`.
  ArTanh<public><native>(X: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the inverse cosine (arccosine) of `X` as a value in radians
  # if `-1.0 <= X <= 1.0`.
  ArcCos<public><native>(X: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the inverse sine (arcsine) of `X` as a value in radians
  # if `-1.0 <= X <= 1.0`.
  ArcSin<public><native>(X: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the inverse tangent (arctangent) of `X` as a value in radians
  # such that:`-PiFloat/2.0 <= ArcTan(x) <= PiFloat/2.0`.
  ArcTan<public><native>(X: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the angle in radians at the origin between a ray pointing to
  # `(X, Y)` and the positive `X` axis such
  # that `-PiFloat < ArcTan(Y, X) <= PiFloat`.
  # Returns `0.0` if `X=0.0 and Y=0.0`.
  ArcTan<public><native>(Y: float, X: float)<reads><predicts>: float

  # Returns whether the Verse code that called the currently-executing function
  # can access epic_internal definitions (i.e. is Epic-authored, or belongs to
  # an internal-user package).
  CanCallerAccessEpicInternal<epic_internal><native_callable>()<transacts>: logic = external {}

  CanCallerAccessEpicInternal_Impl<epic_internal><native>()<transacts>: logic

  # Returns the smallest `int` that is greater than or equal to `Val`.
  # Fails if `not IsFinite(Val)`.
  Ceil<public><native>(Val: float)<decides><reads><predicts>: int

  @rtfm_always_open
  # Constrains the value of `Val` between `A` and `B`. Robustly handles
  # different argument orderings.
  # Returns the median of `Val`, `A`, and `B`.
  Clamp<public><native>(Val: int, A: int, B: int)<computes><predicts>: int

  # Constrains the value of `Val` between `A` and `B`. Robustly handles
  # different argument orderings.
  # Returns the median of `Val`, `A`, and `B`, such that comparisons with `NaN`
  # operate as if `NaN > +Inf`.
  Clamp<public>(Val: float, A: float, B: float)<computes><predicts>: float = external {}

  using { /Verse.org/Concurrency }
  using { /Verse.org/Native }
  # Makes a flattened `array` by concatenating the elements of `Arrays`.
  Concatenate<public>(Arrays: [][]t where t: type)<computes>: []t = external {}

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the cosine of `X`, where `X` is interpreted as a value in radians,
  # if `IsFinite[X]`.
  # Returns `NaN` if `not IsFinite[X]`.
  Cos<public><native>(X: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the hyperbolic cosine of `X`.
  Cosh<public><native>(X: float)<reads><predicts>: float

  @available { MinUploadedAtFNVersion := 4100 }
  # Module import path: /Verse.org/Verse/Easing
  Easing<public> := module {
    using { /Verse.org/Native }
    @available { MinUploadedAtFNVersion := 4100 }
    @experimental
    # Make a cubic bezier interpolation function.
    CubicBezier<public><native>(
      X1: float,
      Y1: float,
      X2: float,
      Y2: float
    )<converges>: type { _(: float)<reads>: float }

    @available { MinUploadedAtFNVersion := 4100 }
    @experimental
    # Ease interpolation function. `Ease` animations start slowly, speed up,
    # then end slowly. The speed of the animation is slightly slower at the end
    # than the start.
    Ease<public><native_callable>(Value: float)<reads>: float = external {}

    @available { MinUploadedAtFNVersion := 4100 }
    @experimental
    # Ease-in interpolation function. `EaseIn` animations start slow, then speed
    # up towards the end.
    EaseIn<public><native_callable>(Value: float)<reads>: float = external {}

    @available { MinUploadedAtFNVersion := 4100 }
    @experimental
    # Ease-in-out interpolation function. `EaseInOut` animations are similar to
    # `Ease` but the start and end animation speed is symmetric.
    EaseInOut<public><native_callable>(Value: float)<reads>: float = external {}

    @available { MinUploadedAtFNVersion := 4100 }
    @experimental
    # Ease-out interpolation function. `EaseOut` animations start fast, then
    # slow down towards the end.
    EaseOut<public><native_callable>(Value: float)<reads>: float = external {}

    @available { MinUploadedAtFNVersion := 4100 }
    @experimental
    # Linear interpolation function. `Linear` animations move at a
    # constant speed.
    Linear<public><native_callable>(Value: float)<reads><predicts>: float = external {}
  }

  # Halts the Verse runtime with error `Message`.
  Err<public><native>(Message: string)<computes><predicts>: false

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the natural exponent of `X`.
  Exp<public><native>(X: float)<reads><predicts>: float

  # Returns the largest `int` that is less than or equal to `Val`.
  # Fails if `not IsFinite(Val)`.
  Floor<public><native>(Val: float)<decides><reads><predicts>: int

  @available { MinUploadedAtFNVersion := 3300 }
  # Return an immediate subclass of base_type that is <castable> and
  # <final_super> and is also shared with Instance. Otherwise failure.
  GetCastableFinalSuperClass<epic_internal><native>(
    base_type: type,
    Instance: base_type
  )<decides><reads>: castable_subtype(base_type)

  @available { MinUploadedAtFNVersion := 3300 }
  # Return an immediate subclass of base_type that is <castable> and
  # <final_super> and is also shared with sub_type. Otherwise failure.
  GetCastableFinalSuperClassFromType<epic_internal><native>(
    base_type: type,
    sub_type: subtype(base_type)
  )<decides><reads>: castable_subtype(base_type)

  # Returns the number of seconds since January 1, 1970 UTC, ignoring leap
  # seconds. I.e, this function implements Unix time. This function always
  # returns the same value within the same transaction.
  GetSecondsSinceEpoch<public><native>()<reads>: float

  # Returns the `int` that equals `Val` without the fractional part.
  # Fails if `not IsFinite(val)`.
  Int<public><native>(Val: float)<decides><reads><predicts>: int

  # Succeeds if `Val1` and `Val2` are within `AbsoluteTolerance` of each other.
  IsAlmostEqual<public>(
    Val1: float,
    Val2: float,
    AbsoluteTolerance: float
  )<computes><decides><predicts>: void = external {}

  @available { MinUploadedAtFNVersion := 4100 }
  # Makes a `message` by concatenating `Separator` between the elements
  # of `Messages`.
  Join<public><native>(Messages: []message, Separator: message)<transacts>: message

  # Makes a `string` by concatenating `Separator` between the elements
  # of `Strings`.
  Join<public><native>(Strings: []string, Separator: string)<computes><predicts>: string

  @vm_no_effect_token
  @rtfm_always_open
  # Used to linearly interpolate/extrapolate between `From` (when
  # `Parameter = 0.0`) and `To` (when `Parameter = 1.0`). Expects that all
  # arguments are finite.
  # Returns `From*(1 - Parameter) + To*Parameter`.
  Lerp<public><native>(From: float, To: float, Parameter: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the natural logarithm of `X`.
  Ln<public><native>(X: float)<reads><predicts>: float

  # Makes a `string` by localizing `Message` based on the current `locale`.
  Localize<public><native>(Message: message)<reads>: string

  # Returns the base `B` logarithm of `X`.
  Log<public>(B: float, X: float)<reads><predicts>: float = external {}

  @experimental
  # Constructs a `classifiable_subset` containing the `InElements`.
  MakeClassifiableSubset<public><native>(InElements: []t where t: type)<converges>: classifiable_subset(t)

  @experimental
  # TEMPORARY. Constructs a `classifiable_subset_var` containing
  # the `InElements`.
  MakeClassifiableSubsetVar<epic_internal><native>(
    InElements: []t where t: type
  )<reads><converges>: classifiable_subset_var(t)

  @available { MinUploadedAtFNVersion := 3800 }
  MakeError<public>(Result: error_type where error_type: type)<computes>: result(false, error_type) = external {}

  MakeLocalizableValue<epic_internal>(V: float): localizable_float = external {}

  MakeLocalizableValue<epic_internal>(V: int): localizable_int = external {}

  MakeLocalizableValue<epic_internal>(V: message): localizable_message = external {}

  MakeLocalizableValue<epic_internal>(V: string): localizable_string = external {}

  MakeMessageInternal<epic_internal><native>(K: string, D: string, S: [string]localizable_value)<converges>: message

  MakeMessageLiteral<epic_internal><native>(K: string, D: string)<converges>: message

  @available { MinUploadedAtFNVersion := 4300 }
  # Construct a new proxy listenable object by wrapping another listenable.
  MakeProxyListenable<public><native>(
    L: listenable(payload) where payload: type
  )<reads><converges>: proxy_listenable(payload)

  @available { MinUploadedAtFNVersion := 3800 }
  MakeSuccess<public>(
    Result: success_type where success_type: type
  )<computes>: result(success_type, false) = external {}

  # Returns the maximum of `X` and `Y` unless either are `NaN`.
  # Returns `NaN` if either `X` or `Y` are `NaN`.
  Max<public>(X: float, Y: float)<computes><predicts>: float = external {}

  # Returns the maximum of `X` and `Y`.
  Max<public>(X: int, Y: int)<computes><predicts>: int = external {}

  # Returns the minimum of `X` and `Y` unless either are `NaN`.
  # Returns `NaN` if either `X` or `Y` are `NaN`.
  Min<public>(X: float, Y: float)<computes><predicts>: float = external {}

  # Returns the minimum of `X` and `Y`.
  Min<public>(X: int, Y: int)<computes><predicts>: int = external {}

  @rtfm_always_open
  # Returns the remainder of `X/Y` as defined by Euclidean division, i.e.:
  #  * `Mod[X,Y] = X - Quotient(X/Y)*Y`
  #  * `0 <= Mod[X,Y] < Abs(Y)`
  # Fails if `Y=0`.
  Mod<public><native>(X: int, Y: int)<computes><decides><predicts>: int

  @vm_no_effect_token
  # Returns the next representable float after `From` in the direction of `To`:
  #  * `To` if `From = To`.
  #  * `NaN` if either `From` or `To` is `NaN`.
  #  * `Inf` or `-Inf` if the next value after the largest finite float in that
  #    direction is out of range.
  # Equivalent to `NextUp(From)` if `From < To`, or `NextDown(From)`
  # if `From > To`.
  NextAfter<epic_internal><native>(From: float, To: float)<computes><predicts>: float

  @vm_no_effect_token
  # Returns the next representable float less than `X`:
  #  * The smallest negative subnormal float if `X = 0.0`.
  #  * `-Inf` if `X` is `-Inf` or the most negative representable finite float.
  #  * `NaN` if `X` is `NaN`.
  # The result is exact, including subnormal results, which are never flushed to
  # zero. This is the IEEE 754 `nextDown` operation.
  NextDown<epic_internal><native>(X: float)<computes><predicts>: float

  @vm_no_effect_token
  # Returns the next representable float greater than `X`:
  #  * The smallest positive subnormal float if `X = 0.0`.
  #  * `Inf` if `X` is `Inf` or the most positive representable finite float.
  #  * `NaN` if `X` is `NaN`.
  # The result is exact, including subnormal results, which are never flushed to
  # zero. This is the IEEE 754 `nextUp` operation.
  NextUp<epic_internal><native>(X: float)<computes><predicts>: float

  # Pi, the ratio of the circumference of a circle to its diameter.
  PiFloat<public>: float = external {}

  @vm_no_effect_token
  @rtfm_always_open
  # Returns `A` to the power of `B`.
  Pow<public><native>(A: float, B: float)<reads><predicts>: float

  # Writes `Message` to a dedicated `Print` log while displaying it in `Color`
  # on the client screen for `Duration` seconds. By default, `Color` is
  # `NamedColors.White` and `Duration` is `2.0` seconds.
  Print<public><native>(
    Message: message,
    ?Duration: float = external {},
    ?Color: color = external {}
  )<transacts><predicts>: void

  using { /Verse.org/Colors }
  # Verse path: /Verse.org/Verse
  # Writes `Message` to a dedicated `Print` log while displaying it in `Color`
  # on the client screen for `Duration` seconds. By default, `Color` is
  # `NamedColors.White` and `Duration` is `2.0` seconds.
  Print<public><native>(
    Message: string,
    ?Duration: float = external {},
    ?Color: color = external {}
  )<transacts><predicts>: void

  # Writes `Message` to a dedicated `Print` log while displaying it in `Color`
  # on the client screen for `Duration` seconds. By default, `Color` is
  # `NamedColors.White` and `Duration` is `2.0` seconds.
  Print<public>(
    Message: diagnostic,
    ?Duration: float = external {},
    ?Color: color = external {}
  )<transacts>: void = external {}

  @rtfm_always_open
  # Returns the quotient `X/Y` as defined by Euclidean division, i.e.:
  #  * `Quotient[X/Y] = Floor[X/Y]` when `Y > 0`
  #  * `Quotient[X/Y] = Ceil[X/Y]` when `Y < 0`
  #  * `Quotient[X/Y] * Y + Mod[X,Y] = X`
  # Fails if `Y = 0`.
  Quotient<public><native>(X: int, Y: int)<computes><decides><predicts>: int

  # Returns `Val` rounded to the nearest `int`. When the fractional part of
  # `Val` is `0.5`, rounds to the nearest *even* `int` (per the IEEE-754 default
  # rounding mode).
  # Fails if `not IsFinite(Val)`.
  Round<public><native>(Val: float)<decides><reads><predicts>: int

  @available { MinUploadedAtFNVersion := 4300 }
  # Globally accessible clock object that returns the number of seconds  January
  # 1, 1970 UTC, ignoring leap seconds.
  SecondsSinceEpochClock<public>: clock = external {}

  # Returns the sign of `Val`:
  #  * `1.0` if `Val > 0.0`
  #  * `0.0` if `Val = 0.0`
  #  * `-1.0` if `Val < 0.0`
  #  * `NaN` if `Val = NaN`
  Sgn<public>(Val: float)<computes><predicts>: float = external {}

  # Returns the sign of `Val`:
  #   * `1` if `Val > 0`
  #  * `0` if `Val = 0`
  #  * `-1` if `Val < 0`
  Sgn<public>(Val: int)<computes><predicts>: int = external {}

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the sine of `X`, where `X` is interpreted as a value in radians,
  # if `IsFinite[X]`.
  # Returns `NaN` if `not IsFinite[X]`.
  Sin<public><native>(X: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the hyperbolic sine of `X`.
  Sinh<public><native>(X: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the square root of `X` if `X >= 0.0`.
  # Returns `NaN` if `X < 0.0`.
  Sqrt<public><native>(X: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the tangent of `X`, where `X` is interpreted as a value in radians,
  # if `IsFinite[X]`.
  # Returns `NaN` if `not IsFinite[X]`.
  Tan<public><native>(X: float)<reads><predicts>: float

  @vm_no_effect_token
  @rtfm_always_open
  # Returns the hyperbolic tangent of `X`.
  Tanh<public><native>(X: float)<reads><predicts>: float

  # Converts any Verse value into an opaque diagnostic message.
  ToDiagnostic<public><native>(Value: any)<reads><predicts>: diagnostic

  # Makes a `string` by converting `Character` to UTF-8 from UTF-32.
  ToString<epic_internal><native>(Character: char32)<computes><predicts>: string

  # Makes a `string` from `Character`.
  ToString<public><native>(Character: char)<computes><predicts>: string

  # Makes a `string` representation of `Val`.
  ToString<public><native>(Val: float)<reads><predicts>: string

  # Makes a printable `string` representation of `Val`.
  ToString<public><native>(Val: int)<computes><predicts>: string

  # Returns `String` without modification.
  ToString<public>(String: string)<computes><predicts>: string = external {}

  @cpp_name("::Eaccessor")
  accessor<epic_internal><native> := enum {
    Dummy
  }

  @cpp_name("verse::cancelable")
  # Implemented by classes that allow users to cancel an operation. For example,
  # calling `subscribable.Subscribe` with a callback returns a `cancelable`
  # object. Calling `Cancel` on the return object unsubscribes the callback.
  cancelable<public><native> := interface {
    # Prevents any current or future work from completing.
    Cancel<public><native_callable>()<transacts>: void
  }

  @experimental
  @cpp_name("verse::classifiable_subset")
  # A `classifiable_subset` is a container that holds a set of elements. A
  # classifiable_subset can hold multiple elements of the same type.
  classifiable_subset<public><native>(element_type: type) := class<internal><final><computes>(diagnosable) {
    # Temporary function for constraining variance correctly.
    CovarianceConstraint<protected>(): ?element_type = external {}

    GetDiagnostic<override><native>()<reads>: diagnostic

    (/Verse.org/Verse/classifiable_subset:)Verse_classifiable_subset_Variance<private>(): tuple(
      element_type,
      element_type,
      element_type
    ) = external {}
  }

  @experimental
  @cpp_name("verse::classifiable_subset_key")
  # A `classifiable_subset_key` is used to remove dynamically added elements
  # from a `classifiable_subset`. The returned key will also work in resulting
  # sets from usage of the `+` operator as well as `FilterByType`.
  classifiable_subset_key<epic_internal><native>(element_type: type) := class<internal><final><unique><transacts>(
    diagnosable
  ) {
    # Temporary function for constraining variance correctly.
    CovarianceConstraint<protected>(): ?element_type = external {}

    GetDiagnostic<override><native>()<reads>: diagnostic

    (/Verse.org/Verse/classifiable_subset_key:)Verse_classifiable_subset_key_Variance<private>(): tuple(
      element_type
    ) = external {}
  }

  @experimental
  @cpp_name("verse::classifiable_subset_var")
  # TEMPORARY. Acts as a wrapper class for a classifiable_subset until `ref`
  # keyword exists. This wrapper class will be removed once
  # https://jira.it.epicgames.com/browse/SOL-7982 is complete.
  classifiable_subset_var<epic_internal><native>(element_type: type) := class<internal><final><reads>(diagnosable) {
    GetDiagnostic<override>()<reads>: diagnostic = external {}

    # Returns the underlying `classifiable_subset`.
    Read<public><native>()<reads>: classifiable_subset(element_type)

    (/Verse.org/Verse/classifiable_subset_var:)Verse_classifiable_subset_var_Variance<private>(
      : element_type
    ): tuple(element_type) = external {}

    # Writes `InSet` to the underlying `classifiable_subset`.
    Write<public><native>(InSet: classifiable_subset(element_type))<writes>: void
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @cpp_name("verse::clock")
  # A clock is an object that represents a current time.
  clock<public><native> := interface<epic_internal><computes> {
    @available { MinUploadedAtFNVersion := 4300 }
    # Get the current time from this clock
    GetSeconds<public>()<reads>: float
  }

  @cpp_name("verse::diagnosable")
  # Provides a hook for class-specific ToDiagnostic behavior; ToDiagnostic will
  # call this interface when provided a class that implements it.
  diagnosable<epic_internal><native> := interface<computes> {
    GetDiagnostic<epic_internal><native_callable>()<reads>: diagnostic
  }

  @cpp_name("verse::diagnostic")
  @predicts_compatible
  # An opaque diagnostic message that only shows up in diagnostic logs. The
  # format of the diagnostic may change at any time without warning and may not
  # be inspected by Verse code.
  diagnostic<public><native> := class<epic_internal><computes>(diagnosable) {
    GetDiagnostic<override>()<reads>: diagnostic = external {}

    String<epic_internal><native>: string
  }

  @cpp_name("verse::disposable")
  # Implemented by classes whose instances have limited lifetimes.
  disposable<public><native> := interface {
    # Cleans up this object.
    Dispose<public>(): void
  }

  @cpp_name("verse::enableable")
  # Implemented by classes whose instances can be enabled and disabled.
  enableable<public><native> := interface<public> {
    # Disable this object.
    Disable<public>(): void

    # Enable this object.
    Enable<public>(): void

    # Succeeds if the object is enabled, fails if it’s disabled.
    IsEnabled<public>()<transacts><decides>: void
  }

  @cpp_name("verse::event")
  # A *recurring*, successively signaled parametric `event` with a `payload`
  # allowing a simple mechanism to coordinate between concurrent tasks.
  event<public><native>(t: type) := class(
    event_base_intrnl,
    signalable(t),
    awaitable(t),
    @available { MinUploadedAtFNVersion := 4300 }
    listenable(t)
  ) {
    # Suspends the current task until another task calls `Signal`.
    # If called during another invocation of `Signal`, the the task will still
    # suspend and resume during the next call to `Signal`.
    Await<native><override>()<suspends>: t

    # Concurrently resumes the tasks that were suspended by `Await` calls before
    # this call to `Signal`.
    #
    # Tasks are resumed in the order they were suspended. Each task will perform
    # as much work as it can until it encounters a blocking call, whereupon it
    # will transfer control to the next suspended task.
    Signal<native><override>(Val: t): void

    @available { MinUploadedAtFNVersion := 4300 }
    # Registers `Callback` to be invoked each time `Signal` is called.
    # Call `Cancel` on the returned `cancelable` to unregister `Callback`.
    Subscribe<native><override>(Callback: type { _(: t): void })<transacts>: cancelable

    (/Verse.org/Verse/event:)Verse_event_Variance<private>(: t): tuple(t, t) = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    (/Verse.org/Verse/event:)Verse_event_Variance_Inherited<private>(: t): tuple(t, t, t) = external {}
  }

  # A *recurring*, successively signaled event allowing a simple mechanism to
  # coordinate between concurrent tasks.
  event<public>() := event(tuple())

  @cpp_name("verse::event_base_intrnl")
  @predicts_compatible
  event_base_intrnl<epic_internal><native> := class {}

  @cpp_name("verse::invalidatable")
  # Implemented by classes whose instances can become invalid at runtime.
  invalidatable<public><native> := interface(disposable) {
    # Succeeds if this object is still valid.
    IsValid<public>()<transacts><decides>: void
  }

  @cpp_name("verse::listenable")
  # A parametric interface combining `awaitable` and `subscribable`.
  listenable<public><native>(payload: type) := interface(awaitable(payload), subscribable(payload)) {
    @available { MinUploadedAtFNVersion := 4210 }
    (/Verse.org/Verse/listenable:)Verse_listenable_Variance_Inherited<private>(): tuple(
      payload,
      payload,
      payload
    ) = external {}
  }

  # A parameterless interface combining `awaitable` and `subscribable`.
  listenable<public>() := listenable(tuple())

  @cpp_name("verse::locale")
  # Used for message localization.
  locale<public><native> := struct<epic_internal> {}

  @cpp_name("verse::localizable_float")
  localizable_float<epic_internal><native> := class<internal>(localizable_value) {}

  @cpp_name("verse::localizable_int")
  localizable_int<epic_internal><native> := class<internal>(localizable_value) {}

  @cpp_name("verse::localizable_message")
  localizable_message<epic_internal><native> := class<internal>(localizable_value) {}

  @cpp_name("verse::localizable_string")
  localizable_string<epic_internal><native> := class<internal>(localizable_value) {}

  @cpp_name("verse::localizable_value")
  localizable_value<epic_internal><native> := class {}

  @cpp_name("verse::message")
  @ignore_constructor_access_specifier
  # A localizable text message.
  message<public><native> := class<epic_internal> {
    @validator_ignore_access_specifiers
    DefaultText<epic_internal><native>: string = external {}

    @validator_ignore_access_specifiers
    Key<epic_internal><native>: string = external {}

    @validator_ignore_access_specifiers
    Substitutions<epic_internal><native>: [string]localizable_value = external {}
  }

  using { /Verse.org/Temporary/EpicGamesRestricted/Network }
  @available { MinUploadedAtFNVersion := 4100 }
  # Implemented by classes to provide a method for modification evaluation.
  modifier<public><native>(t: type) := interface<computes> {
    Evaluate<public><native_callable>(InValue: t)<reads>: t

    (/Verse.org/Verse/modifier:)Verse_modifier_Variance<private>(: t): tuple(t) = external {}
  }

  @available { MinUploadedAtFNVersion := 4100 }
  # Modifier stacks provide an ordered application of modifiers.
  modifier_stack<public><native>(t: type) := class(modifier(t)) {
    # Add a Modifier to the end of the stack, so it is evaluated after all
    # existing modifiers.
    # Returns a cancelable which can be used to remove Modifier from the stack.
    AddModifier<public>(Modifier: modifier(t))<transacts>: cancelable = external {}

    AddModifierToStart<epic_internal><native>(Modifier: modifier(t))<transacts>: cancelable

    # Returns a t which is the input evaluated against each modifier in the
    # stack, executed in stack order.
    Evaluate<override>(InValue: t)<reads>: t = external {}

    (/Verse.org/Verse/modifier_stack:)Verse_modifier_stack_Variance<private>(
      : t,
      : t,
      : t,
      : t,
      : t
    ): tuple(t, t, t, t, t) = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    (/Verse.org/Verse/modifier_stack:)Verse_modifier_stack_Variance_Inherited<private>(: t): tuple(t) = external {}

    @replicated("RepNotify")
    @editable
    var Entries<epic_internal><native>: []modifier_stack_entry = external {}
  }

  @available { MinUploadedAtFNVersion := 4100 }
  modifier_stack_entry<epic_internal><native> := class<epic_internal>(cancelable) {
    Cancel<override>()<transacts>: void = external {}

    @replicated("RepNotify")
    @editable
    Modifier<epic_internal><native>: modifier(any)

    @replicated("")
    Stack<epic_internal><native>: modifier_stack(any)
  }

  @experimental
  # TEMPORARY. Returns a new set that is the union of all elements in `InSetL`
  # set and `InSetR`.
  operator'+'<epic_internal>((
    InSetL: classifiable_subset_var(t),
    InSetR: classifiable_subset_var(t)
  ) where t: type)<transacts>: classifiable_subset(t) = external {}

  @experimental
  # Returns a new set that is the union of all elements in `InSetL` set
  # and `InSetR`.
  operator'+'<public><native>((
    InSetL: classifiable_subset(t),
    InSetR: classifiable_subset(t)
  ) where t: type)<transacts>: classifiable_subset(t)

  # Concatenates two diagnostic messages.
  operator'+'<public>(Lhs: diagnostic, Rhs: diagnostic)<computes>: diagnostic = external {}

  # Concatenates a diagnostic message with a normal string, yielding a
  # diagnostic message.
  operator'+'<public>(Lhs: diagnostic, Rhs: string)<computes>: diagnostic = external {}

  # Concatenates a normal string with a diagnostic message, yielding a
  # diagnostic message.
  operator'+'<public>(Lhs: string, Rhs: diagnostic)<computes>: diagnostic = external {}

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  @cpp_name("verse::playable")
  # This interface describes any abstract playable object in Verse that has
  # Play/Pause/Resume/Stop semantics
  playable<public><native> := interface {
    # Pause updating. Calling Pause() when IsPaused = true should do nothing.
    Pause<public>(): void

    # Called after the playable transitions from `not IsPaused` to `IsPaused`.
    PauseEvent<public><final>: listenable(tuple()) = external {}

    # Begin updating from the starting state. Subsequent calls to Play()
    # should restart.
    Play<public>(): void

    # Called after the playable transitions from `not IsPlaying` to `IsPlaying`.
    PlayEvent<public><final>: listenable(tuple()) = external {}

    # Resume updating. Calling Resume() when IsPaused = false should do nothing.
    Resume<public>(): void

    # Called after the playable transitions from `IsPaused` to `not IsPaused`.
    ResumeEvent<public><final>: listenable(tuple()) = external {}

    # Internal event used to signal when this playable has been paused
    SignalablePauseEvent<protected><final>: event(tuple()) = external {}

    # Internal event used to signal when this playable has begun playing
    SignalablePlayEvent<protected><final>: event(tuple()) = external {}

    # Internal event used to signal when this playable has been resumed
    SignalableResumeEvent<protected><final>: event(tuple()) = external {}

    # Internal event used to signal when this playable has been stopped
    SignalableStopEvent<protected><final>: event(playable_stop_reason) = external {}

    # Pause, and reset to the initial state.
    # Should pass the `Explicit` reason to the `StopEvent`.
    # Should do nothing if `not IsPlaying`.
    Stop<public>(): void

    # Called when updating when the playable has finished or `Stop` has
    # been called.
    # Supplies a reason for stopping, such as "finished" or
    # "stopped explicitly".
    StopEvent<public><final>: listenable(playable_stop_reason) = external {}

    # Indicates whether this playable is currently paused.
    var<protected> IsPaused<public>: logic = external {}

    # Indicates whether this playable is currently playing.
    var<protected> IsPlaying<public>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Enum used to describe why a playable stopped.
  playable_stop_reason<public> := enum<open> {
    # Stopped because Stop() was called.
    Explicit

    # Stopped when naturally finished.
    Finished
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @cpp_name("verse::proxy_listenable")
  # A listenable class that proxies to an inner implementation to
  # prevent casting.
  proxy_listenable<public><native>(payload: type) := class<internal>(listenable(payload)) {
    # Await the signal of the underlying listenable.Identical in behavior to
    # awaiting the underlying listenable directly if it were accessible.
    Await<override>()<suspends>: payload = external {}

    # Subscribe to the underlying listenable with the specified
    # callback.Identical in behavior to subscribing to the underlying listenable
    # directly if it were accessible.
    Subscribe<override>(Callback: type { _(: payload): void })<transacts>: cancelable = external {}

    (/Verse.org/Verse/proxy_listenable:)Verse_proxy_listenable_Variance<private>(): tuple(
      payload,
      payload
    ) = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    (/Verse.org/Verse/proxy_listenable:)Verse_proxy_listenable_Variance_Inherited<private>(): tuple(
      payload,
      payload,
      payload
    ) = external {}
  }

  @available { MinUploadedAtFNVersion := 3800 }
  @cpp_name("verse::result")
  # Implemented by classes that provide a result for an operation, which can
  # fail or be successful
  result<public><native>(success_type: type, error_type: type) := interface<internal><computes> {
    # Returns the error data of the specified type.
    GetError<public><native_callable>()<computes><decides>: error_type

    # Returns the success data of the specified type.
    GetSuccess<public><native_callable>()<computes><decides>: success_type

    (/Verse.org/Verse/result:)Verse_result_Variance<private>(): tuple(success_type, error_type) = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Internal object that represents a clock as the number of seconds since
  # January 1, 1970 UTC via `GetSecondsSinceEpoch`.
  seconds_since_epoch_clock<epic_internal> := class<computes>(clock) {
    GetSeconds<override>()<reads>: float = external {}
  }

  @cpp_name("verse::showable")
  # Implemented by classes whose instances can change visibility to be shown
  # or hidden.
  showable<public><native> := interface {
    # Set this value to hide or show the class.
    var Show<public>: logic
  }

  @cpp_name("verse::signalable")
  # A parametric interface implemented by events with a `payload` that can
  # be signaled.
  # Can be used with `awaitable`, `subscribable`, or both (see: `listenable`).
  signalable<public><native>(payload: type) := interface {
    # Concurrently resumes the tasks waiting for this event in `awaitable.Await`
    # and synchronously invokes any callbacks added to this event
    # by `subscribable.Subscribe`.
    Signal<public><native_callable>(Val: payload): void

    (/Verse.org/Verse/signalable:)Verse_signalable_Variance<private>(: payload): tuple() = external {}
  }

  @cpp_name("verse::subscribable")
  # A parametric interface implemented by events with a `payload` that can be
  # subscribed to.
  # Matched with `signalable.`
  subscribable<public><native>(t: type) := interface {
    # Registers `Callback` to be invoked on matching calls to `signable.Signal`.
    # Returns an unsubscriber object. Call `cancelable.Cancel` on the
    # unsubscriber to unregister `Callback`.
    Subscribe<public>(Callback: type { _(: t): void })<transacts>: cancelable

    (/Verse.org/Verse/subscribable:)Verse_subscribable_Variance<private>(): tuple(t) = external {}
  }

  # A parameterless interface implemented by events that can be subscribed to.
  subscribable<public>() := subscribable(tuple())

  subscribable_event_intrnl<epic_internal>() := subscribable_event_intrnl(tuple())

  @cpp_name("verse::subscribable_event_intrnl")
  subscribable_event_intrnl<epic_internal><native>(t: type) := class(event(t), listenable(t)) {
    Signal<native><override>(Val: t)<predicts>: void

    # Registers `Callback` to be invoked each time `Signal` is called.
    # Call `Cancel` on the returned `cancelable` to unregister `Callback`.
    Subscribe<native><override>(Callback: type { _(: t): void })<transacts>: cancelable

    (/Verse.org/Verse/subscribable_event_intrnl:)Verse_subscribable_event_intrnl_Variance<private>(
      : t
    ): tuple(t) = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    (/Verse.org/Verse/subscribable_event_intrnl:)Verse_subscribable_event_intrnl_Variance_Inherited<private>(
      : t
    ): tuple(t, t, t) = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  # A `playable` timer whose seconds advance from `StartSeconds` toward
  # `EndSeconds`, driven by a `ReferenceClock`, and scaled by `PlayRate`.
  # Example usage:
  #   `TenSecondCountdown := timer{ ReferenceClock:= SecondsSinceEpochClock, StartSeconds := 10.0, EndSeconds := 0.0 }`
  #   `OneMinuteTimer := timer{ ReferenceClock:= SecondsSinceEpochClock, EndSeconds := 60.0 }
  timer<public> := class(clock, playable) {
    @available { MinUploadedAtFNVersion := 4410 }
    # Returns the number of seconds remaining before this timer reaches
    # EndSeconds, accounting for play direction but not PlayRate.If GetSeconds()
    # is beyond EndSeconds in the direction of (StartSeconds -> EndSeconds), a
    # negative value will be returned.
    GetRemainingSeconds<public><final>()<reads>: float = external {}

    # Returns the current position of the timer.
    # If the timer is stopped or has never played, the value is `StartSeconds`.
    GetSeconds<final><override>()<reads>: float = external {}

    @available { MinUploadedAtFNVersion := 4410 }
    @experimental
    # Makes a new event that is signaled at a regular `Interval` seconds
    # interval, starting at `BeginTime` and ending at `EndTime`. This timer's
    # `GetSeconds()` will report precisely when the event is signaled.
    # `BeginTime` and `EndTime` are measured from their respective anchors,
    # where positive values define an offset into the timer's range (the same as
    # `MakeSecondsEvent`). If `EndTime` < `BeginTime`, the interval is defined
    # starting at `BeginTime` the backwards every `Interval` seconds until
    # `EndTime`. If `BeginTime` is infinite the times are instead the multiples
    # of `Interval`, around 0.0. For example, an interval for the last 3 seconds
    # of any timer, use:   MakeIntervalEvent(?Interval:=1.0,
    #     ?BeginTime:=3.0, ?BeginAnchor:=timer_event_anchor.FromTimerEnd,
    #     ?EndTime:=0.0, ?EndAnchor:=timer_event_anchor.FromTimerEnd)
    # Nothing is signaled if `Interval` is negative or infinite, or if any
    # parameter is NaN.
    MakeIntervalEvent<public>(
      ?Interval: float,
      ?BeginTime: float = external {},
      ?BeginAnchor: timer_event_anchor = external {},
      ?EndTime: float = external {},
      ?EndAnchor: timer_event_anchor = external {}
    )<transacts>: timer_event = external {}

    @available { MinUploadedAtFNVersion := 4410 }
    @experimental
    # Makes a new event that is signaled when this timer passes `Time`, with
    # `GetSeconds()` exactly `Time` while it is signaled. Such events can be
    # signalled multiple times if the timer is restarted, or a `SetSeconds` call
    # puts the time back again. Events are Signaled regardless of timer
    # direction. `SetSeconds` skips the events it jumps over, and signals the
    # time it lands on at the next update.
    MakeSecondsEvent<public>(Time: float)<transacts>: timer_event = external {}

    @available { MinUploadedAtFNVersion := 4410 }
    @experimental
    # See `MakeSecondsEvent`, but this overload allows the time to be anchored
    # to the timer's start or end seconds. When anchored, `Time` becomes
    # relative to the anchor and will move dynamically with it if the anchor
    # changes. Positive values for `Time` will define an offset into the timer's
    # range regardless of timer direction or anchor.For example:
    # MakeSecondsEvent(5.0, timer_event_anchor.FromTimerStart) makes an event
    # that will always Signal after the first 5 seconds, even for a timer of
    # `{StartSeconds:=60.0, EndSeconds:=0.0}
    MakeSecondsEvent<public>(Time: float, Anchor: timer_event_anchor)<transacts>: timer_event = external {}

    # Pause updating. Calling `Pause()` when `IsPaused = true` does nothing.
    Pause<override>(): void = external {}

    # Begin updating from the starting state. Subsequent calls to `Play()`
    # will restart.
    Play<override>(): void = external {}

    @editable
    # The clock from which to derive this timer's seconds.
    ReferenceClock<public>: clock

    # Resume updating. Calling `Resume()` when `IsPaused = false` does nothing.
    Resume<override>(): void = external {}

    # Sets the timer's position.
    SetSeconds<public>(NewSeconds: float): void = external {}

    # Pause, and reset to the initial state.
    # Passes the `Explicit` reason to the `StopEvent`.
    # Does nothing if `not IsPlaying`.
    Stop<override>(): void = external {}

    @editable
    # When the timer's `GetSeconds()` eclipses this value, the timer stops.
    # A negative value is supported.
    # A timer with a non-finite value (`Inf` or `-Inf`) cannot be
    # completed naturally.
    # `NaN` will yield no valid updates until set to a number again. If set to a
    # number after being `NaN`, the timer will resume as if it were paused while
    # it was `NaN`.
    var EndSeconds<public>: float = external {}

    @editable
    # A scaler applied to each delta-time of the reference clock, each time this
    # timer updates.
    # For example, 0.5 plays at half speed. 2.0 plays at double speed.
    # A positive `PlayRate` progresses the timer toward `EndSeconds`.
    # A negative `PlayRate` progresses the timer away from `EndSeconds`.
    # `Inf` causes the timer to stop at `EndSeconds`.
    # `-Inf` causes the timer to run indefinitely with a `GetSeconds()` of
    # either `-Inf` (when `EndSeconds >= StartSeconds`), or `Inf`
    # (when `EndSeconds < StartSeconds`).
    # `NaN` will yield no valid updates until set to a number again. If set to a
    # number after being `NaN`, the timer will resume as if it were paused while
    # it was `NaN`.
    var PlayRate<public>: float = external {}

    @editable
    # The initial, or starting time this timer should start at.
    # The timer does not stop when the clock's `GetSeconds` eclipses this value.
    # A negative value is supported.
    # `Inf` will update, but will never progress unless explicitly changed to a
    # finite time.
    # `NaN` will yield no valid updates until set to a number again. If set to a
    # number after being `NaN`, the timer will resume as if it were paused while
    # it was `NaN`.
    var StartSeconds<public>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4410 }
  @experimental
  # Represents an event that is created through either `timer.MakeSecondsEvent`
  # or `timer.MakeIntervalEvent`, to be triggered when the requisite time is
  # reached.Such events provide the precise time of the timer (synchronized with
  # `timer.GetSeconds()` at the point of `Signal`), and are both `cancelable`
  # and `listenable`.
  # Cancelling stops further signals. Events remain registered with a timer
  # until canceled, even after a timer is stopped.
  timer_event<public> := class<internal><abstract>(cancelable, event(float)) {
    # Stop this event from being signaled any more.
    Cancel<override>()<transacts>: void = external {}
  }

  using { /Verse.org/Simulation }
  # Verse path: /Verse.org/Verse
  @available { MinUploadedAtFNVersion := 4410 }
  @experimental
  # Defines the positional semantics of a time value passed to
  # `timer.MakeSecondsEvent` or `timer.MakeIntervalEvent`. Positive values
  # defined from the start or the end of the timer always lie inside its range
  # regardless of Start/End ordering, and move relative to `StartSeconds` or
  # `EndSeconds` if they change while the timer is playing.
  timer_event_anchor<public> := enum {
    # An absolute, constant value. For instance, in a timer that runs from 10.0
    # -> 20.0, a value of 15.0 is half way.
    Absolute

    # Defines a number of seconds into the timer's range from its `EndSeconds`
    # toward `StartSeconds`.
    # The value moves with `StartSeconds` if `StartSeconds` is changed.
    # For example, a value of 5.0 on a timer that runs from 20.0 -> 0.0 will be
    # hit after the first 5 seconds, with a timer.GetSeconds() value of 15.0
    FromTimerEnd

    # Defines a number of seconds into the timer's range from its `StartSeconds`
    # toward `EndSeconds`.
    # The value moves with `StartSeconds` if `StartSeconds` is changed.
    # For example, a value of 5.0 on a timer that runs from 20.0 -> 0.0 will be
    # hit after the first 5 seconds, with a timer.GetSeconds() value of 15.0
    FromTimerStart
  }
}

# Verse path: /Verse.org
# Module import path: /Verse.org/VerseExperimental
VerseExperimental<public> := module {
  # Creates and initializes a new instance with the specified year, month, day,
  # hour, minute, second and millisecond.
  CreateDateTime<public><native>(
    Year: int,
    Month: int,
    Day: int,
    Hour: int,
    Minute: int,
    Second: int,
    Millisecond: int
  )<transacts><decides>: date_time

  # Creates and initializes a new instance with the specified days, hours,
  # minutes, seconds and milliseconds.
  CreateTimeSpan<public><native>(
    Days: int,
    Hours: int,
    Minutes: int,
    Seconds: int,
    Milliseconds: int
  )<transacts>: time_span

  # Returns the maximum date value. The maximum date value is December 31, 9999,
  # 23:59:59.9999999. See DateTimeMin
  DateTimeMax<public>()<transacts>: date_time = external {}

  # Returns the minimum date value. The minimum date value is January 1, 0001,
  # 00:00:00.0. See DateTimeMax
  DateTimeMin<public>()<transacts>: date_time = external {}

  # Return the number of days in the specified month of the specified year
  DaysInMonth<public><native>(Year: int, Month: int): int

  # Return the number of days in the specified year
  DaysInYear<public><native>(Year: int): int

  GetDate<public><native>(Val: date_time): date_parts

  GetDay<public><native>(Val: date_time): int

  GetDayOfWeek<public><native>(Val: date_time): day_of_week

  GetDays<public><native>(Val: time_span): int

  GetHours<public><native>(Val: date_time): int

  GetHours<public><native>(Val: time_span): int

  GetMicroseconds<public><native>(Val: date_time): int

  GetMicroseconds<public><native>(Val: time_span): int

  GetMilliseconds<public><native>(Val: date_time): int

  GetMilliseconds<public><native>(Val: time_span): int

  GetMinutes<public><native>(Val: date_time): int

  GetMinutes<public><native>(Val: time_span): int

  GetMonth<public><native>(Val: date_time): int

  GetMonthOfYear<public><native>(Val: date_time): month_of_year

  GetNanoseconds<public><native>(Val: date_time): int

  GetNanoseconds<public><native>(Val: time_span): int

  GetSeconds<public><native>(Val: date_time): int

  GetSeconds<public><native>(Val: time_span): int

  GetTimeOfDay<public><native>(Val: date_time): time_of_day_parts

  GetTotalDays<public><native>(Val: time_span): int

  GetTotalHours<public><native>(Val: time_span): int

  GetTotalMicroseconds<public><native>(Val: time_span): int

  GetTotalMilliseconds<public><native>(Val: time_span): int

  GetTotalMinutes<public><native>(Val: time_span): int

  GetTotalSeconds<public><native>(Val: time_span): int

  GetYear<public><native>(Val: date_time): int

  Greater<public>(Left: date_time, Right: date_time)<transacts><decides>: date_time = external {}

  Greater<public>(Left: time_span, Right: time_span)<transacts><decides>: time_span = external {}

  GreaterEqual<public>(Left: date_time, Right: date_time)<transacts><decides>: date_time = external {}

  GreaterEqual<public>(Left: time_span, Right: time_span)<transacts><decides>: time_span = external {}

  Less<public>(Left: date_time, Right: date_time)<transacts><decides>: date_time = external {}

  Less<public>(Left: time_span, Right: time_span)<transacts><decides>: time_span = external {}

  LessEqual<public>(Left: date_time, Right: date_time)<transacts><decides>: date_time = external {}

  LessEqual<public>(Left: time_span, Right: time_span)<transacts><decides>: time_span = external {}

  # Returns a string representation of the datetime in the following format:
  # yyyy.mm.dd-hh.mm.ss. Assumes Datetime is in UTC.
  (/Verse.org/VerseExperimental:)ToString<public><native>(Val: date_time): string

  # Returns a string representation of the time span in the following
  # format: yyyy.mm.dd-hh.mm.ss.
  (/Verse.org/VerseExperimental:)ToString<public><native>(Val: time_span): string

  # Returns the current UTC date_time.
  UtcNow<public><native>(): date_time

  ValidateDateTime<public><native>(
    Year: int,
    Month: int,
    Day: int,
    Hour: int,
    Minute: int,
    Second: int,
    Millisecond: int
  ): logic

  date_parts<public><native> := struct<internal> {
    Day<native>: int

    Month<native>: int

    Year<native>: int
  }

  date_time<public><native> := struct {
    Ticks<public><native>: int = external {}
  }

  # Enumerates the days of the week in 7-day calendars.
  day_of_week<public><native> := enum {
    Friday

    Monday

    Saturday

    Sunday

    Thursday

    Tuesday

    Wednesday
  }

  # Enumerates the months of the year in 12-month calendars.
  month_of_year<public><native> := enum {
    April

    August

    December

    February

    January

    July

    June

    March

    May

    November

    October

    September
  }

  (/Verse.org/VerseExperimental:)operator'*'<public>(Left: float, Right: time_span): time_span = external {}

  (/Verse.org/VerseExperimental:)operator'*'<public>(Left: time_span, Right: float): time_span = external {}

  (/Verse.org/VerseExperimental:)operator'+'<public>(Left: date_time, Right: time_span): date_time = external {}

  (/Verse.org/VerseExperimental:)operator'+'<public>(Left: time_span, Right: time_span): time_span = external {}

  (/Verse.org/VerseExperimental:)operator'-'<public>(Left: date_time, Right: date_time): time_span = external {}

  (/Verse.org/VerseExperimental:)operator'-'<public>(Left: date_time, Right: time_span): date_time = external {}

  (/Verse.org/VerseExperimental:)operator'-'<public>(Left: time_span, Right: time_span): time_span = external {}

  (/Verse.org/VerseExperimental:)operator'-'<public>(Right: time_span): time_span = external {}

  (/Verse.org/VerseExperimental:)operator'/'<public>(Left: time_span, Right: float): time_span = external {}

  time_of_day_parts<public><native> := struct<internal> {
    Hours<native>: int

    Microseconds<native>: int

    Milliseconds<native>: int

    Minutes<native>: int

    Nanoseconds<native>: int

    Seconds<native>: int
  }

  time_span<public><native> := struct {
    Ticks<public>: int = external {}
  }
}

subscribable_event<epic_internal>(t: type) := class(subscribable_event_intrnl(t)) {
  Broadcast<epic_internal>(Val: t)<predicts>: void = external {}

  (/Verse.org/subscribable_event:)subscribable_event_Variance<private>(: t): tuple() = external {}

  @available { MinUploadedAtFNVersion := 4210 }
  (/Verse.org/subscribable_event:)subscribable_event_Variance_Inherited<private>(
    : t,
    : t,
    : t,
    : t,
    : t,
    : t
  ): tuple(t, t, t, t, t, t, t, t, t) = external {}
}
