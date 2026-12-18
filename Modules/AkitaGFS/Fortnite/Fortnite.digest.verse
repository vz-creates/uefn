<#
Copyright Epic Games, Inc. All Rights Reserved.
#################################################
Generated Digest of Verse API
DO NOT modify this manually!
Generated from build: ++Fortnite+Release-44.10-CL-61568780
#################################################
#>

# Verse path: /Fortnite.com
# Module import path: /Fortnite.com/AI
AI<public> := module {
  # Returns the `npc_behavior` for `InAgent`.
  (InAgent: agent).GetNPCBehavior<public><native>()<transacts><decides>: npc_behavior

  @deprecated { Message := "Use `npc_actions_component` instead." }
  # Get the focus_interface interface for the specified character.
  (InCharacter: fort_character).GetFocusInterface<public>()<transacts><decides>: focus_interface = external {}

  @deprecated { Message := "Use `guard_actions_component` instead." }
  # Get the current fort_leashable interface for the specified character.
  (InCharacter: fort_character).GetFortLeashable<public>()<transacts><decides>: fort_leashable = external {}

  @deprecated { Message := "Use `npc_actions_component` instead." }
  # Get the navigatable interface for the specified character
  (InCharacter: fort_character).GetNavigatable<public>()<transacts><decides>: navigatable = external {}

  # Generate a navigation_target from an agent.
  MakeNavigationTarget<public><native>(Agent: agent): navigation_target

  # Generate a navigation_target from any position.
  MakeNavigationTarget<public><native>(Position: (/Verse.org/SpatialMath:)vector3): navigation_target

  # Generate a navigation_target from any position.
  MakeNavigationTarget<public>(
    Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3
  ): navigation_target = external {}

  using { /Fortnite.com/Characters }
  using { /Fortnite.com/Teams }
  using { /UnrealEngine.com/Temporary/SpatialMath }
  using { /Verse.org/Native }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  using { /Verse.org/SpatialMath }
  @available { MinUploadedAtFNVersion := 3900 }
  # Result of a failed AI action
  ai_action_error_type<public><native> := enum<open> {
    # The action has been canceled before completion.
    Canceled

    # The action was not allowed to start.
    Disallowed

    # The action has failed during its execution.
    Failure
  }

  @available { MinUploadedAtFNVersion := 3800 }
  # Component to manage functionality specifically for an agent's
  # equipped Sidekick.
  equipped_sidekick_component<public><native> := class<epic_internal><final_super>(sidekick_component, showable) {
    # Signaled whenever the Sidekick's mood changes, either via the underlying
    # mood system, or an override is applied. Returns (Previous Mood, New Mood).
    ChangeMoodEvent<override><native>: listenable(tuple(sidekick_mood, sidekick_mood)) = external {}

    # Get the Sidekick's current mood.
    GetMood<override><native>()<reads>: sidekick_mood

    # Get the agent that owns this Sidekick.
    GetOwningAgent<public><native>()<transacts><decides>: agent

    # Request to play a given reaction on the sidekick.
    # This reaction is not guaranteed to play immediately; instead, the
    # StartPlayReactionEvent should be used to monitor this.
    # This will fail if the Sidekick cannot play the given reaction.
    PlayReaction<override><native>(Reaction: sidekick_reaction)<transacts><decides>: void

    # Signaled when the Sidekick starts to play a reaction, returns the reaction
    # that started playing.
    StartPlayReactionEvent<override><native>: listenable(sidekick_reaction) = external {}

    # Signaled when the Sidekick ends playing a reaction, returns the reaction
    # that played.
    StopPlayReactionEvent<override><native>: listenable(sidekick_reaction) = external {}

    # The Sidekick will run animations to react to the state of the player. Is
    # this system enabled?
    var AutomaticReactionsEnabled<public>: logic = external {}

    # Sidekicks have a built-in player interaction; this can be disabled by
    # setting this to false.
    var DefaultInteractionEnabled<public>: logic = external {}

    # By default, Sidekicks will change their mood depending on actions in
    # the game.
    # This value will lock the Sidekick into the mood passed in, overriding the
    # automatic mood system.
    var MoodOverride<override>: ?sidekick_mood = external {}

    # Is the Sidekick visible?
    var Show<override>: logic = external {}
  }

  @deprecated { Message := "Use `npc_actions_component` instead." }
  focus_interface<public> := interface<epic_internal> {
    @deprecated { Message := "Use `npc_actions_component.Focus` instead." }
    # Look At specified Agent. Will never complete unless interrupted.
    MaintainFocus<public>(Agent: agent)<suspends>: void

    @deprecated { Message := "Use `npc_actions_component.Focus` instead." }
    # Look At specified location. Will never complete unless interrupted.
    MaintainFocus<public>(Location: (/UnrealEngine.com/Temporary/SpatialMath:)vector3)<suspends>: void
  }

  @deprecated { Message := "Use `guard_actions_component` instead." }
  fort_leashable<public> := interface<epic_internal> {
    @deprecated { Message := "Use `guard_actions_component.Untether` instead." }
    # Removes the current leash.
    ClearLeash<public>(): void

    @deprecated { Message := "Use `guard_actions_component.Tether` instead." }
    # Set the agent to be the new center of the leash.
    #  'InnerRadius' ranges from 0.0 to 20000.0 (in centimeters).
    #  'OuterRadius' ranges from 0.0 to 20000.0 (in centimeters) and no less
    #  than 'InnerRadius'.
    SetLeashAgent<public>(Agent: agent, InnerRadius: float, OuterRadius: float): void

    @deprecated { Message := "Use `guard_actions_component.Tether` instead." }
    # Set custom leash position.
    #  'InnerRadius' ranges from 0.0 to 20000.0 (in centimeters).
    #  'OuterRadius' ranges from 0.0 to 20000.0 (in centimeters) and no less
    #  than 'InnerRadius'.
    SetLeashPosition<public>(
      Location: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      InnerRadius: float,
      OuterRadius: float
    ): void
  }

  @available { MinUploadedAtFNVersion := 3900 }
  # Fortnite Guards AI actions management
  guard_actions_component<public><native> := class<epic_internal><final_super>(npc_actions_component) {
    # Attack the target. The target must have been detected.
    Attack<public><native>(Target: entity)<suspends>: result(void, ai_action_error_type)

    # Change stance to crouch. Will never complete unless interrupted.
    Crouch<public><native>()<suspends>: result(void, ai_action_error_type)

    # Trigger a jump.
    Jump<public><native>()<suspends>: result(void, ai_action_error_type)

    # Move in range to attack the current target.
    MoveInRangeToAttack<public><native>()<suspends>: result(void, ai_action_error_type)

    # Play a random emote from the character emotes bank.
    PlayRandomEmote<public><native>()<suspends>: result(void, ai_action_error_type)

    # Revive the specified target.
    Revive<public><native>(Target: entity)<suspends>: result(void, ai_action_error_type)

    # Roam around the current position. Use 'Tether' to specify the radius;
    # otherwise, the Fortnite guard will roam anywhere.
    RoamAround<public><native>(?MovementType: movement_type = external {})<suspends>: result(void, ai_action_error_type)

    # Trigger a slide.
    Slide<public><native>()<suspends>: result(void, ai_action_error_type)

    # Go back to standing.
    StandUp<public><native>()<suspends>: result(void, ai_action_error_type)

    # Tether the NPC to a position.
    #  'Radius' is in centimeters.
    Tether<public><native>(Location: (/Verse.org/SpatialMath:)vector3, Radius: float): void

    # Tether the NPC to an entity.
    #  'Radius' is in centimeters.
    Tether<public><native>(Target: entity, Radius: float): void

    # Untether the NPC.
    Untether<public><native>(): void
  }

  @available { MinUploadedAtFNVersion := 3900 }
  # The different alert levels of a Fortnite Guard.
  guard_alert_level<public><native> := enum {
    # The guard has identified a hostile target.
    Alerted

    # The guard has identified a hostile target but can't see it any more.
    LostTarget

    # The guard has seen a hostile target but hasn't identified it yet.
    Suspicious

    # The guard has not detected any hostile target.
    Unaware
  }

  @available { MinUploadedAtFNVersion := 3900 }
  # Fortnite Guard perception management
  guard_awareness_component<public><native> := class<epic_internal><final_super>(npc_awareness_component) {
    # Event when the alert level has changed.
    AlertLevelChangeEvent<public><native>: listenable(guard_alert_level) = external {}

    # Event when a new obstacle is detected.
    DetectObstacleEvent<public><native>: listenable(entity) = external {}

    # Event when the current obstacle was forgotten.
    ForgetObstacleEvent<public><native>: listenable(entity) = external {}

    # Get the current alert level for a specific target.
    GetAlertLevel<public><native>(Target: entity)<reads>: guard_alert_level

    # Event when the primary threat has changed.
    PrimaryThreatChangeEvent<public><native>: listenable(npc_target_info) = external {}

    # Current alert level.
    var<private> AlertLevel<public><native>: guard_alert_level = external {}

    # Potentially detected obstacle.
    var<private> DetectedObstacle<public><native>: ?entity = external {}

    # Information about the primary threat.
    var<private> PrimaryThreat<public><native>: ?npc_target_info = external {}
  }

  movement_type<public><native> := enum<open> {
    (/Fortnite.com/AI/movement_type:)Running

    Sprinting

    (/Fortnite.com/AI/movement_type:)Walking
  }

  @deprecated { Message := "Use `movement_type` instead." }
  # Module import path: /Fortnite.com/AI/movement_types
  movement_types<public> := module {
    Running<public>: movement_type = external {}

    Walking<public>: movement_type = external {}
  }

  @deprecated { Message := "Use `npc_actions_component` instead." }
  navigatable<public> := interface<epic_internal> {
    @deprecated { Message := "Use `npc_actions_component.GetCurrentDestination` instead." }
    # Return the current destination of the character
    GetCurrentDestination<public>()<transacts><decides>: (/UnrealEngine.com/Temporary/SpatialMath:)vector3

    @deprecated { Message := "Use `npc_actions_component.NavigateTo` instead." }
    # Navigate toward the specified target
    NavigateTo<public>(
      Target: navigation_target,
      ?MovementType: movement_type = external {},
      ?ReachRadius: float = external {},
      ?AllowPartialPath: logic = external {}
    )<suspends>: navigation_result

    @deprecated { Message := "Use `npc_actions_component.MovementSpeedMultiplier` instead." }
    # Apply a multiplier on the movement speed (Multiplier is clamped between
    # 0.5 and 2)
    SetMovementSpeedMultiplier<public>(Multiplier: float): void

    @deprecated { Message := "Use `npc_actions_component.StopNavigation` instead." }
    # Stop navigation
    StopNavigation<public>(): void

    @deprecated { Message := "Use `npc_actions_component.Idle` instead." }
    # Wait for a specific duration
    Wait<public>(?Duration: float = external {})<suspends>: void
  }

  @available { MinUploadedAtFNVersion := 3900 }
  navigation_action_error_type<public><native> := enum<open> {
    # The navigating agent is blocked.
    Blocked

    # Navigation has been interrupted before completion.
    Interrupted

    # The navigation request is invalid.
    Invalid

    # The destination cannot be reached.
    Unreachable
  }

  @available { MinUploadedAtFNVersion := 3900 }
  navigation_action_success_type<public><native> := enum<open> {
    # The destination was partially reached (the destination is currently
    # not reachable).
    PartiallyReached

    # The destination has been reached.
    Reached
  }

  @deprecated { Message := "Use `navigation_action_success_type` or `navigation_action_error_type` instead." }
  # Result of a navigation request
  navigation_result<public><native> := enum {
    # The navigating agent is blocked
    Blocked

    # Navigation has been interrupted before completion
    Interrupted

    # The destination has been partially reached (AllowPartialPath was used)
    PartiallyReached

    # The destination has been reached
    Reached

    # The destination cannot be reached
    Unreachable
  }

  navigation_target<public><native> := class<epic_internal> {}

  @available { MinUploadedAtFNVersion := 3900 }
  # Fortnite NPC AI actions management
  npc_actions_component<public><native> := class<epic_internal><final_super>(component) {
    # Look at the specified location. If LockFocus is false, the action stops
    # once the NPC is facing the position.
    Focus<public><native>(Location: (/Verse.org/SpatialMath:)vector3, ?LockFocus: logic = external {})<suspends>: void

    # Look at the specified Entity. If LockFocus is false, the action stops once
    # the NPC is facing the entity.
    Focus<public><native>(Target: entity, ?LockFocus: logic = external {})<suspends>: void

    # Return the current destination of the character.
    GetCurrentDestination<public><native>()<transacts><decides>: (/Verse.org/SpatialMath:)vector3

    # Stay idle for a specific duration.
    Idle<public><native>(?Duration: float = external {})<suspends>: void

    # Navigate toward the specified navigation target.
    NavigateTo<public><native>(
      Target: navigation_target,
      ?MovementType: movement_type = external {},
      ?ReachRadius: float = external {},
      ?AllowPartialPath: logic = external {}
    )<suspends>: result(navigation_action_success_type, navigation_action_error_type)

    # Stop navigation.
    StopNavigation<public><native>(): void

    # Multiplier on the movement speed (value is clamped between 0.5 and 2).
    var MovementSpeedMultiplier<public>: float = external {}

    var<private> DefaultMovementType<protected><native>: movement_type = external {}
  }

  @available { MinUploadedAtFNVersion := 3900 }
  # Fortnite NPC perception management
  npc_awareness_component<public><native> := class<epic_internal><final_super>(component) {
    # Event when a target was detected.
    DetectTargetEvent<public><native>: listenable(npc_target_info) = external {}

    # Event when a target was forgotten.
    ForgetTargetEvent<public><native>: listenable(entity) = external {}

    # Event when a target is heard. Hearing sense must be active.
    HearTargetEvent<public><native>: listenable(npc_target_info) = external {}

    # Event when a target is seen. Sight sense must be active.
    SeeTargetEvent<public><native>: listenable(npc_target_info) = external {}

    # Event when a target is touched. Touch sense must be active.
    TouchTargetEvent<public><native>: listenable(npc_target_info) = external {}

    # Information about all detected targets.
    var<private> DetectedTargets<public><native>: []npc_target_info = external {}
  }

  # Inherit from this to create a custom NPC behavior.
  # The npc_behavior can be defined for a character in a CharacterDefinition
  # asset, or in a npc_spawner_device.
  npc_behavior<public><native> := class<abstract> {
    # Returns the agent associated with this behavior.
    GetAgent<public><native>()<transacts><decides>: agent

    # Returns the entity associated with this behavior.
    GetEntity<public><native>()<transacts><decides>: entity

    # This function is called when the NPC is added to the simulation.
    OnBegin<public><native_callable>()<suspends>: void = external {}

    # This function is called when the NPC is removed from the simulation.
    OnEnd<public><native_callable>(): void = external {}
  }

  @available { MinUploadedAtFNVersion := 3800 }
  # Component to manage functionality specifically for an NPC Sidekick.
  npc_sidekick_component<public><native> := class<epic_internal><final_super>(sidekick_component) {
    # Apply the look and customizations of agent's currently equipped Sidekick
    # to this Sidekick NPC.
    # This will fail if the NPC does not use the FortniteSidekick cosmetic look
    # or if the given agent does not have a Sidekick equipped in their locker.
    ApplyEquippedSidekickCosmetic<public><native>(Agent: agent)<transacts><decides>: void

    # Signaled whenever the Sidekick's mood changes, either via the underlying
    # mood system, or an override is applied. Returns the previous and new mood.
    ChangeMoodEvent<override><native>: listenable(tuple(sidekick_mood, sidekick_mood)) = external {}

    # Get the Sidekick's current mood.
    GetMood<override><native>()<reads>: sidekick_mood

    # Request to play a given reaction on the Sidekick.
    # This reaction is not guaranteed to play immediately; instead, the
    # StartPlayReactionEvent should be used to monitor this.
    # This will fail if the Sidekick cannot play the given reaction.
    PlayReaction<override><native>(Reaction: sidekick_reaction)<transacts><decides>: void

    # Signaled when the Sidekick starts to play a reaction, returns the reaction
    # that started playing.
    StartPlayReactionEvent<override><native>: listenable(sidekick_reaction) = external {}

    # Signaled when the Sidekick ends playing a reaction, returns the reaction
    # that played.
    StopPlayReactionEvent<override><native>: listenable(sidekick_reaction) = external {}

    # By default, Sidekicks will change their mood depending on actions in
    # the game.
    # This value will lock the Sidekick into the mood passed in, overriding the
    # automatic mood system.
    var MoodOverride<override>: ?sidekick_mood = external {}
  }

  @available { MinUploadedAtFNVersion := 3900 }
  # Information about a perceived target.
  npc_target_info<public><native> := class<epic_internal> {
    OnUpdateEvent<public><native>: listenable(tuple()) = external {}

    # The entity that was detected.
    Target<public><native>: entity

    # Attitude toward this target.
    var<private> Attitude<public><native>: team_attitude

    # True if the target can be seen.
    var<private> HasLineOfSight<public><native>: logic

    # Last known position of this target.
    var<private> LastKnownPosition<public>: (/Verse.org/SpatialMath:)vector3 = external {}
  }

  @available { MinUploadedAtFNVersion := 3800 }
  # Component to manage functionality shared by all Sidekick types.
  sidekick_component<public><native> := class<epic_internal><final_super><abstract>(component) {
    # Signaled whenever the Sidekick's mood changes, either via the underlying
    # mood system, or an override is applied. Returns the previous and new mood.
    ChangeMoodEvent<public><native>: listenable(tuple(sidekick_mood, sidekick_mood))

    # Get the Sidekick's current mood.
    GetMood<public>()<reads>: sidekick_mood

    # Request to play a given reaction on the Sidekick.
    # This reaction is not guaranteed to play immediately; instead, the
    # StartPlayReactionEvent should be used to monitor this.
    # This will fail if the Sidekick cannot play the given reaction.
    PlayReaction<public>(Reaction: sidekick_reaction)<transacts><decides>: void

    # Signaled when the Sidekick starts to play a reaction, returns the reaction
    # that started playing.
    StartPlayReactionEvent<public><native>: listenable(sidekick_reaction)

    # Signaled when the Sidekick ends playing a reaction, returns the reaction
    # that played.
    StopPlayReactionEvent<public><native>: listenable(sidekick_reaction)

    # Enable or disable antics (idle personality animations) on the Sidekick.
    # Enabled by default.
    var IdleAnticsEnabled<public>: logic = external {}

    # By default, Sidekicks will change their mood depending on actions in
    # the game.
    # This value will lock the Sidekick into the mood passed in, overriding the
    # automatic mood system.
    var MoodOverride<public>: ?sidekick_mood = external {}
  }

  @available { MinUploadedAtFNVersion := 3800 }
  # Sidekicks have a mood that modifies their animations to suit that mood.
  # This is the list of currently supported moods.
  sidekick_mood<public><native> := enum<open> {
    Bored

    Combat

    Neutral

    Worried
  }

  @available { MinUploadedAtFNVersion := 3800 }
  # The set of available reactions that can be played on the Sidekick
  sidekick_reaction<public><native> := enum<open> {
    Angry

    Attack

    Dance

    Eat

    Emote

    Happy

    HitReact

    Sleeping

    Worried
  }

  @available { MinUploadedAtFNVersion := 3800 }
  # component to manage an entity that supports a Spark mode.
  # Spark mode will transform the entity into a floating spark.
  # The entity will enter `spark mode` whenever it enters impassable terrain or
  # to reduce visual clutter.
  spark_mode_component<public><native> := class<epic_internal><final_super>(component) {
    # Signaled when the Sidekick enters spark mode.
    BeginSparkModeEvent<public><native>: listenable(tuple()) = external {}

    # Signaled when the Sidekick exits spark mode
    EndSparkModeEvent<public><native>: listenable(tuple()) = external {}

    # Automatic switching in and out of spark mode can be turned off, forcing
    # spark mode always, by setting this value to true.
    var SparkModeAlwaysActive<public>: logic = external {}
  }
}

Abilities<public> := module {
  @available { MinUploadedAtFNVersion := 4200 }
  ability_target_query<public><native> := class {}

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_animation_element_span<public><native> := class<concrete>(fort_ability_timeline_element_span) {
    @editable {}
    AnimationLayer<public><native>: play_animation_layer = external {}

    @editable {}
    AnimationSequence<public><native>: animation_sequence = external {}

    @editable_number(float) { MinValue := option { 0.000000 } }
    (/Fortnite.com/Abilities/fort_ability_animation_element_span:)EaseIn<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 } }
    (/Fortnite.com/Abilities/fort_ability_animation_element_span:)EaseOut<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_attach_socket<public><native> := enum<open> {
    Chest

    Head

    LeftFoot

    LeftHand

    RightFoot

    RightHand

    Root
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_attribute<public><native> := enum<open> {
    Gravity

    MaxHealth

    MaxShields

    Speed
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_attribute_modifier<public><native> := enum<open> {
    Add

    Multiply

    Override
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_attribute_modifier_point<public><native> := class<final><concrete>(fort_ability_timeline_element_point) {
    @editable {}
    ApplyToInstigator<public><native>: logic = external {}

    @editable {}
    ApplyToTargets<public><native>: logic = external {}

    @editable {}
    AttributeModifiers<public><native>: []fort_attribute_modifier = external {}

    @editable_number(float) { MinValue := option { 0.000000 } }
    Duration<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_attribute_modifier_span<public><native> := class<final><concrete>(fort_ability_timeline_element_span) {
    @editable {}
    ApplyToInstigator<public><native>: logic = external {}

    @editable {}
    ApplyToTargets<public><native>: logic = external {}

    @editable {}
    AttributeModifiers<public><native>: []fort_attribute_modifier = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_damage_point<public><native> := class<concrete>(fort_ability_timeline_element_point) {
    @editable_number(float) { MinValue := option { 0.000000 } }
    Amount<public><native>: float = external {}

    @editable {}
    Behavior<public><native>: fort_damage_behavior = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_heal_point<public><native> := class<concrete>(fort_ability_timeline_element_point) {
    @editable_number(float) { MinValue := option { 0.000000 } }
    Amount<public><native>: float = external {}

    @editable {}
    Behavior<public><native>: fort_heal_behavior = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_particle_system_element_point<public><native> := class(fort_ability_timeline_element_point) {
    @editable {}
    ParticleSystem<public><native>: particle_system = external {}

    @editable {}
    var ParticleAttachment<public><native>: fort_ability_attach_socket = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_particle_system_element_span<public><native> := class<concrete>(fort_ability_timeline_element_span) {
    @editable {}
    ParticleSystem<public><native>: particle_system = external {}

    @editable {}
    var ParticleAttachment<public><native>: fort_ability_attach_socket = external {}
  }

  @available { MinUploadedAtFNVersion := 4310 }
  # Runs custom Verse logic at one moment of the ability timeline, on the
  # server. Subclass it and override AbilityPoint, then add the subclass to an
  # ability. Do not add fort_ability_point itself: it does nothing on its own.
  fort_ability_point<public><native> := class(fort_ability_timeline_element_point) {
    # Called once when the timeline reaches Time. Canceled when the ability ends
    # if it is still running; work started with `spawn` keeps running.
    AbilityPoint<public><native_callable>(AbilityEffect: ability_effect_component)<suspends>: void = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  # Fires a projectile defined by a projectile_template.
  fort_ability_projectile_point<public><native> := class<concrete>(fort_ability_timeline_element_point) {
    @editable {}
    # Which projectile to spawn (class handle; defaults to the base template).
    Projectile<public><native>: concrete_subtype(projectile_template) = external {}

    @editable {}
    # Local offset from the spawn socket. Use to nudge the
    # muzzle position/rotation.
    SpawnOffset<public><native>: (/Verse.org/SpatialMath:)transform = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_remove_item_participant_point<public><native> := class<concrete>(fort_ability_timeline_element_point) {}

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_sound_element_point<public><native> := class(fort_ability_timeline_element_point) {
    @editable {}
    Sound<public><native>: sound_wave = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_sound_element_span<public><native> := class<concrete>(fort_ability_timeline_element_span) {
    @editable {}
    Sound<public><native>: sound_wave = external {}
  }

  @available { MinUploadedAtFNVersion := 4310 }
  # Runs custom Verse logic over a window of the ability timeline, on the
  # server. Subclass it and override AbilitySpanStarted and AbilitySpanStopped,
  # then add the subclass to an ability. Do not add fort_ability_span itself: it
  # does nothing on its own.
  fort_ability_span<public><native> := class(fort_ability_timeline_element_span) {
    # Called when the timeline reaches BeginTime. Canceled when the span stops
    # if it is still running; work started with `spawn` keeps running.
    AbilitySpanStarted<public><native_callable>(AbilityEffect: ability_effect_component)<suspends>: void = external {}

    # Called when the timeline reaches EndTime, or when the ability ends first
    # (including for an EndTime of Inf). Canceled when the ability ends if it is
    # still running; work started with `spawn` keeps running.
    AbilitySpanStopped<public><native_callable>(AbilityEffect: ability_effect_component)<suspends>: void = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  @import_as("/Script/GameplayAbilities.FGameplayAbilitySpecHandle")
  fort_ability_spec_handle<public><native> := struct<concrete> {}

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_status_effect_burn_point<public><native> := class<final>(fort_ability_status_effect_point) {
    @editable_number(float) { MinValue := option { 0.000000 } }
    var DamagePerSecond<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_status_effect_icy_feet_point<public><native> := class<final>(fort_ability_status_effect_point) {}

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_status_effect_pepper_point<public><native> := class<final>(fort_ability_status_effect_point) {}

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_status_effect_point<public><native> := class(fort_ability_timeline_element_point) {
    @editable_number(float) { MinValue := option { 0.000000 } }
    var StatusEffectDuration<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_status_effect_removal_point<public><native> := class<final>(fort_ability_timeline_element_point) {
    @editable {}
    StatusEffects<public><native>: []concrete_subtype(fort_ability_status_effect_point) = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_status_effect_slap_point<public><native> := class<final>(fort_ability_status_effect_point) {}

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_timeline_element_point<public><native> := class<concrete>((/Verse.org:)Timeline.timeline_element_point) {
    var Time<override>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_ability_timeline_element_span<public><native> := class<concrete>((/Verse.org:)Timeline.timeline_element_span) {
    @editable_number(float) { MinValue := option { 0.000000 } }
    var BeginTime<override>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 } }
    var EndTime<override>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_attribute_modifier<public><native> := struct<concrete> {
    @editable {}
    Attribute<public><native>: fort_ability_attribute = external {}

    @editable {}
    Modifier<public><native>: fort_ability_attribute_modifier = external {}

    @editable {}
    Value<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_cancel_reason_canceled<public><native> := class<final><castable>(cancel_reason) {}

  @available { MinUploadedAtFNVersion := 4200 }
  fort_cancel_reason_ended<public><native> := class<final><castable>(cancel_reason) {}

  @available { MinUploadedAtFNVersion := 4200 }
  fort_cancel_reason_invalid<public><native> := class<final><castable>(cancel_reason) {}

  @available { MinUploadedAtFNVersion := 4200 }
  fort_damage_behavior<public><native> := enum<open> {
    EffectiveDamage

    Health

    Shield
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_heal_behavior<public><native> := enum<open> {
    EffectiveHealth

    Health

    Shield
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_item_ability_component<public><native> := class<final><final_super>(component) {
    AddItemAbility<public><native>(InAbility: ability(ability_context, ability_effect))<transacts>: void

    AddItemEquippedAbility<public><native>(InAbility: ability(ability_context, ability_effect))<transacts>: void

    var<private> ComponentData<public><native>: fort_item_ability_component_data = external {}

    var<private> Equipped<public><native>: logic = external {}

    @editable {}
    var<private> ItemAbilities<public><native>: []?ability(ability_context, ability_effect) = external {}

    @editable {}
    var<private> ItemEquippedAbilities<public><native>: []?ability(ability_context, ability_effect) = external {}
  }

  using { /Fortnite.com/Animation/PlayAnimation }
  using { /UnrealEngine.com/Abilities }
  using { /Verse.org }
  using { /Verse.org/Assets }
  using { /Verse.org/Native }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  using { /Verse.org/SpatialMath }
  # Verse path: /Fortnite.com/Abilities
  @available { MinUploadedAtFNVersion := 4200 }
  @import_as("/Script/VerseFortniteAbilities.FFortItemAbilityComponentData")
  fort_item_ability_component_data<public><native> := struct<concrete> {}

  @available { MinUploadedAtFNVersion := 4200 }
  # The base projectile component defining its behavior.
  fort_projectile_component<public><native> := class<final_super>(component) {
    # The entity that fired this projectile.
    GetInstigator<public><native>()<transacts><decides>: entity

    # The entity this projectile originated from (e.g. the weapon/launcher or
    # ability effect).
    GetSource<public><native>()<transacts><decides>: entity

    # Method to tell the component a collision happened
    HandleCollision<public><native>(Result: projectile_impact_result): void

    # Event that is signaled upon impact
    OnImpactEvent<public><final><native>: listenable(projectile_impact_result) = external {}

    SetGravity<public><native>(Val: float): void

    SetLifetimeAfterStop<public><native>(Val: float): void

    SetRange<public><native>(Val: float): void

    SetSpeed<public><native>(Val: float): void

    @editable_number(float) {}
    # Fall rate (cm/s^2). 0 = no gravity.
    var<private> Gravity<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 } }
    # How long (seconds) the projectile stays in the world after it stops before
    # it despawns.
    var<private> LifetimeAfterStop<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 } }
    # Distance before the projectile is cleared from the scene (cm).
    var<private> Range<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 } }
    # Speed the projectile travels (cm/s).
    var<private> Speed<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_reticle_ability_target_query<public><native> := class<concrete>(ability_target_query) {
    @editable_number(float) { MinValue := option { 0.000000 } }
    Range<public><native>: float = external {}

    @editable {}
    Targets<public><native>: []fort_target_query_affiliation = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_self_ability_target_query<public><native> := class(ability_target_query) {}

  @available { MinUploadedAtFNVersion := 4200 }
  fort_target_query_affiliation<public><native> := enum<open> {
    Friendly

    Hostile

    Neutral
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_template_ability<public><native> := class(ability(ability_context, fort_template_ability_effect)) {
    MakeAbility<override>()<transacts>: fort_template_ability_effect = external {}

    MakeContext<override>()<transacts>: ability_context = external {}

    OnRep_SpecHandle<public><native>(): void

    @editable {}
    var AbilityElements<public><native>: [](/Verse.org:)Timeline.timeline_element = external {}

    var ActiveEffects<override>: []fort_template_ability_effect = external {}

    @editable {}
    var InputTrigger<public><native>: ?input_action(logic) = external {}

    var SpecHandle<public><native>: fort_ability_spec_handle = external {}

    @editable {}
    var TargetQuery<public><native>: ?ability_target_query = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  # Prefab to provide a central location for handling desired ability and
  # gameplay logic.
  fort_template_ability_effect<public><native> := class<concrete>(ability_effect) {
    AbilityComponent<override>: ability_effect_component = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_template_ability_effect_component<public><native> := class(ability_effect_component) {
    CanCancel<override>(Reason: cancel_reason)<transacts><decides>: void = external {}

    OnBeginUse<final><override><native>()<transacts>: void

    OnEndUse<final><override><native>(Reason: ?cancel_reason)<transacts>: void

    @available { MinUploadedAtFNVersion := 4400 }
    OnReceive<override>(SceneEvent: scene_event): logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  fort_wedge_ability_target_query<public><native> := class<concrete>(ability_target_query) {
    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 6.283185 } }
    Angle<public><native>: float = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    @editable_number(float) { MinValue := option { 0.000000 } }
    Height<public><native>: float = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    @editable {}
    HeightOffset<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 } }
    Radius<public><native>: float = external {}

    @editable {}
    Targets<public><native>: []fort_target_query_affiliation = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  # Result payload for a projectile impact.
  projectile_impact_result<public><native> := struct<concrete> {
    # The entity that was hit, if the impact was against one (false for
    # world geometry).
    HitEntity<public><native>: ?entity = external {}

    # World-space location of the impact.
    Location<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    # World-space surface normal at the impact point.
    Normal<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  # Base entity for a spawnable projectile.
  projectile_template<public><native> := class<concrete>(entity) {
    # Projectile component required to define the behavior of the projectile.
    # Can be changed in derived entities.
    ProjectileComponent<public><native>: ?fort_projectile_component = external {}
  }

  @available { MinUploadedAtFNVersion := 4200 }
  @deprecated { Message := "Use `fort_self_ability_target_query` instead."; DiscontinuedAtFNVersion := 4400 }
  self_ability_target_query<public> := fort_self_ability_target_query
}

# Module import path: /Fortnite.com/Animation
Animation<public> := module {
  # Module import path: /Fortnite.com/Animation/PlayAnimation
  PlayAnimation<public> := module {
    # Get the play_animation_controller for the specified character.
    (
      InCharacter: fort_character
    ).GetPlayAnimationController<public><native>()<transacts><decides>: play_animation_controller

    # An interface for playing an animation on an object.
    play_animation_controller<public><native> := interface<epic_internal> {
      # Start an animation sequence and obtain an instance to query
      # and manipulate.
      Play<public>(
        AnimationSequence: animation_sequence,
        ?Layer: play_animation_layer = external {},
        ?PlayRate: float = external {},
        ?PlayCount: float = external {},
        ?StartPositionSeconds: float = external {},
        ?BlendInTime: float = external {},
        ?BlendOutTime: float = external {}
      ): play_animation_instance

      # Play an animation sequence.
      PlayAndAwait<public>(
        AnimationSequence: animation_sequence,
        ?Layer: play_animation_layer = external {},
        ?PlayRate: float = external {},
        ?PlayCount: float = external {},
        ?StartPositionSeconds: float = external {},
        ?BlendInTime: float = external {},
        ?BlendOutTime: float = external {}
      )<suspends>: play_animation_result
    }

    # An animation instance created from play_animation_controller.Play that can
    # be queried and manipulated.
    play_animation_instance<public><native> := class<epic_internal> {
      # Helper function that waits for the animation to complete or
      # be interrupted.
      Await<public>()<suspends>: play_animation_result = external {}

      # Event triggered when the animation has finished to blend out.
      BlendedInEvent<public><native>: listenable(tuple()) = external {}

      # Event triggered when the animation is beginning to blend out.
      BlendingOutEvent<public><native>: listenable(tuple()) = external {}

      # Event triggered when the animation is completed.
      CompletedEvent<public><native>: listenable(tuple()) = external {}

      # Returns the state of the animation playback.
      GetState<public><native>()<transacts>: play_animation_state

      # Event triggered when the animation is interrupted.
      InterruptedEvent<public><native>: listenable(tuple()) = external {}

      # Helper function that succeeds if the state is Playing, BlendingIn,
      # or BlendingOut.
      IsPlaying<public>()<transacts><decides>: void = external {}

      # Stops the animation.
      Stop<public><native>(): void
    }

    # The body layer an animation plays on.
    play_animation_layer<public><native> := enum<open> {
      # The whole skeleton is driven by the animation.
      FullBody

      # The animation plays on the upper body when the character is in motion.
      UpperBody
    }

    using { /Fortnite.com/Characters }
    using { /Verse.org/Assets }
    # Result of a PlayAndAwait request.
    play_animation_result<public><native> := enum {
      # The animation completed successfully.
      Completed

      # The animation encountered an error during initialization or
      # whilst playing.
      Error

      # The animation was interrupted whilst playing.
      Interrupted
    }

    # The potential states of a play animation instance.
    play_animation_state<public><native> := enum {
      # The animation is blending in.
      BlendingIn

      # The animation is playing and is blending out.
      BlendingOut

      # The animation completed successfully.
      Completed

      # An error occurred at creation or during playback.
      Error

      # The animation was interrupted externally.
      Interrupted

      # The animation has blended in, is playing, and has not begun
      # blending out.
      Playing

      # The animation was stopped internally.
      Stopped
    }
  }
}

Armory<public> := module {
  assault_rifle_mesh<public> := class<final>(mesh_component) {}

  # The entity prefab for a creator customizable assault rifle
  assault_rifle_template<public> := class<concrete>(entity) {}

  using { /Verse.org/Assets }
  using { /Verse.org/Native }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  using { /Verse.org/SpatialMath }
  # Verse path: /Fortnite.com/Armory
  # The multi trace specific subtype of trace_weapon_component which adds
  # multiple traces per shot properties
  fort_multi_trace_weapon_component<public><native> := class<internal><final_super>(fort_trace_weapon_component) {
    SetBulletsPerShot<public><native>(Val: int): void

    @editable_number(int) { MinValue := option { 1 }; MaxValue := option { 20 } }
    # The number of bullets to fire per shot
    var<private> BulletsPerShot<public><native>: int = external {}
  }

  # Struct that defines a range based damage multiplier
  fort_range_damage_multiplier<public><native> := struct<concrete> {
    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The multiplier applied to the damage at the specified range
    DamageMultiplier<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 } }
    # The distance at which to apply the damage multiplier
    Range<public><native>: float = external {}
  }

  # The component on weapons entities like pistols and assault rifles for
  # tweaking weapon properties
  fort_trace_weapon_component<public><native> := class<internal>(fort_weapon_component) {
    @available { MinUploadedAtFNVersion := 4300 }
    # Begins firing the weapon, as if the wielder had pressed the fire input and
    # kept holding it.
    BeginFire<public><native>(): void

    @available { MinUploadedAtFNVersion := 4300 }
    # Ends firing the weapon, as if the wielder had released the fire input.
    EndFire<public><native>(): void

    @available { MinUploadedAtFNVersion := 4300 }
    # Fails if the weapon is not currently firing. Note that this could fail
    # even if 'BeginFire' was called when the weapon is reloading for example.
    IsFiring<public><native>()<decides><reads>: void

    OnRemovingFromScene<native><override>(): void

    SetAimDownSightRecoilMultiplier<public><native>(Val: float): void

    SetAimDownSightSpreadMultiplier<public><native>(Val: float): void

    SetAimingDownSightsEndSound<public><native>(Val: []sound_wave): void

    SetAimingDownSightsStartSound<public><native>(Val: []sound_wave): void

    SetAllowAimDownSightsDuringReload<public><native>(Val: logic): void

    SetAllowAimDownSightsInAir<public><native>(Val: logic): void

    SetBulletShells<public><native>(Val: ?particle_system): void

    SetBulletTracer<public><native>(Val: ?particle_system): void

    SetCooldownRateMultiplierOverTime<public><native>(Val: float): void

    SetCrouchingSpreadMultiplier<public><native>(Val: float): void

    SetDamage<public><native>(Val: float): void

    SetEjectionPortOffset<public><native>(Val: (/Verse.org/SpatialMath:)transform): void

    SetEnvironmentalDamageMultiplier<public><native>(Val: float): void

    SetEquipSound<public><native>(Val: []sound_wave): void

    SetExpansionRateMultiplierPerShot<public><native>(Val: float): void

    SetFireRate<public><native>(Val: float): void

    SetIdleSpreadMultiplier<public><native>(Val: float): void

    SetMagazineCapacity<public><native>(Val: int): void

    SetMaxRange<public><native>(Val: float): void

    SetMovingSpreadMultiplier<public><native>(Val: float): void

    SetMuzzleFlash<public><native>(Val: ?particle_system): void

    SetMuzzleOffset<public><native>(Val: (/Verse.org/SpatialMath:)transform): void

    SetOutOfAmmoSound<public><native>(Val: []sound_wave): void

    SetRangeDamageMultiplier<public><native>(Val: []fort_range_damage_multiplier): void

    SetRecoilMultiplier<public><native>(Val: float): void

    SetReloadEndSound<public><native>(Val: []sound_wave): void

    SetReloadInsertSound<public><native>(Val: []sound_wave): void

    SetReloadStartSound<public><native>(Val: []sound_wave): void

    SetReloadTime<public><native>(Val: float): void

    SetShotAmmoCost<public><native>(Val: int): void

    SetSlidingSpreadMultiplier<public><native>(Val: float): void

    SetSprintingSpreadMultiplier<public><native>(Val: float): void

    SetWeaponFireSound<public><native>(Val: []sound_wave): void

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The multiplier that affects the recoil of the weapon when aiming
    # down sights
    var<private> AimDownSightRecoilMultiplier<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The multiplier that affects the weapon spread while aiming down sights
    var<private> AimDownSightSpreadMultiplier<public><native>: float = external {}

    @editable {}
    # The sounds to use when ending aiming down sights
    var<private> AimingDownSightsEndSound<public><native>: []sound_wave = external {}

    @editable {}
    # The sounds to use when starting aiming down sights
    var<private> AimingDownSightsStartSound<public><native>: []sound_wave = external {}

    @editable {}
    # Enable/Disable Aim Down Sights while the weapon is reloading
    var<private> AllowAimDownSightsDuringReload<public><native>: logic = external {}

    @editable {}
    # Enable/Disable Aim Down Sights while in the air
    var<private> AllowAimDownSightsInAir<public><native>: logic = external {}

    @editable {}
    # The particle system to use for weapon bullet shells
    var<private> BulletShells<public><native>: ?particle_system = external {}

    @editable {}
    # The particle system to use for weapon bullet tracers. The FX system's
    # HitDistance parameter will update with impact distance or max range of
    # the weapon.
    var<private> BulletTracer<public><native>: ?particle_system = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The multiplier that affects the weapon spread cooldown over time when
    # not shooting
    var<private> CooldownRateMultiplierOverTime<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The multiplier that affects the weapon spread while crouching
    var<private> CrouchingSpreadMultiplier<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 1000.000000 } }
    # The damage dealt by the weapon
    var<private> Damage<public><native>: float = external {}

    @editable {}
    # The transform by which to offset the bullet shell ejection FX
    var<private> EjectionPortOffset<public><native>: (/Verse.org/SpatialMath:)transform = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The damage multiplier for the environment
    var<private> EnvironmentalDamageMultiplier<public><native>: float = external {}

    @editable {}
    # The sounds to use when equipping the weapon
    var<private> EquipSound<public><native>: []sound_wave = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The multiplier that affects the weapon spread expansion per shot
    var<private> ExpansionRateMultiplierPerShot<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 25.000000 } }
    # The fire rate of the weapon
    var<private> FireRate<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The multiplier that affects the weapon spread while idle
    var<private> IdleSpreadMultiplier<public><native>: float = external {}

    @editable_number(int) { MinValue := option { 1 }; MaxValue := option { 1000 } }
    # The magazine size of the weapon
    var<private> MagazineCapacity<public><native>: int = external {}

    @editable_number(float) { MinValue := option { 0.000000 } }
    # The max range of the weapon
    var<private> MaxRange<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The multiplier that affects the weapon spread while moving
    var<private> MovingSpreadMultiplier<public><native>: float = external {}

    @editable {}
    # The particle system to use for weapon muzzle flash
    var<private> MuzzleFlash<public><native>: ?particle_system = external {}

    @editable {}
    # The transform by which to offset the weapon muzzle
    var<private> MuzzleOffset<public><native>: (/Verse.org/SpatialMath:)transform = external {}

    @editable {}
    # The sounds to use when the weapon is out of ammo
    var<private> OutOfAmmoSound<public><native>: []sound_wave = external {}

    @editable {}
    # Range based damage multiplier
    var<private> RangeDamageMultiplier<public><native>: []fort_range_damage_multiplier = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The multiplier that affects the recoil of the weapon
    var<private> RecoilMultiplier<public><native>: float = external {}

    @editable {}
    # The sounds to use when finishing a reload
    var<private> ReloadEndSound<public><native>: []sound_wave = external {}

    @editable {}
    # The sounds to use when inserting a magazine during reload
    var<private> ReloadInsertSound<public><native>: []sound_wave = external {}

    @editable {}
    # The sounds to use when starting a reload
    var<private> ReloadStartSound<public><native>: []sound_wave = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The reload time of the weapon
    var<private> ReloadTime<public><native>: float = external {}

    @editable_number(int) { MinValue := option { 0 }; MaxValue := option { 10 } }
    # The amount of ammo consumed per shot
    var<private> ShotAmmoCost<public><native>: int = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The multiplier that affects the weapon spread while sliding
    var<private> SlidingSpreadMultiplier<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10.000000 } }
    # The multiplier that affects the weapon spread while sprinting
    var<private> SprintingSpreadMultiplier<public><native>: float = external {}

    @editable {}
    # The sounds to use when firing the weapon
    var<private> WeaponFireSound<public><native>: []sound_wave = external {}
  }

  # Base component for weapon related properties
  fort_weapon_component<public><native> := class<internal><final_super><abstract>(component) {
    # Event that is signalled when the weapon holster state changes
    HolsterChangedEvent<public><final><native>: listenable(tuple()) = external {}

    OnAddedToScene<native><override>(): void

    # Indicates whether the weapon is currently holstered
    var<private> IsHolstered<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4230 }
  # The entity prefab for a creator customizable held item
  held_item_template<public> := class<concrete>(entity) {}

  pistol_mesh<public> := class<final>(mesh_component) {}

  # The entity prefab for a creator customizable pistol
  pistol_template<public> := class<concrete>(entity) {}

  shotgun_mesh<public> := class<final>(mesh_component) {}

  # The entity prefab for a creator customizable shotgun
  shotgun_template<public> := class<concrete>(entity) {}

  sub_machine_gun_mesh<public> := class<final>(mesh_component) {}

  # The entity prefab for a creator customizable SMG
  sub_machine_gun_template<public> := class<concrete>(entity) {}

  @available { MinUploadedAtFNVersion := 4240 }
  torch_mesh<public> := class<final>(mesh_component) {}
}

# Module import path: /Fortnite.com/Assets
(/Fortnite.com:)Assets<public> := module {
  @predicts_compatible
  npc_character_definition<public><native> := class<epic_internal><final><computes> {}
}

Characters<public> := module {
  # Returns the `fort_character` for `InAgent`. Fails if `InAgent` is not
  # a `fort_character`.
  (InAgent: agent).GetFortCharacter<public><native>()<transacts><decides>: fort_character

  # Returns a `game_action_instigator` interface for `InAgent`.
  (InAgent: agent).GetInstigator<public><native>()<transacts>: game_action_instigator

  # Returns the `agent` for `InInstigator`. Fails if `InInstigator` is not
  # an `agent`.
  (InInstigator: game_action_instigator).GetInstigatorAgent<public><native>()<transacts><decides>: agent

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  boar_cosmetic<public> := class<concrete>(entity) {}

  using { /Verse.org/Assets }
  using { /Verse.org/Diagnostics }
  # Verse path: /Fortnite.com/Characters
  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  boar_mesh_component<public> := class<epic_internal><final>(mesh_component) {
    @editable
    var Boar<public>: material = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @export_metadata { Category := "NavigationRequirements"; Key := "Phoebe"; Value := "" }
  @experimental
  boar_template<public> := class<concrete>(entity) {}

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  chicken_cosmetic<public> := class<concrete>(entity) {}

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  chicken_mesh_component<public> := class<epic_internal><final>(mesh_component) {
    @editable
    var Chicken<public>: material = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @export_metadata { Category := "NavigationRequirements"; Key := "Phoebe"; Value := "" }
  @experimental
  chicken_template<public> := class<concrete>(entity) {}

  @available { MinUploadedAtFNVersion := 4400 }
  # The Fortnite Creative mannequin outfit. To dress a Fortnite character in it,
  # call SetCosmetic(OutfitCosmeticCategory, creative_mannequin_outfit) on the
  # fort_cosmetic_loadout_component of the character's entity.
  creative_mannequin_outfit<public> := class<final><concrete>(fort_outfit_cosmetic) {
    Styles<override>: [(/UnrealEngine.com:)Characters.Cosmetics.cosmetic_style]castable_concrete_subtype(
      (/UnrealEngine.com:)Characters.Cosmetics.cosmetic_prefab
    ) = external {}
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # The prefab for the feminine large body type. To make an outfit with this
  # body type, make a prefab in the editor based on it, remove its existing mesh
  # component (a placeholder cube), add a mesh component with your mesh, then
  # subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your
  # prefab in Styles. An entity has only one component of each type, so the
  # placeholder has to be removed before the new mesh component is added.
  feminine_large_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab) {
    DescriptionComponent<override>: description_component = external {}
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # The prefab for the feminine medium body type. To make an outfit with this
  # body type, make a prefab in the editor based on it, remove its existing mesh
  # component (a placeholder cube), add a mesh component with your mesh, then
  # subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your
  # prefab in Styles. An entity has only one component of each type, so the
  # placeholder has to be removed before the new mesh component is added.
  feminine_medium_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab) {
    DescriptionComponent<override>: description_component = external {}
  }

  using { /UnrealEngine.com }
  using { /Verse.org/Native }
  using { /Verse.org/Presentation }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  # Verse path: /Fortnite.com/Characters
  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating an amplified launch impulse when jumping from a
  # ledge while sprinting
  fort_boosted_jump_component<public><native> := class<epic_internal><final_super>(component, enableable) {
    BoostedJumpEvent<public><native>: listenable(entity) = external {}

    Disable<native><override>(): void

    Enable<native><override>(): void

    IsEnabled<native><override>()<transacts><decides>: void

    SetHorizontalVelocity<public><native>(NewHorizontalVelocity: float)<transacts>: void

    SetVerticalVelocity<public><native>(NewVerticalVelocity: float)<transacts>: void

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Horizontal velocity the character is instantly boosted to when performing
    # a boosted jump, in cm/s.
    var<private> HorizontalVelocity<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Vertical jump velocity during a boosted jump, in cm/s.
    var<private> VerticalVelocity<public><native>: float = external {}
  }

  using { /Fortnite.com/Game }
  using { /UnrealEngine.com/Temporary/SpatialMath }
  using { /Verse.org/SpatialMath }
  # Main API implemented by Fortnite characters.
  fort_character<public><native> := interface<epic_internal><unique>(
    positional,
    healable,
    healthful,
    damageable,
    shieldable,
    game_action_instigator,
    game_action_causer
  ) {
    # Apply a force to a ‘fort_character’ with units in Newtons. Will not do
    # anything if physics is disabled.
    ApplyForce<public>(Force: (/Verse.org/SpatialMath:)vector3): void

    # Apply a linear impulse to a ‘fort_character’ with units in Newton*seconds.
    # Will not do anything if physics is disabled.
    ApplyLinearImpulse<public>(LinearImpulse: (/Verse.org/SpatialMath:)vector3): void

    # Signaled when this `fort_character` changes crouch state.
    # Sends `tuple` payload:
    #  - 0: the `fort_character` that changed crouch states.
    #  - 1: `true` if the character is crouching. `false` if the character is
    #       not crouching.
    CrouchedEvent<public>(): listenable(tuple(fort_character, logic))

    # Signaled when this `fort_character` is eliminated from the match.
    EliminatedEvent<public>(): listenable(elimination_result)

    # Returns the agent associated with this `fort_character`. Use this when
    # interacting with APIs that require an `agent` reference.
    GetAgent<public>()<transacts><decides>: agent

    # Returns the entity associated with this `fort_character`. Use this when
    # interacting with APIs that require an `entity` reference.
    GetEntity<public>()<transacts><decides>: entity

    @available { MinUploadedAtFNVersion := 4400 }
    # Returns the transform this `fort_character` is looking or aiming from,
    # with identity scale.
    GetGlobalViewTransform<public>()<transacts>: (/Verse.org/SpatialMath:)transform

    # Returns a ‘fort_character’s linear velocity in meters/second.
    GetLinearVelocity<public>()<reads>: (/Verse.org/SpatialMath:)vector3

    # Returns a ‘fort_character’s mass in kilograms.
    GetMass<public>()<reads>: float

    # Returns the location where this `fort_character` is looking or
    # aiming from.
    GetViewLocation<public>()<transacts>: (/UnrealEngine.com/Temporary/SpatialMath:)vector3

    # Returns the rotation where this `fort_character` is looking or aiming at.
    GetViewRotation<public>()<transacts>: (/UnrealEngine.com/Temporary/SpatialMath:)rotation

    # Sets this `fort_character` visibility to invisible.
    Hide<public>(): void

    # Succeeds if this `fort_character` is in the world and has not been
    # eliminated. Most fort_character actions will silently fail if this fails.
    # Please test IsActive if you want to handle these failure cases rather than
    # allow them to silently fail.
    IsActive<public>()<transacts><decides>: void

    # Succeeds if this `fort_character` is crouching.
    IsCrouching<public>()<transacts><decides>: void

    # Succeeds if this `fort_character` is in the 'Down But Not Out' state. In
    # this state the character is down but can still be revived by teammates for
    # a period of time.
    IsDownButNotOut<public>()<transacts><decides>: void

    # Succeeds if this `fort_character` is in falling locomotion state.
    IsFalling<public>()<transacts><decides>: void

    # Succeeds if this `fort_character` is in flying locomotion state.
    IsFlying<public>()<transacts><decides>: void

    # Succeeds if this `fort_character` is in gliding locomotion state.
    IsGliding<public>()<transacts><decides>: void

    # Succeeds if this `fort_character` is standing in the air.
    IsInAir<public>()<transacts><decides>: void

    # Succeeds if this `fort_character` is inside water volume.
    IsInWater<public>()<transacts><decides>: void

    # Succeeds if this `fort_character` is standing on the ground.
    IsOnGround<public>()<transacts><decides>: void

    # Succeeds if this `fort_character` can be damaged. Fails if this
    # `fort_character` cannot be damaged.
    IsVulnerable<public>()<transacts><decides>: void

    # Signaled when this `fort_character` jumps. Returns a listenable with a
    # payload of this `fort_character`.
    JumpedEvent<public>(): listenable(fort_character)

    # Puts this `fort_character` into stasis, preventing certain types of
    # movement specified by `Args`.
    PutInStasis<public>(Args: stasis_args)<transacts>: void

    # Release this `fort_character` from stasis.
    ReleaseFromStasis<public>()<transacts>: void

    # Set a ‘fort_character’s linear velocity in meters/second. Will not do
    # anything if physics is disabled.
    SetLinearVelocity<public>(LinearVelocity: (/Verse.org/SpatialMath:)vector3): void

    # Control if this `fort_character` can be damaged.
    SetVulnerability<public>(Vulnerable: logic)<transacts>: void

    # Sets this `fort_character` visibility to visible.
    Show<public>(): void

    # Signaled when this `fort_character` changes sprint state.
    # Sends `tuple` payload:
    #  - 0: the `fort_character` that changed sprint state.
    #  - 1: `true` if the character is sprinting. `false` if the character
    #       stopped sprinting.
    SprintedEvent<public>(): listenable(tuple(fort_character, logic))

    # Teleports this `fort_character` to the provided `Position` and applies the
    # yaw and pitch of `Rotation`. Will fail if the `Position` specified is e.g.
    # outside of the playspace or specifies a place where the character
    # cannot fit.
    TeleportTo<public>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation
    )<transacts><decides>: void

    @available { MinUploadedAtFNVersion := 4400 }
    # Teleports this `fort_character` to the provided `Position` and applies the
    # yaw and pitch of `Rotation`. Will fail if the `Position` specified is e.g.
    # outside of the playspace or specifies a place where the character
    # cannot fit.
    TeleportTo<public>(
      Position: (/Verse.org/SpatialMath:)vector3,
      Rotation: (/Verse.org/SpatialMath:)rotation
    )<transacts><decides>: void
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # The Fortnite cosmetic component. Takes the place of cosmetic_component on an
  # entity. Subclasses such as fort_outfit_cosmetic_component add the data for a
  # kind of cosmetic.
  fort_cosmetic_component<public><native> := class<epic_internal>(
    (/UnrealEngine.com:)Characters.Cosmetics.cosmetic_component
  ) {}

  @available { MinUploadedAtFNVersion := 4400 }
  # Dresses the Fortnite character linked to this entity with the loadout's
  # outfit, using the full Fortnite character customization.
  # Players are re-dressed in place on top of their own loadout, which is
  # left untouched.
  # NPCs spawned by fort_npc_component are re-dressed in place, and their later
  # spawns wear the outfit.
  # This component requires linking to a Fortnite character.
  fort_cosmetic_loadout_component<public><native> := class<epic_internal><final>(
    (/UnrealEngine.com:)Characters.Cosmetics.cosmetic_loadout_component
  ) {}

  @available { MinUploadedAtFNVersion := 4400 }
  # The entity prefab for a Fortnite cosmetic: a cosmetic_prefab whose cosmetic
  # component is a fort_cosmetic_component.
  fort_cosmetic_prefab<public><native> := class<epic_internal><concrete>(
    (/UnrealEngine.com:)Characters.Cosmetics.cosmetic_prefab
  ) {
    CosmeticComponent<override>: fort_cosmetic_component = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating crouch settings to drive Fortnite crouched movement
  fort_crouch_component<public><native> := class<epic_internal><final_super>(component, enableable, fort_strafeable) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    EnterCrouchEvent<public><native>: listenable(entity) = external {}

    ExitCrouchEvent<public><native>: listenable(entity) = external {}

    IsEnabled<native><override>()<transacts><decides>: void

    SetBackwardSpeedModifier<native><override>(NewBackwardSpeedModifier: float)<transacts>: void

    SetCrouchJogSpeed<public><native>(NewCrouchJogSpeed: float)<transacts>: void

    SetCrouchRunSpeed<public><native>(NewCrouchRunSpeed: float)<transacts>: void

    SetCrouchWalkSpeed<public><native>(NewCrouchWalkSpeed: float)<transacts>: void

    SetSidewaysSpeedModifier<native><override>(NewSidewaysSpeedModifier: float)<transacts>: void

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 1.000000 } }
    # Ground speed multiplier, from 0.0 to 1.0, while moving backwards crouched.
    var BackwardSpeedModifier<override><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 1.000000 } }
    # Ground speed multiplier, from 0.0 to 1.0, while moving sideways crouched.
    var SidewaysSpeedModifier<override><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Ground speed while jogging crouched, in cm/s. The character is always
    # running when moving forward, so this applies when it isn't, such
    # as backward.
    var<private> CrouchJogSpeed<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Ground speed while running crouched, in cm/s. By default, the character is
    # always considered to be running when moving forward, so this is the
    # forward crouched speed.
    var<private> CrouchRunSpeed<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Ground speed while walking crouched, in cm/s.
    var<private> CrouchWalkSpeed<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating Down But Not Out settings for a Fortnite character
  fort_down_but_not_out_component<public><native> := class<epic_internal><final_super>(component, enableable) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    EnterDBNOEvent<public><native>: listenable(entity) = external {}

    ExitDBNOEvent<public><native>: listenable(entity) = external {}

    IsEnabled<native><override>()<transacts><decides>: void

    SetMaxSpeed<public><native>(NewMaxSpeed: float)<transacts>: void

    SetPercentageHealthAfterRevive<public><native>(NewPercentageHealthAfterRevive: float)<transacts>: void

    SetRevivable<public><native>(NewRevivable: logic)<transacts>: void

    SetTimeToRevive<public><native>(NewTimeToRevive: float)<transacts>: void

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Maximum movement speed while in the downed state, in cm/s.
    var<private> MaxSpeed<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 100.000000 } }
    # Percentage of maximum health restored by a successful revive.
    var<private> PercentageHealthAfterRevive<public><native>: float = external {}

    @editable {}
    # Whether the character can be revived by interaction while downed.
    var<private> Revivable<public><native>: logic = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 3600.000000 } }
    # Seconds a reviver must hold the revive interaction to complete it.
    var<private> TimeToRevive<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating a deployable glider providing steerable,
  # speed-limited descent
  fort_glide_component<public><native> := class<epic_internal><final_super>(component, enableable) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    EnterGlideEvent<public><native>: listenable(entity) = external {}

    ExitGlideEvent<public><native>: listenable(entity) = external {}

    IsEnabled<native><override>()<transacts><decides>: void

    SetAutoDeployHeight<public><native>(NewAutoDeployHeight: float)<transacts>: void

    SetGliderRedeploy<public><native>(NewGliderRedeploy: logic)<transacts>: void

    SetLateralFriction<public><native>(NewLateralFriction: float)<transacts>: void

    SetMaxLateralSpeed<public><native>(NewMaxLateralSpeed: float)<transacts>: void

    SetMinimumDeployHeight<public><native>(NewMinimumDeployHeight: float)<transacts>: void

    SetTerminalVelocity<public><native>(NewTerminalVelocity: float)<transacts>: void

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 100000.000000 } }
    # Height above the ground at which the glider deploys automatically, in cm.
    var<private> AutoDeployHeight<public><native>: float = external {}

    @editable {}
    # If true, the glider can be redeployed mid-air when the character is at a
    # sufficient height.
    var<private> GliderRedeploy<public><native>: logic = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 100.000000 } }
    # Horizontal friction applied while gliding, damping lateral drift.
    var<private> LateralFriction<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Maximum horizontal speed while gliding, in cm/s.
    var<private> MaxLateralSpeed<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 100000.000000 } }
    # Minimum height above the ground at which the glider can be deployed,
    # in cm.
    var<private> MinimumDeployHeight<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Maximum downward speed while gliding, in cm/s.
    var<private> TerminalVelocity<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating traversal over low obstacles at full forward speed
  fort_hurdle_component<public><native> := class<epic_internal><final_super>(component, enableable) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    HurdleEvent<public><native>: listenable(entity) = external {}

    IsEnabled<native><override>()<transacts><decides>: void

    SetAutoHurdle<public><native>(NewAutoHurdle: logic)<transacts>: void

    SetHurdleOverJumpableObjects<public><native>(NewHurdleOverJumpableObjects: logic)<transacts>: void

    @editable {}
    # Whether the character automatically hurdles.
    var<private> AutoHurdle<public><native>: logic = external {}

    @editable {}
    # Whether the character can hurdle over low obstacles when they can be
    # jumped over.
    var<private> HurdleOverJumpableObjects<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating jumping settings to drive Fortnite movement settings
  fort_jump_component<public><native> := class<epic_internal><final_super>(component, enableable) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    IsEnabled<native><override>()<transacts><decides>: void

    JumpEvent<public><native>: listenable(entity) = external {}

    SetJumpChainInterval<public><native>(NewJumpChainInterval: float)<transacts>: void

    SetJumpChainVelocityScalars<public><native>(NewJumpChainVelocityScalars: []float)<transacts>: void

    SetJumpVelocity<public><native>(NewJumpVelocity: float)<transacts>: void

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 3600.000000 } }
    # The max time between jumps, sequencing through values in
    # the JumpChainVelocityScalars.
    var<private> JumpChainInterval<public><native>: float = external {}

    @editable
    # Penalty applied to the `JumpVelocity` when jumping in quick succession.
    # Index 0 is the first jump.
    var<private> JumpChainVelocityScalars<public><native>: []float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Initial vertical velocity applied when the pawn jumps, in cm/s.
    var<private> JumpVelocity<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating base movement capability: ground speeds and airborne
  # directional control
  fort_locomotion_component<public><native> := class<epic_internal><final_super>(
    component,
    fort_strafeable,
    enableable
  ) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    EnterInAirEvent<public><native>: listenable(entity) = external {}

    ExitInAirEvent<public><native>: listenable(entity) = external {}

    IsEnabled<native><override>()<transacts><decides>: void

    SetAcceleration<public><native>(NewAcceleration: float)<transacts>: void

    SetAirControl<public><native>(NewAirControl: float)<transacts>: void

    SetBackwardSpeedModifier<native><override>(NewBackwardSpeedModifier: float)<transacts>: void

    SetJogSpeed<public><native>(NewJogSpeed: float)<transacts>: void

    SetRunSpeed<public><native>(NewRunSpeed: float)<transacts>: void

    SetSidewaysSpeedModifier<native><override>(NewSidewaysSpeedModifier: float)<transacts>: void

    SetWalkSpeed<public><native>(NewWalkSpeed: float)<transacts>: void

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 1.000000 } }
    # Ground speed multiplier, from 0.0 to 1.0, while moving backwards.
    var BackwardSpeedModifier<override><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 1.000000 } }
    # Ground speed multiplier, from 0.0 to 1.0, while moving sideways.
    var SidewaysSpeedModifier<override><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 100000.000000 } }
    # Sets the maximum acceleration, which is the rate of change of velocity.
    var<private> Acceleration<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 1.000000 } }
    # Degree of horizontal control, from 0.0 to 1.0, the character has
    # while airborne.
    var<private> AirControl<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Ground speed while jogging, in cm/s. The character is always running when
    # moving forward, so this applies when it isn't, such as backward.
    var<private> JogSpeed<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Ground speed while running, in cm/s. By default, the character is always
    # considered to be running when moving forward, so this is the
    # forward speed.
    var<private> RunSpeed<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Minimum movement speed (cm/s) the character can move. Clamps at 0.0.
    var<private> WalkSpeed<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating traversal onto ledges above hurdle height
  fort_mantle_component<public><native> := class<epic_internal><final_super>(component, enableable) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    IsEnabled<native><override>()<transacts><decides>: void

    MantleEvent<public><native>: listenable(entity) = external {}

    SetMinLedgeHeight<public><native>(NewMinLedgeHeight: float)<transacts>: void

    SetMinLedgeHeightInWater<public><native>(NewMinLedgeHeightInWater: float)<transacts>: void

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Minimum ledge height the character can mantle onto, in cm.
    var<private> MinLedgeHeight<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Minimum ledge height the character can mantle onto while in water, in cm.
    var<private> MinLedgeHeightInWater<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # A Fortnite outfit. A fort_cosmetic_loadout_component dresses the Fortnite
  # character linked to its entity in it. To make one, subclass it and map
  # DefaultCosmeticStyle in Styles to a prefab made in the editor based on a
  # body type template such as masculine_medium_outfit_template. The template
  # the prefab is based on sets the body type.
  fort_outfit_cosmetic<public><native> := class<abstract>((/UnrealEngine.com:)Characters.Cosmetics.cosmetic) {}

  @available { MinUploadedAtFNVersion := 4400 }
  # The Fortnite cosmetic component of an outfit. Also stores the outfit's face
  # for native code.
  fort_outfit_cosmetic_component<public><native> := class<epic_internal><final>(fort_cosmetic_component) {}

  @available { MinUploadedAtFNVersion := 4400 }
  # The entity prefab for a Fortnite outfit: a fort_cosmetic_prefab whose
  # cosmetic component is a fort_outfit_cosmetic_component.
  fort_outfit_cosmetic_prefab<public><native> := class<epic_internal><concrete>(fort_cosmetic_prefab) {
    CosmeticComponent<override>: fort_outfit_cosmetic_component = external {}

    MeshComponent<public><native>: mesh_component = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # The entity prefab to customize a player character
  fort_player_character<public><native> := class<concrete>(entity) {
    # Grants an amplified vertical and horizontal launch when jumping from a
    # ledge while sprinting.
    BoostedJumpComponent<public><native>: fort_boosted_jump_component = external {}

    @available { MinUploadedAtFNVersion := 4400 }
    # Holds the cosmetics applied to the character, one per cosmetic category.
    # Without a cosmetic, the character keeps the player's own look.
    CosmeticLoadoutComponent<public><native>: (/UnrealEngine.com:)Characters.Cosmetics.cosmetic_loadout_component = external {}

    # Grants a crouched stance with a reduced movement speed and
    # collision profile.
    CrouchComponent<public><native>: fort_crouch_component = external {}

    # Provides the name and descriptions representing this character in
    # developer-facing UI.
    DescriptionComponent<public><native>: description_component = external {}

    @available { MinUploadedAtFNVersion := 4400 }
    # Grants a downed state in place of elimination, providing reduced-speed
    # crawling and a revive window for teammates.
    DownButNotOutComponent<public><native>: fort_down_but_not_out_component = external {}

    # Grants a deployable glider providing steerable, speed-limited descent.
    GlideComponent<public><native>: fort_glide_component = external {}

    # Grants traversal over low obstacles without loss of forward speed.
    HurdleComponent<public><native>: fort_hurdle_component = external {}

    # Provides the icon representing this character in developer-facing UI.
    IconComponent<public><native>: icon_component = external {}

    # Grants a vertical launch.
    JumpComponent<public><native>: fort_jump_component = external {}

    # Core locomotion for the character, which includes ground movement
    # and falling.
    LocomotionComponent<public><native>: fort_locomotion_component = external {}

    # Grants traversal onto ledges above hurdle height.
    MantleComponent<public><native>: fort_mantle_component = external {}

    # Enables possession and control of this character.
    PossessableComponent<public><native>: possessable_component = external {}

    # Grants controlled free-fall.
    SkydiveComponent<public><native>: fort_skydive_component = external {}

    # Grants a momentum-preserving slide out of a run.
    SlideComponent<public><native>: fort_slide_component = external {}

    # Grants Sprint: a raised movement speed sustained by energy.
    SprintComponent<public><native>: fort_sprint_component = external {}

    @available { MinUploadedAtFNVersion := 4400 }
    # Faces the owner's camera direction, or a target when locked. Remove to
    # face the movement direction.
    StrafeComponent<public><native>: fort_strafe_component = external {}

    # Grants the character the ability to traverse water at the surface.
    SwimComponent<public><native>: fort_swim_component = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating free-fall descent with lateral steering and a capped
  # fall speed
  fort_skydive_component<public><native> := class<epic_internal><final_super>(component, enableable) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    EnterSkydiveEvent<public><native>: listenable(entity) = external {}

    ExitSkydiveEvent<public><native>: listenable(entity) = external {}

    IsEnabled<native><override>()<transacts><decides>: void

    SetDivingLateralFriction<public><native>(NewDivingLateralFriction: float)<transacts>: void

    SetDivingMaxLateralSpeed<public><native>(NewDivingMaxLateralSpeed: float)<transacts>: void

    SetDivingTerminalVelocity<public><native>(NewDivingTerminalVelocity: float)<transacts>: void

    SetFreeFallLateralFriction<public><native>(NewFreeFallLateralFriction: float)<transacts>: void

    SetFreeFallMaxLateralSpeed<public><native>(NewFreeFallMaxLateralSpeed: float)<transacts>: void

    SetFreeFallTerminalVelocity<public><native>(NewFreeFallTerminalVelocity: float)<transacts>: void

    SetMaxAcceleration<public><native>(NewMaxAcceleration: float)<transacts>: void

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 100.000000 } }
    # Horizontal friction applied while diving, damping lateral drift.
    var<private> DivingLateralFriction<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Maximum horizontal speed while diving, in cm/s.
    var<private> DivingMaxLateralSpeed<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Maximum downward speed while diving straight down, in cm/s. Blended with
    # FreeFallTerminalVelocity by dive angle.
    var<private> DivingTerminalVelocity<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 100.000000 } }
    # Horizontal friction applied while free falling without diving, damping
    # lateral drift.
    var<private> FreeFallLateralFriction<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Maximum horizontal speed while free falling without diving, in cm/s.
    var<private> FreeFallMaxLateralSpeed<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Maximum downward speed while free falling without diving, in cm/s.
    var<private> FreeFallTerminalVelocity<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 100000.000000 } }
    # Maximum acceleration achievable while skydiving, in cm/s^2.
    var<private> MaxAcceleration<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating a momentum-preserving slide with optional
  # slide-kick functionality
  fort_slide_component<public><native> := class<epic_internal><final_super>(component, enableable) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    EnterSlideEvent<public><native>: listenable(entity) = external {}

    ExitSlideEvent<public><native>: listenable(entity) = external {}

    IsEnabled<native><override>()<transacts><decides>: void

    SetMaxSlideSpeed<public><native>(NewMaxSlideSpeed: float)<transacts>: void

    SetSlideKick<public><native>(NewSlideKick: logic)<transacts>: void

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Maximum speed the character can reach while sliding, in cm/s. At or below
    # the minimum slide speed (400 by default), the character cannot slide.
    var<private> MaxSlideSpeed<public><native>: float = external {}

    @editable {}
    # If true, the character's slide impacts enemies, performing Slide
    # Kick damage.
    var<private> SlideKick<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating sprint settings to drive Fortnite sprinting movement
  fort_sprint_component<public><native> := class<epic_internal><final_super>(component, enableable) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    EnterSprintEvent<public><native>: listenable(entity) = external {}

    ExitSprintEvent<public><native>: listenable(entity) = external {}

    IsEnabled<native><override>()<transacts><decides>: void

    SetShoulderBash<public><native>(NewShoulderBash: logic)<transacts>: void

    SetSprintAcceleration<public><native>(NewAcceleration: float)<transacts>: void

    SetSprintEnergyCost<public><native>(NewSprintEnergyCost: float)<transacts>: void

    SetSprintJumpEnergyCost<public><native>(NewSprintJumpEnergyCost: float)<transacts>: void

    SetSprintSpeed<public><native>(NewSprintSpeed: float)<transacts>: void

    @editable {}
    # Determines if a character can shoulder bash through closed doors
    # while sprinting.
    var<private> ShoulderBash<public><native>: logic = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 100000.000000 } }
    # Sets the maximum acceleration, which is the rate of change of velocity.
    var<private> SprintAcceleration<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Energy consumption per second, when actively Sprinting.
    var<private> SprintEnergyCost<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Energy consumed each time the character jumps while sprinting.
    var<private> SprintJumpEnergyCost<public><native>: float = external {}

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Ground speed while sprinting, in cm/s.
    var<private> SprintSpeed<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # Without this component, characters rotate toward their movement direction.
  # When enabled, a possessed character faces its owner's camera direction, or a
  # valid TargetLock when one is set.
  fort_strafe_component<public><native> := class<epic_internal><final_super>(component, enableable) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    IsEnabled<native><override>()<transacts><decides>: void

    SetTargetLock<public><native>(NewTargetLock: ?entity)<transacts>: void

    @editable
    # When set to an entity with a transform_component, faces that entity while
    # strafing. Otherwise, uses the owner's camera direction if possessed.
    var<private> TargetLock<public><native>: ?entity = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Implemented by movement components whose ground speed depends on the angle
  # between the movement direction and the character's facing. Applies while
  # jogging or running; walking keeps full speed.
  fort_strafeable<public><native> := interface<epic_internal> {
    SetBackwardSpeedModifier<public>(NewBackwardSpeedModifier: float)<transacts>: void

    SetSidewaysSpeedModifier<public>(NewSidewaysSpeedModifier: float)<transacts>: void

    var<private> BackwardSpeedModifier<public>: float

    var<private> SidewaysSpeedModifier<public>: float
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Component encapsulating surface water traversal with a dedicated
  # movement speed
  fort_swim_component<public><native> := class<epic_internal><final_super>(component, enableable) {
    Disable<native><override>(): void

    Enable<native><override>(): void

    EnterSwimEvent<public><native>: listenable(entity) = external {}

    ExitSwimEvent<public><native>: listenable(entity) = external {}

    IsEnabled<native><override>()<transacts><decides>: void

    SetSwimSpeed<public><native>(NewSwimSpeed: float)<transacts>: void

    @editable_number(float) { MinValue := option { 0.000000 }; MaxValue := option { 10000.000000 } }
    # Maximum speed while swimming, in cm/s.
    var<private> SwimSpeed<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4400 }
  @export_metadata { Category := "NavigationRequirements"; Key := "Phoebe"; Value := "" }
  @experimental
  # The entity prefab for a creator customizable guard
  guard_template<public> := class<concrete>(entity) {}

  @available { MinUploadedAtFNVersion := 4400 }
  # The prefab for the masculine large body type. To make an outfit with this
  # body type, make a prefab in the editor based on it, remove its existing mesh
  # component (a placeholder cube), add a mesh component with your mesh, then
  # subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your
  # prefab in Styles. An entity has only one component of each type, so the
  # placeholder has to be removed before the new mesh component is added.
  masculine_large_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab) {
    DescriptionComponent<override>: description_component = external {}
  }

  @available { MinUploadedAtFNVersion := 4400 }
  # The prefab for the masculine medium body type. To make an outfit with this
  # body type, make a prefab in the editor based on it, remove its existing mesh
  # component (a placeholder cube), add a mesh component with your mesh, then
  # subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your
  # prefab in Styles. An entity has only one component of each type, so the
  # placeholder has to be removed before the new mesh component is added.
  masculine_medium_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab) {
    DescriptionComponent<override>: description_component = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  raptor_cosmetic<public> := class<concrete>(entity) {}

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  raptor_mesh_component<public> := class<epic_internal><final>(mesh_component) {
    @editable
    var ML_JungleRaptor_Dinosaur<public>: material = external {}

    @editable
    var ML_JungleRaptor_Dinosaur_eye<public>: material = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @export_metadata { Category := "NavigationRequirements"; Key := "Phoebe"; Value := "" }
  @experimental
  raptor_template<public> := class<concrete>(entity) {}

  # Parameters for `fort_character.PutInStasis` function.
  stasis_args<public><native> := struct {
    # Controls if `fort_character` can still perform emotes while in stasis.
    AllowEmotes<public><native>: logic = external {}

    # Controls if `fort_character` can still fall while in stasis.
    AllowFalling<public><native>: logic = external {}

    # Controls if `fort_character` can still turn while in stasis.
    AllowTurning<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  wolf_cosmetic<public> := class<concrete>(entity) {}

  @available { MinUploadedAtFNVersion := 4300 }
  @experimental
  wolf_mesh_component<public> := class<epic_internal><final>(mesh_component) {
    @editable
    var Wolf<public>: material = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  @export_metadata { Category := "NavigationRequirements"; Key := "Phoebe"; Value := "" }
  @experimental
  wolf_template<public> := class<concrete>(entity) {}
}

Devices<public> := module {
  # Returns the simulation entity at the root of the experience this
  # `creative_device` is operating within.
  #   * The simulation entity is the rootmost entity in an experience.
  #   * Fails if this `creative_device` is not operating in a context with a
  #     valid SimulationEntity.
  (
    CreativeDevice: creative_device
  ).(/Fortnite.com/Devices:)GetSimulationEntity<public><native>()<transacts><decides>: entity

  # Returns the simulation entity at the root of the experience this
  # `creative_object` is operating within.
  #   * The simulation entity is the rootmost entity in an experience.
  #   * Fails if this `creative_object` is not operating in a context with a
  #     valid SimulationEntity.
  (
    CreativeObject: creative_object
  ).(/Fortnite.com/Devices:)GetSimulationEntity<public><native>()<transacts><decides>: entity

  # Returns the `fort_playspace` that `CreativeObject` belongs to.
  (CreativeObject: creative_object_interface).GetPlayspace<public><native>()<transacts>: fort_playspace

  @deprecated { Message := "Use the `has_tags` interface on the creative object instead of `GetTags`." }
  # Returns a queryable `tag_view` which can be used to query the tags
  # on `CreativeObject`.
  (CreativeObject: creative_object_interface).GetTags<public><native>()<transacts>: tag_view

  @deprecated { Message := "Use the overload that takes a tag type instead of a tag instance." }
  # DEPRECATED - use corresponding extension methods that takes a tag type
  # instead of a tag instance.
  # Generates a `creative_object_interface` for every creative object that has
  # been marked with the specified `Tag`. Will not find anything if called on a
  # default constructed object.
  (InCreativeDevice: creative_device).FindCreativeObjectsWithTag<public>(
    Tag: tag
  )<transacts>: generator(creative_object_interface) = external {}

  # Generates a `creative_object_interface` for every creative object that has
  # any tag of type `tag_type`. Will not find anything if called on a default
  # constructed object.
  (InCreativeDevice: creative_device).FindCreativeObjectsWithTag<public>(
    tag_type: castable_subtype(tag)
  )<transacts>: generator(creative_object_interface) = external {}

  @deprecated { Message := "Use the overload that takes a tag type instead of a tag instance." }
  # DEPRECATED - use corresponding extension methods that takes a tag type
  # instead of a tag instance.
  # Generates a `creative_object_interface` for every creative object that has
  # been marked with the specified `Tag`. Will not find anything if called on a
  # default constructed object.
  (InCreativeDevice: creative_device_base).FindCreativeObjectsWithTag<public>(
    Tag: tag
  )<transacts>: generator(creative_object_interface) = external {}

  # Generates a `creative_object_interface` for every creative object that has
  # any tag of type `tag_type`. Will not find anything if called on a default
  # constructed object.
  (InCreativeDevice: creative_device_base).FindCreativeObjectsWithTag<public>(
    tag_type: castable_subtype(tag)
  )<transacts>: generator(creative_object_interface) = external {}

  @deprecated { Message := "Use the overload that takes a tag type instead of a tag instance." }
  # DEPRECATED - use corresponding extension methods that takes a tag type
  # instead of a tag instance.
  # Generates a `creative_object_interface` for every creative object that has
  # been marked with the specified `Tag`. Will not find anything if called on an
  # `entity` that is not in the scene.
  (InEntity: entity).FindCreativeObjectsWithTag<public><native>(
    Tag: tag
  )<transacts>: generator(creative_object_interface)

  # Generates a `creative_object_interface` for every creative object that has
  # any tag of type `tag_type`. Will not find anything if called on an `entity`
  # that is not in the scene.
  (InEntity: entity).FindCreativeObjectsWithTag<public><native>(
    tag_type: castable_subtype(tag)
  )<transacts>: generator(creative_object_interface)

  @available { MinUploadedAtFNVersion := 3300 }
  @deprecated { Message := "Use the overload that takes a tag type instead of a tag instance." }
  # DEPRECATED - use corresponding extension methods that takes a tag type
  # instead of a tag instance.
  # Generates a `creative_object_interface` for every creative object that has
  # been marked with the specified `Tag`. Will not find anything if called on an
  # `npc_behavior` that is not simulating.
  (InNPCBehavior: npc_behavior).FindCreativeObjectsWithTag<public><native>(
    Tag: tag
  )<transacts>: generator(creative_object_interface)

  # Generates a `creative_object_interface` for every creative object that has
  # any tag of type `tag_type`. Will not find anything if called on an
  # `npc_behavior` that is not simulating.
  (InNPCBehavior: npc_behavior).FindCreativeObjectsWithTag<public><native>(
    tag_type: castable_subtype(tag)
  )<transacts>: generator(creative_object_interface)

  using { /Fortnite.com/AI }
  using { /Fortnite.com/Playspaces }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation/Tags }
  # Module import path: /Fortnite.com/Devices/CreativeAnimation
  CreativeAnimation<public> := module {
    # Returns an `animation_controller` used to animate `Prop`. Only a subset of
    # `creative_prop` types can be animated, though this may change in the
    # future. A few examples of props that cannot be animated yet are:
    #  * Walls attached to buildings
    #  * Treasure chests
    #  * Loot llamas
    (Prop: creative_prop).GetAnimationController<public>()<transacts><decides>: animation_controller = external {}

    # Module import path: /Fortnite.com/Devices/CreativeAnimation/InterpolationTypes
    # Convenience interpolation modes. These built in modes are based on the CSS
    # animation standard: https://www.w3.org/TR/css-easing-1/
    InterpolationTypes<public> := module {
      # `Ease` animations start slowly, speed up, then end slowly. The speed of
      # the animation is slightly slower at the end than the start.
      (/Fortnite.com/Devices/CreativeAnimation/InterpolationTypes:)Ease<public>: cubic_bezier_parameters = external {}

      # `EaseIn` animations start slow, then speed up towards the end.
      (/Fortnite.com/Devices/CreativeAnimation/InterpolationTypes:)EaseIn<public>: cubic_bezier_parameters = external {}

      # `EaseInOut` animations are similar to `Ease` but the start and end
      # animation speed is symmetric.
      (/Fortnite.com/Devices/CreativeAnimation/InterpolationTypes:)EaseInOut<public>: cubic_bezier_parameters = external {}

      # `EaseOut` animations start fast, then slow down towards the end.
      (/Fortnite.com/Devices/CreativeAnimation/InterpolationTypes:)EaseOut<public>: cubic_bezier_parameters = external {}

      # `Linear` animations move at a constant speed.
      (/Fortnite.com/Devices/CreativeAnimation/InterpolationTypes:)Linear<public>: cubic_bezier_parameters = external {}
    }

    # Used to move and animate the position of `creative_prop` objects.
    #  * See `creative_prop.GetAnimationController` for information on acquiring
    #    an instance of an `animation_controller` for a given `creative_prop`.
    #  * See `SetAnimation` for details on authoring movement and animations.
    animation_controller<public><native> := class<epic_internal> {
      # Suspends at the callsite until the next `keyframe_delta` is finished.
      # This will also return if the animation is aborted or not playing. See
      # `await_next_keyframe_result` if your code needs to take different paths
      # based on why `AwaitNextKeyframe` returned.
      AwaitNextKeyframe<public><native>()<suspends>: await_next_keyframe_result

      # Returns the current state of this `animation_controller`.
      GetState<public><native>()<transacts>: animation_controller_state

      # Succeeds if this `animation_controller`s target is still valid (i.e.,
      # the target has not been disposed of either via `Dispose` or through any
      # external system.)
      IsValid<public><native>()<transacts><decides>: void

      # Signaled each time a keyframe is reached. Callback(KeyframeIndex:int,
      # InReverse:logic). Note that the KeyframeIndex in the callback is
      # generally in [1, NumDeltaKeyframes] except that in a PingPong animation
      # the final keyframe played in reverse is identified as index 0. This is
      # because SetAnimation takes *delta* keyframes whereas this event notifies
      # the listener that a specific keyframe has been reached.
      KeyframeReachedEvent<public><native>: listenable(tuple(int, logic)) = external {}

      # Signaled when the entire animation is complete. This will only fire for
      # `OneShot` animations.
      MovementCompleteEvent<public><native>: listenable(tuple()) = external {}

      # Pauses the animation if it is already playing.
      Pause<public>(): void = external {}

      # Starts or resumes playback of the animation.
      Play<public>(): void = external {}

      # Sets the animation for the `animation_controller`. Animations are
      # processed in the order provided in `Keyframes`. See notes in
      # `keyframe_delta` and `animation_mode` for more details on controlling
      # the animations.
      SetAnimation<public>(Keyframes: []keyframe_delta, ?Mode: animation_mode): void = external {}

      # Signaled when the state has changed. Use `GetState` to get the
      # new state.
      StateChangedEvent<public><native>: listenable(tuple()) = external {}

      # Stops playback and resets the animation to the first keyframe. Also
      # resets the prop transform. Calling this method is valid while the
      # animation is in the `Playing` or `Paused` states.
      Stop<public>(): void = external {}
    }

    # `animation_controller` states.
    animation_controller_state<public><native> := enum {
      # No animation has been successfully set via
      # `animation_controller.SetAnimation`, or that animation has been cleared
      # by a failed call to `animation_controller.SetAnimation`.
      AnimationNotSet

      # The target of the animation is not an animatable prop. This could
      # be because:
      #  * It is not a `creative_prop` that can be animated.
      #  * It was disposed or otherwise destroyed.
      #  * It has the 'Register with Structural Grid' option set in UEFN.
      InvalidObject

      # Animation is paused.
      Paused

      # Animation is playing.
      Playing

      # Animation has either never started, finished, or was explicitly stopped.
      Stopped
    }

    # Animation play modes.
    animation_mode<public><native> := enum {
      # Play the animation in a loop. This requires the animation ends exactly
      # where it began.
      Loop

      # Stop after playing the animation once.
      OneShot

      # Reverse direction after reaching the final `keyframe_delta`, then play
      # the animation in reverse.
      PingPong
    }

    # Results for `animation_controller.AwaitNextKeyframe` function.
    await_next_keyframe_result<public><native> := enum {
      # The animation was canceled either due to the object being destroyed,
      # becoming invalid, or because it was moved via some other API.
      AnimationAborted

      # The next keyframe has been reached successfully.
      KeyframeReached

      # No animation is currently playing and this function call has
      # returned immediately.
      NotPlaying
    }

    using { /UnrealEngine.com/Temporary/SpatialMath }
    using { /Verse.org/SpatialMath }
    # A structure for defining Bezier interpolation parameters.
    # See https://en.wikipedia.org/wiki/B%C3%A9zier_curve for more info on
    # Bezier curves.
    cubic_bezier_parameters<public><native> := struct<computes> {
      # X value of the P1 control point. `0.0 <= X0 <= 1.0` or an error will be
      # generated when calling `animation_controller.SetAnimation`.
      X0<public><native>: float = external {}

      # X value of the P2 control point. `0.0 <= X1 <= 1.0 or an error will be
      # generated when calling `animation_controller.SetAnimation`.
      X1<public><native>: float = external {}

      # Y value of the P1 control point.
      Y0<public><native>: float = external {}

      # Y value of the P2 control point.
      Y1<public><native>: float = external {}
    }

    # Instead of specifying the actual keyframe positions, we specify the
    # keyframe *deltas*. This allows us to treat the initial position of the
    # prop as keyframe 0 and avoid the question of how to get the prop to its
    # initial location. For a `animation_mode.Loop` animation, the net rotation
    # and translation must both be zero. Each delta is interpreted as a
    # world-space transformation to be concatenated onto the
    # previous transform(s).
    keyframe_delta<public><native> := struct {
      # Target position of the `creative_prop`. This is a world-space coordinate
      # in cm, with the initial position of the `creative_prop` acting as
      # coordinate (0,0). It is added to the translation of `DeltaTransform`.
      DeltaLocation<public><native>: (/UnrealEngine.com/Temporary/SpatialMath:)vector3 = external {}

      # Target rotation for the `creative_prop`. Rotations are relative to the
      # starting rotation of the `creative_prop`. It is applied first, followed
      # by the rotation of `DeltaTransform`.
      DeltaRotation<public><native>: (/UnrealEngine.com/Temporary/SpatialMath:)rotation = external {}

      # Target scale for the `creative_prop`. Scale is multiplicative to the
      # starting Scale of the `creative_prop`. It is multiplied with the scale
      # of `DeltaTransform`.
      DeltaScale<public><native>: (/UnrealEngine.com/Temporary/SpatialMath:)vector3 = external {}

      # Target transform delta for the `creative_prop`, in world space and cm.
      # It is combined with the other deltas: the translation is added to
      # `DeltaLocation`, the rotation is applied after `DeltaRotation`, and the
      # scale is multiplied with `DeltaScale`.
      DeltaTransform<public><native>: (/Verse.org/SpatialMath:)transform = external {}

      # Interpolation mode for this `keyframe_delta`. See `InterpolationTypes`
      # for standard interpolation options. See `cubic_bezier_parameters` for
      # authoring custom interpolations.
      # Default = `InterpolationTypes.Linear`
      Interpolation<public><native>: cubic_bezier_parameters = external {}

      # Time in seconds the `creative_prop` should animate between its last
      # frame and this frame.
      Time<public><native>: float
    }
  }

  # A default asset to be used when creating an editor-specified
  # `creative_prop_asset` variable.
  DefaultCreativePropAsset<public>: creative_prop_asset = external {}

  @deprecated { Message := "Use `FindCreativeObjectsWithTag` instead." }
  # DEPRECATED - use `FindCreativeObjectsWithTag` instead.
  # Returns an array containing all creative objects which have been marked with
  # the specified `Tag`.
  GetCreativeObjectsWithTag<public><native>(Tag: tag)<transacts>: []creative_object_interface

  @deprecated { Message := "Use `FindCreativeObjectsWithTag` instead." }
  # DEPRECATED - use `FindCreativeObjectsWithTag` instead.
  # Returns an array containing creative objects which have tag(s) matching the
  # specified `SearchCriteria`.
  GetCreativeObjectsWithTags<public><native>(
    SearchCriteria: tag_search_criteria
  )<transacts>: []creative_object_interface

  Patchwork<public> := module {
    # Verse path: /Fortnite.com/Devices/Patchwork
    cable_splitter_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Apply a distortion effect to Patchwork audio inputs.
    distortion_effect_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Turn Patchwork note inputs into audio using drum samples.
    drum_player_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Create drum note patterns for Patchwork devices.
    drum_sequencer_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Apply an echo effect to Patchwork audio inputs.
    echo_effect_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Turn Patchwork note inputs into audio using instrument samples.
    instrument_player_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Modify a setting on another Patchwork device in a regularly
    # repeating pattern.
    lfo_modulator_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Provides a shared tempo, key, and timeline for Patchwork devices
    # to follow.
    music_manager_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Transpose Patchwork note inputs to follow a chord progression.
    note_progressor_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Create melodic note patterns for Patchwork devices.
    note_sequencer_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Send events to devices based on Patchwork note inputs.
    note_trigger_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Turn Patchwork note inputs into audio using customizable sound synthesis.
    omega_synthesizer_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Base class for all Patchwork devices.
    patchwork_device<public> := class<concrete>(creative_device_base) {
      # Disables this device.
      Disable<public>(): void = external {}

      # Enables this device.
      Enable<public>(): void = external {}
    }

    # Verse path: /Fortnite.com/Devices/Patchwork
    song_sync_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Output Patchwork audio for players to hear.
    speaker_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Modify a setting on another Patchwork device in steps over time.
    step_modulator_device<public> := class<final><concrete>(patchwork_device) {}

    # Verse path: /Fortnite.com/Devices/Patchwork
    # Modify a setting on another Patchwork device when triggered.
    value_setter_device<public> := class<final><concrete>(patchwork_device) {}
  }

  # Spawns a `creative_prop` at the specified `Position` and `Rotation`.
  # `Position` and `Rotation` units are in cm. The relative scale defined in the
  # `creative_prop_asset` will be applied upon spawn.
  # Returns tuple:
  #  0: Instance of a `creative_prop`. False if no `creative_prop` could be
  #     created. See `spawn_prop_result` for failure cases.
  #  1: Success or failure results.
  SpawnProp<public><native>(
    Asset: creative_prop_asset,
    Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
    Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation
  )<transacts>: tuple(?creative_prop, spawn_prop_result)

  @available { MinUploadedAtFNVersion := 4400 }
  # Spawns a `creative_prop` at the specified `Position` and `Rotation`.
  # `Position` and `Rotation` units are in cm. The relative scale defined in the
  # `creative_prop_asset` will be applied upon spawn.
  # Returns tuple:
  #  0: Instance of a `creative_prop`. False if no `creative_prop` could be
  #     created. See `spawn_prop_result` for failure cases.
  #  1: Success or failure results.
  SpawnProp<public><native>(
    Asset: creative_prop_asset,
    Position: (/Verse.org/SpatialMath:)vector3,
    Rotation: (/Verse.org/SpatialMath:)rotation
  )<transacts>: tuple(?creative_prop, spawn_prop_result)

  # Spawns a `creative_prop` at the specified `Transform`. `Units are in cm.
  # Returns tuple:
  #  0: Instance of a `creative_prop`. False if no `creative_prop` could be
  #     created. See `spawn_prop_result` for failure cases.
  #  1: Success or failure results.
  SpawnProp<public><native>(
    Asset: creative_prop_asset,
    Transform: (/UnrealEngine.com/Temporary/SpatialMath:)transform
  )<transacts>: tuple(?creative_prop, spawn_prop_result)

  @available { MinUploadedAtFNVersion := 4400 }
  # Spawns a `creative_prop` at the specified `Transform`. Units are in cm.
  # Returns tuple:
  #  0: Instance of a `creative_prop`. False if no `creative_prop` could be
  #     created. See `spawn_prop_result` for failure cases.
  #  1: Success or failure results.
  SpawnProp<public><native>(
    Asset: creative_prop_asset,
    Transform: (/Verse.org/SpatialMath:)transform
  )<transacts>: tuple(?creative_prop, spawn_prop_result)

  # Used to set up islands so players will earn Battle Pass XP when they
  # interact with your island. Accolades are achievements or accomplishments
  # that players can complete to earn XP.
  accolades_device<public> := class<final><concrete>(creative_device_base) {
    # Awards the XP to `agent`.
    Award<public>(Agent: agent): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when testing the accolade to make sure it is awarded as expected.
    # Only signals within unpublished island environments.
    # Sends the `agent` receiving the achievement.
    TestAwardEvent<public>: listenable(agent) = external {}
  }

  # Used in conjunction with `advanced_storm_controller_device` to customize
  # individual storm phases.
  advanced_storm_beacon_device<public> := class<final><concrete>(creative_device_base) {
    # Moves the `advanced_storm_beacon_device` to the specified `Position` and
    # `Rotation` over the specified time, in seconds.
    # Existing storms will not target the new location, but newly generated
    # storms will.
    MoveTo<override>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation,
      OverTime: float
    )<suspends>: move_to_result = external {}

    # Moves the `advanced_storm_beacon_device` to the specified `Transform` over
    # the specified time, in seconds.
    # Existing storms will not target the new location, but newly generated
    # storms will.
    MoveTo<override>(
      Transform: (/UnrealEngine.com/Temporary/SpatialMath:)transform,
      OverTime: float
    )<suspends>: move_to_result = external {}

    # Teleports the `advanced_storm_beacon_device` to the specified `Position`
    # and `Rotation`.
    # Existing storms will not target the new location, but newly generated
    # storms will.
    TeleportTo<override>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation
    )<transacts><decides>: void = external {}

    # Teleports the `advanced_storm_beacon_device` to the specified location
    # defined by `Transform`, also applies rotation and scale accordingly.
    # Existing storms will not target the new location, but newly generated
    # storms will.
    TeleportTo<override>(
      Transform: (/UnrealEngine.com/Temporary/SpatialMath:)transform
    )<transacts><decides>: void = external {}
  }

  # Used to control a Battle Royale-style storm with up to 50 phases.
  #
  # Like `basic_storm_controller_device`s, you can use this storm to keep
  # players inside a playable area, but unlike the
  # `basic_storm_controller_device`, this device generates multiple storm
  # phases. When used in conjunction with `advanced_storm_beacon_device`s, you
  # can customize each phase of the storm by applying one or more beacons and
  # setting customization options for the specific phase you assign to
  # that beacon.
  advanced_storm_controller_device<public> := class<final><concrete>(storm_controller_device) {}

  # Used to create patrolling behavior for guards spawned with
  # the `guard_spawner_device`.
  ai_patrol_path_device<public> := class<final><concrete>(creative_device_base) {
    # Assign an AI to this patrol path.
    Assign<public>(Patroller: agent): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Commands patroller to follow the *Next Patrol Path Group* instead of the
    # default *Patrol Path Group*.
    GoToNextPatrolGroup<public>(Patroller: agent): void = external {}

    # Signaled when a guard cannot reach the next `ai_patrol_path_device`.
    NextNodeUnreachableEvent<public>: listenable(agent) = external {}

    # Signaled when a guard reaches this device.
    NodeReachedEvent<public>: listenable(agent) = external {}

    # Signaled when a guard starts moving on the patrol path.
    PatrolPathStartedEvent<public>: listenable(agent) = external {}

    # Signaled when a guard stops moving on the patrol path.
    PatrolPathStoppedEvent<public>: listenable(agent) = external {}
  }

  # Used to boost `agent`s, vehicles, and other objects upwards into the air.
  air_vent_device<public> := class<final><concrete>(creative_device_base) {
    # Activates this device.
    Activate<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Used to track `agent` events used to generate analytics.
  analytics_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Submits an event for `Agent`.
    Submit<public>(Agent: agent): void = external {}
  }

  # Verse path: /Fortnite.com/Devices
  # Used to select, spawn, and configure a skeletal mesh to play a
  # specific animation.
  animated_mesh_device<public> := class<final><concrete>(creative_device_base) {
    # Pauses playback of the animation.
    Pause<public>(): void = external {}

    # Starts or resumes playback of the animation.
    Play<public>(): void = external {}

    # Starts or resumes reverse playback of the animation.
    PlayReverse<public>(): void = external {}
  }

  # Evaluates attributes for `agent` when signaled from other devices. Acts as
  # branching logic, checking whether the `agent` associated with the signal
  # passes all of the tests setup in this device, then sends a signal on either
  # `PassEvent` or `FailEvent`.
  attribute_evaluator_device<public> := class<final><concrete>(trigger_base_device) {
    # Tests whether the specified agent satisfies the required conditions
    # specified on the device (e.g. eliminations/score), and fires either the
    # `PassEvent` or `FailEvent` accordingly.
    EvaluateAgent<public>(Agent: agent): void = external {}

    # Signaled when the `agent` from `EvaluateAgent` fails the requirements
    # specified by this device.
    # Sends the `agent` originally passed to this device in `EvaluateAgent`.
    FailEvent<public>: listenable(agent) = external {}

    # Signaled when the `agent` from `EvaluateAgent` passes the requirements
    # specified by this device.
    # Sends the `agent` originally passed to this device in `EvaluateAgent`.
    PassEvent<public>: listenable(agent) = external {}
  }

  # Used to manage sound buses via control bus mixes set on the Audio
  # Mixer Device.
  audio_mixer_device<public> := class<final><concrete>(creative_device_base) {
    # Activates the mix set on the audio mixer.
    ActivateMix<public>(): void = external {}

    # Deactivates the mix set on the audio mixer.
    DeactivateMix<public>(): void = external {}

    # Adds `Agent` as a target when using the *CanBeHeardBy* Registered Players
    # or NonRegisteredPlayers options.
    Register<public>(Agent: agent): void = external {}

    # Removes `Agent` as a target when using the *CanBeHeardBy* Registered
    # Players or NonRegisteredPlayers options.
    Unregister<public>(Agent: agent): void = external {}

    # Removes all previously registered `agent`s when using the *CanBeHeardBy*
    # Registered Players or NonRegisteredPlayers options.
    UnregisterAll<public>(): void = external {}
  }

  # Used to configure and play audio from the device location or from
  # registered `agent`s.
  audio_player_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device. No longer allows this device to be triggered from
    # other linked devices (i.e. triggers) and will stop any currently
    # playing audio.
    Disable<public>(): void = external {}

    # Enables this device. Allows this device to be triggered from other linked
    # devices (i.e. triggers) and allow calls to `Play` to succeed.
    Enable<public>(): void = external {}

    # Hides this device from the world.
    Hide<public>()<transacts>: void = external {}

    # Starts playing audio from this device.
    Play<public>(): void = external {}

    # Starts playing audio from this device for `Agent`. This can only be used
    # when the device is set to be *Heard by Instigator*.
    Play<public>(Agent: agent): void = external {}

    # Adds `Agent` as a target to play audio from when activated.
    Register<public>(Agent: agent): void = external {}

    # Shows this device in the world.
    Show<public>()<transacts>: void = external {}

    # Stops any audio playing from this device.
    Stop<public>(): void = external {}

    # Stops any audio playing from this device for `Agent`. This can only be
    # used when the device is set to be *Heard by Instigator*.
    Stop<public>(Agent: agent): void = external {}

    # Removes `Agent` as a target to play audio from when activated.
    Unregister<public>(Agent: agent): void = external {}

    # Removes all previously registered `agent`s as valid targets to play audio
    # from when activated.
    UnregisterAll<public>(): void = external {}
  }

  using { /Fortnite.com/Game }
  # Used to create a customizable turret that can search for nearby targets.
  automated_turret_device<public> := class<final><concrete>(creative_device_base, healthful, healable) {
    # Triggers when someone enters the activation radius while nobody else
    # is there.
    # Sends the activating `agent`. If the activator is a non-agent then `false`
    # is returned.
    ActivatedEvent<public>: listenable(?agent) = external {}

    # Clears the turret's current target and returns the turret to searching
    # for targets.
    #  * If the current target is still in range, it'll likely be the best
    #    target, and will be reacquired.
    #  * Combine with disabled targeting for best results.
    ClearTarget<public>(): void = external {}

    # Triggers when the turret is damaged.
    # Sends the triggering `agent`. If the activator is a non-agent then `false`
    # is returned.
    DamagedEvent<public>: listenable(?agent) = external {}

    # Triggers when the turret is destroyed.
    # Sends the triggering `agent`. If the activator is a non-agent then `false`
    # is returned.
    DestroyedEvent<public>: listenable(?agent) = external {}

    # Disables the turret, causing it to close and ignore its activation radius.
    Disable<public>(): void = external {}

    # Enables the turret to rotate, target, and track.
    Enable<public>(): void = external {}

    GetHealth<override>()<transacts>: float = external {}

    GetMaxHealth<override>()<transacts>: float = external {}

    # Returns the `agent` currently targeted by the device.
    GetTarget<public>(): ?agent = external {}

    Heal<override>(Amount: float): void = external {}

    Heal<override>(Args: healing_args): void = external {}

    HealedEvent<override>(): listenable(healing_result) = external {}

    # Sets the range in meters at which the turret will activate to `Range`.
    # This is clamped between `2.0` and `100.0` meters.
    SetActivationRange<public>(Range: float): void = external {}

    # Sets the amount of damage the turret will do per shot to targets
    # to `Damage`.
    SetDamage<public>(Damage: float): void = external {}

    SetHealth<override>(Health: float)<transacts>: void = external {}

    SetMaxHealth<override>(MaxHealth: float)<transacts>: void = external {}

    # Set the supplied `Agent` as the turret's target.
    #  * The target will only change if `Agent` is within the activation radius,
    #    has direct line-of-sight to the turret,
    # is on a targetable team as determined by `Possible Targets`, and is not
    # Down But Not Out.
    SetTarget<public>(Agent: agent): void = external {}

    # Sets the range in meters at which the turret will target to `Range`.
    # This is clamped between `2.0` and `100.0` meters. Setting it lower than 2m
    # will disable Targeting.
    SetTargetRange<public>(Range: float): void = external {}

    # Set the turret to the same team as the supplied `Agent`.
    #  * Only usable if `Possible Targets` is not set to `Everyone`.
    (/Fortnite.com/Devices/automated_turret_device:)SetTeam<public>(Agent: agent): void = external {}

    # Triggers when the turret finds a target.
    # Sends the `agent` that was found.
    TargetFoundEvent<public>: listenable(agent) = external {}

    # Triggers when the turret loses a target.
    # Sends the `agent` that was lost.
    TargetLostEvent<public>: listenable(agent) = external {}

    # Set the turret to the Default Team.
    #  * Only usable if `Possible Targets` is not set to `Everyone`.
    UseDefaultTeam<public>(): void = external {}

    # Set the turret to the Wildlife & Creatures team.
    #  * Only usable if `Possible Targets` is not set to `Everyone`.
    UseTeamWildlifeAndCreatures<public>(): void = external {}
  }

  # Used to spawn various types of balls. Can be used to control HUD elements
  # related to the spawned balls.
  ball_spawner_device<public> := class<final><concrete>(creative_device_base) {
    # Hides the floating HUD Icons from players, if these have been configured
    # by the device.
    HideHUD<public>(): void = external {}

    # Shows the floating HUD Icons to players, if these have been configured by
    # the device.
    ShowHUD<public>(): void = external {}
  }

  # A vault door that requires a start of a sequence to damage a number of
  # weakpoints to open.
  bank_vault_device<public> := class<final><concrete>(creative_device_base, bank_vault_interface) {
    # Triggers when a weakpoint is activated. The weakpoint will begin to glow,
    # but does not become vulnerable until a
    # subsequent `WeakpointVulnerableEvent`.
    #  * Sends the `agent` that activated the vault or none if the sequence was
    #    triggered by a function, and the `int` index of the weakpoint from 0-4,
    #    in order of activation.
    ActivateWeakpointEvent<override>: listenable(tuple(?agent, int)) = external {}

    # Destroy the active weakpoint. Requires the device to be enabled. Must have
    # active weakpoint.
    DestroyActiveWeakpoint<override>(): void = external {}

    # Triggers when a weakpoint is destroyed.
    #  * Sends the last `agent` that damaged the weakpoint or the `agent` that
    #    started the sequence if no external damage was done or none if the
    #    sequence was triggered by a function, and the `int` index of the
    #    weakpoint from 0-4, in order of activation.
    DestroyWeakpointEvent<override>: listenable(tuple(?agent, int)) = external {}

    # Disable the device. Pauses vault sequence.
    Disable<override>(): void = external {}

    # Enable the device.
    Enable<override>(): void = external {}

    # Destroys the remaining weakpoints and opens the vault door. Requires the
    # device to be enabled.
    ForceOpen<override>(): void = external {}

    # Get active weakpoint's health. If there is no active weakpoint,
    # returns false.
    GetActiveWeakpointHealth<override>()<transacts><decides>: float = external {}

    # Gets the active weakpoint's index starting at `0`, regardless of device's
    # enabled state. Returns false if there is no active weakpoint, such as when
    # the sequence is not active or directly after a weakpoint is destroyed.
    GetActiveWeakpointIndex<override>()<transacts><decides>: int = external {}

    # Gets the total number of weakpoints.
    GetWeakpointCount<override>(): int = external {}

    # Succeeds if the device is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Whether the vault sequence is currently active and not paused.
    IsSequenceActive<override>()<transacts><decides>: void = external {}

    # Triggers when the vault is opened either by the destruction of its
    # weakpoints or by an event.
    #  * Sends the last `agent` that damaged a weakpoint or the `agent` that
    #    started the sequence if no external damage was done or none if the
    #    sequence was triggered by a function.
    OpenEvent<override>: listenable(?agent) = external {}

    # Disable the weakpoint vulnerability and freeze the progress of each one.
    # Weakpoints can only be damaged while the vault sequence is active.
    PauseSequence<override>(): void = external {}

    # Restores vault to default state, deactivates the device, and heals all
    # weakpoints to max health. Requires the device to be enabled.
    (/Fortnite.com/Devices/bank_vault_interface:)Reset<override>(): void = external {}

    # Restores the active weakpoint to full health. Requires the device to be
    # enabled. Must have active weakpoint.
    RestoreActiveWeakpoint<override>(): void = external {}

    # Set active weakpoint's health. Setting it to `0.0` will destroy the
    # weakpoint. Clamps to maximum of WeakpointMaxHealth.
    SetActiveWeakpointHealth<override>(NewHealth: float): void = external {}

    # Begin the sequence of events to open the vault door without thermite, or
    # unpauses the sequence if it was paused. Requires the device to be enabled.
    # Weakpoints can only be damaged while the vault sequence is active.
    StartSequence<override>(): void = external {}

    # Triggers when the vault sequence is started by a player or event.
    #  * Sends the `agent` that triggered this event, if applicable.
    StartSequenceEvent<override>: listenable(?agent) = external {}

    # Triggers when a weakpoint becomes vulnerable.
    #  * Sends the `agent` that activated the vault or none if the sequence was
    #    triggered by a function, and the `int` index of the weakpoint from 0-4,
    #    in order of activation.
    WeakpointVulnerableEvent<override>: listenable(tuple(?agent, int)) = external {}

    # The max health of this device's weakpoints.
    var MaxWeakpointHealth<override>: float = external {}

    # Whether the player needs thermite when interacting with the door to start
    # the vault opening sequence.
    var RequireThermite<override>: logic = external {}

    # Damage dealt to the active weakpoint each second. Negative numbers heal
    # the weakpoint. Weakpoints can only be damaged while the vault sequence
    # is active.
    var WeakpointDamagePerSecond<override>: float = external {}

    # Whether the weakpoint takes damage from weapons and items while vault
    # sequence is active.
    var WeakpointTakesExternalDamage<override>: logic = external {}
  }

  using { /Verse.org/Simulation }
  # Verse path: /Fortnite.com/Devices
  bank_vault_interface<public> := interface<epic_internal>(enableable) {
    # Triggers when a weakpoint is activated. The weakpoint will begin to glow,
    # but does not become vulnerable until a
    # subsequent `WeakpointVulnerableEvent`.
    #  * Sends the `agent` that activated the vault or none if the sequence was
    #    triggered by a function, and the `int` index of the weakpoint from 0-4,
    #    in order of activation.
    ActivateWeakpointEvent<public>: listenable(tuple(?agent, int))

    # Destroy the active weakpoint. Requires the device to be enabled. Must have
    # active weakpoint.
    DestroyActiveWeakpoint<public>(): void

    # Triggers when a weakpoint is destroyed.
    #  * Sends the last `agent` that damaged the weakpoint or the `agent` that
    #    started the sequence if no external damage was done or none if the
    #    sequence was triggered by a function, and the `int` index of the
    #    weakpoint from 0-4, in order of activation.
    DestroyWeakpointEvent<public>: listenable(tuple(?agent, int))

    # Destroys the remaining weakpoints and opens the vault door. Requires the
    # device to be enabled.
    ForceOpen<public>(): void

    # Get active weakpoint's health. If there is no active weakpoint,
    # returns false.
    GetActiveWeakpointHealth<public>()<transacts><decides>: float

    # Gets the active weakpoint's index starting at `0`, regardless of device's
    # enabled state. Returns false if there is no active weakpoint, such as when
    # the sequence is not active or directly after a weakpoint is destroyed.
    GetActiveWeakpointIndex<public>()<transacts><decides>: int

    # Gets the total number of weakpoints.
    GetWeakpointCount<public>(): int

    # Whether the vault sequence is currently active and not paused.
    IsSequenceActive<public>()<transacts><decides>: void

    # Triggers when the vault is opened either by the destruction of its
    # weakpoints or by an event.
    #  * Sends the last `agent` that damaged a weakpoint or the `agent` that
    #    started the sequence if no external damage was done or none if the
    #    sequence was triggered by a function.
    OpenEvent<public>: listenable(?agent)

    # Disable the weakpoint vulnerability and freeze the progress of each one.
    # Weakpoints can only be damaged while the vault sequence is active.
    PauseSequence<public>(): void

    # Restores vault to default state, deactivates the device, and heals all
    # weakpoints to max health. Requires the device to be enabled.
    (/Fortnite.com/Devices/bank_vault_interface:)Reset<public>(): void

    # Restores the active weakpoint to full health. Requires the device to be
    # enabled. Must have active weakpoint.
    RestoreActiveWeakpoint<public>(): void

    # Set active weakpoint's health. Setting it to `0.0` or false will destroy
    # the weakpoint. Clamps to maximum of WeakpointMaxHealth.
    SetActiveWeakpointHealth<public>(newHealth: float): void

    # Begin the sequence of events to open the vault door without thermite, or
    # unpauses the sequence if it was paused. Requires the device to be enabled.
    # Weakpoints can only be damaged while the vault sequence is active.
    StartSequence<public>(): void

    # Triggers when the vault sequence is started by a player or event.
    #  * Sends the `agent` that triggered this event, if applicable.
    StartSequenceEvent<public>: listenable(?agent)

    # Triggers when a weakpoint becomes vulnerable.
    #  * Sends the `agent` that activated the vault or none if the sequence was
    #    triggered by a function, and the `int` index of the weakpoint from 0-4,
    #    in order of activation.
    WeakpointVulnerableEvent<public>: listenable(tuple(?agent, int))

    # Whether the player needs thermite when interacting with the door to start
    # the vault opening sequence.
    var RequireThermite<public>: logic

    # Damage dealt to the active weakpoint each second. Negative numbers heal
    # the weakpoint. Weakpoints can only be damaged while the vault sequence
    # is active.
    var WeakpointDamagePerSecond<public>: float

    # Whether the weakpoint takes damage from weapons and items while vault
    # sequence is active.
    var WeakpointTakesExternalDamage<public>: logic

    # The max health of this device's weakpoints.
    var<internal> MaxWeakpointHealth<public>: float
  }

  # Creates an impenetrable zone that can block `agent` movement and
  # weapon fire.
  barrier_device<public> := class<final><concrete>(creative_device_base) {
    # Adds the specified `agent` to a list of additional `agent`s that the
    # Barrier should ignore. This list is in addition to the Ignore Team and
    # Ignore Class options. Note: Has no effect on bullets.
    AddToIgnoreList<public>(Agent: agent): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Removes all `agent`s from the ignore list. `Agent`s will still be ignored
    # if they are on an ignored team or of an ignored class.
    RemoveAllFromIgnoreList<public>(): void = external {}

    # Removes the specified `agent` from the ignore list. The `agent` will still
    # be ignored if they are on an ignored team or of an ignored class.
    RemoveFromIgnoreList<public>(Agent: agent): void = external {}
  }

  # Base class for devices that spawn items.
  base_item_spawner_device<public> := class<epic_internal><abstract>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when an `agent` picks up the spawned item.
    # Sends the `agent` that picked up the item.
    ItemPickedUpEvent<public>: listenable(agent) = external {}
  }

  # A simplified storm device that provides a way to create a single-phase storm
  # and control its basic behaviors.
  # To control multiple phases of the storm
  # see `advanced_storm_controller_device`.
  basic_storm_controller_device<public> := class<final><concrete>(storm_controller_device) {}

  # Used to show an in world visual effect and/or a HUD marker at the
  # desired location.
  beacon_device<public> := class<final><concrete>(creative_device_base) {
    # Adds the specified `agent` to a list of
    # `agent`s that the Beacon will be shown to. This list of `agent`s is
    # maintained separately from the Team Visibility set of `agent`s.
    AddToShowList<public>(Agent: agent): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Removes all `agent`s from the show list. `Agent`s will still see the
    # Beacon if they meet the Team Visibility check.
    RemoveAllFromShowList<public>(): void = external {}

    # Removes the specified `agent` from the show list. The `agent` will still
    # see the Beacon if they meet the Team Visibility check.
    RemoveFromShowList<public>(Agent: agent): void = external {}
  }

  # Used to display custom text messages on a billboard.
  billboard_device<public> := class<final><concrete>(creative_device_base) {
    # Returns `true` if the device border is enabled.
    GetShowBorder<public>()<transacts>: logic = external {}

    # Returns the *Text Size* of the device *Text*.
    GetTextSize<public>()<transacts>: int = external {}

    # Hides the billboard text.
    HideText<public>(): void = external {}

    # Sets the visibility of the device border mesh. This also determines
    # whether the device collision is enabled.
    SetShowBorder<public>(Show: logic): void = external {}

    # Sets the device *Text*.
    SetText<public>(Text: message): void = external {}

    # Sets the *Text Size* of the device *Text*. Clamped to range [8, 24].
    SetTextSize<public>(Size: int): void = external {}

    # Shows the billboard text.
    ShowText<public>(): void = external {}

    # Updates the device display to show the current *Text*.
    UpdateDisplay<public>(): void = external {}
  }

  # A boost pad that applies speed to Rocket Racing Vehicles driving over it.
  boost_pad_rocketracing_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Disable this device. While disabled, this will not affect Rocket Racing
    # Vehicles driving over it.
    Disable<override>(): void = external {}

    # Enable this device. While enabled, this applies speed to Rocket Racing
    # Vehicles driving over it.
    Enable<override>(): void = external {}

    # Succeeds if the device is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Signals when a Rocket Racing Vehicle triggers this device, returning the
    # `agent` driving the instigating vehicle, if applicable.
    TriggerEvent<public>: listenable(?agent) = external {}
  }

  # Used to create a bouncer that can launch players, vehicles, and more into
  # the air with optional effects.
  bouncer_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when the condition in the *On Bounced Trigger* option is met and
    # someone or something is launched.
    #  * Sends the `agent` that bounced. If a vehicle bounced, sends the driver.
    #    If a projectile bounced, sends its instigator.
    #  * Sends `false` if something else bounced, including a vehicle with
    #    no driver
    BouncedEvent<public>: listenable(?agent) = external {}

    # Disables bouncing on this device, as well as any visual and audio effects.
    Disable<public>(): void = external {}

    # Enables bouncing on this device, as well as any visual and audio effects.
    Enable<public>(): void = external {}

    # Signaled when the heal effect starts for an `agent`.
    HealStartEvent<public>: listenable(agent) = external {}

    # Signaled when the heal effect stops for an `agent`.
    HealStopEvent<public>: listenable(agent) = external {}
  }

  # Used to create a button which can trigger other devices when an agent
  # interacts with it.
  button_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Returns the duration of the interaction required to activate this device
    # (in seconds).
    GetInteractionTime<public>()<transacts>: float = external {}

    # Returns the maximum amount of times this button can be interacted with
    # before it will be disabled.
    #  * `GetTriggerMaxCount` will be between `0` and `10000`.
    #  * `0` indicates no limit on trigger count.
    GetMaxTriggerCount<public>()<transacts>: int = external {}

    # Returns the number of times that this button can still be interacted with
    # before it will be disabled. Will return `0` if `GetMaxTriggerCount`
    # is unlimited.
    GetTriggerCountRemaining<public>()<transacts>: int = external {}

    # Signaled when an `agent` successfully interacts with the button for
    # `GetInteractionTime` seconds.
    # Sends the `agent` that interacted with the button.
    InteractedWithEvent<public>: listenable(agent) = external {}

    # Sets the text that displays when an `agent` is close to this button and
    # looks at it. `Text` is limited to `64` characters.
    SetInteractionText<public>(Text: message): void = external {}

    # Sets the duration of the interaction required to activate this device
    # (in seconds).
    SetInteractionTime<public>(Time: float): void = external {}

    # Sets the maximum amount of times this button can be interacted with before
    # it will be disabled.
    #  * `MaxCount` must be between `0` and `10000`.
    #  * `0` indicates no limit on trigger count.
    SetMaxTriggerCount<public>(MaxCount: int): void = external {}
  }

  # Used to place a campfire in the world that an `agent` can use to
  # heal themselves.
  campfire_device<public> := class<final><concrete>(creative_device_base) {
    # Adds wood to this device.
    AddWood<public>(): void = external {}

    # Signaled when an `agent` enters the area of effect for this device.
    # Sends the entering `agent`.
    AgentEntersEffectAreaEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` exits the area of effect for this device.
    # Sends the exiting `agent`.
    AgentExitsEffectAreaEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` is affected by a pulse generated by this device.
    # Sends the affected `agent`.
    AgentPulsedEvent<public>: listenable(agent) = external {}

    # Signaled when this device generates a pulse.
    CampfirePulseEvent<public>: listenable(tuple()) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Signaled when this device is disabled.
    DisabledEvent<public>: listenable(tuple()) = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when this device is enabled.
    EnabledEvent<public>: listenable(tuple()) = external {}

    # Extinguishes this device.
    Extinguish<public>(Agent: agent): void = external {}

    # Signaled when this device is extinguished by an `agent`.
    # Sends the extinguishing `agent`.
    ExtinguishedEvent<public>: listenable(agent) = external {}

    # Lights this device.
    Light<public>(Agent: agent): void = external {}

    # Signaled when this device is lit by an `agent`.
    # Sends the lighting `agent`.
    LitEvent<public>: listenable(agent) = external {}
  }

  # Used to create a zone that can trigger effects once players enter it. Can be
  # set up to be capturable by a team, to provide a score while held, or to
  # require a specific item as a drop-off.
  capture_area_device<public> := class<final><concrete>(creative_device_base) {
    # Activates the objective pulse for this device.
    ActivateObjectivePulse<public>(): void = external {}

    # Signaled when an `agent` enters this device area.
    # Sends the `agent` that entered this device area.
    AgentEntersEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` exits this device area.
    # Sends the `agent` that exited this device area.
    AgentExitsEvent<public>: listenable(agent) = external {}

    # Allows this device to be captured.
    AllowCapture<public>(): void = external {}

    # Signaled when this device is contested.
    # Sends the `agent` that is contesting this device.
    AreaIsContestedEvent<public>: listenable(agent) = external {}

    # Signaled when this device is scored.
    # Sends the `agent` that scored this device.
    AreaIsScoredEvent<public>: listenable(agent) = external {}

    # Signaled when this device control changes.
    # Sends the `agent` that triggered this device control change.
    ControlChangeEvent<public>: listenable(agent) = external {}

    # Signaled when this device control change starts.
    # Sends the `agent` that is triggering this device control change.
    ControlChangeStartsEvent<public>: listenable(agent) = external {}

    # Deactivates the objective pulse for this device.
    DeactivateObjectivePulse<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Disallows this device from being captured.
    DisallowCapture<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when the first `agent` enters this device area.
    # Sends the `agent` that entered this device area.
    FirstAgentEntersEvent<public>: listenable(agent) = external {}

    # Returns an array of agents that are currently occupying the Capture Area.
    GetAgentsInVolume<public>()<reads>: []agent = external {}

    # Returns the *Capture Height* (in meters) of the capture area.
    GetHeight<public>()<reads>: float = external {}

    # Returns the *Capture Radius* (in meters) of the capture area.
    GetRadius<public>()<reads>: float = external {}

    # Gives control of this device to the capturing `agent`'s team.
    GiveControl<public>(Agent: agent): void = external {}

    # Is true when `Agent` is in the Capture Area.
    IsInArea<public>(Agent: agent)<transacts><decides>: void = external {}

    # Signaled when an item is consumed by this device.
    # Sends the `agent` that provided the item to this device.
    ItemIsConsumedEvent<public>: listenable(agent) = external {}

    # Signaled when an item is delivered to this device.
    # Sends the `agent` that delivered the item to this device.
    ItemIsDeliveredEvent<public>: listenable(agent) = external {}

    # Signaled when the last `agent` exits this device area.
    # Sends the `agent` that exited this device area.
    LastAgentExitsEvent<public>: listenable(agent) = external {}

    # Clears control of this device for all teams.
    Neutralize<public>(): void = external {}

    # Signaled when this device enters the neutralized state.
    # Sends the `agent` that was responsible for neutralizing the area (the
    # player in the area at the time of neutralization, prioritized by the one
    # who has been in the area the longest), if one exists.
    NeutralizeEvent<public>: listenable(?agent) = external {}

    # Resets control of this device for all teams.
    (/Fortnite.com/Devices/capture_area_device:)Reset<public>(): void = external {}

    # Sets the *Capture Height* (in meters) of the capture area.
    SetHeight<public>(Height: float): void = external {}

    # Sets the *Capture Radius* (in meters) of the capture area.
    SetRadius<public>(Radius: float): void = external {}

    # Toggles between `AllowCapture` and `DisallowCapture`.
    ToggleCaptureAllowed<public>(): void = external {}

    # Toggles between `Enable` and `Disable`.
    ToggleEnabled<public>(): void = external {}

    # The current capture progress of the capture area.
    # As a team captures the area, the value will increase from 0.0 to 1.0, with
    # 1.0 representing a fully captured area.
    # If the device supports neutralization or decay, the value will drop back
    # towards 0.0 as it returns to neutral.
    # If the device is disabled, the capture progress is set to 0.0.
    var<private> CaptureProgress<public>: float = external {}
  }

  # Spawns and tracks a single item as a game objective (e.g. flag).
  capture_item_spawner_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when spawned item is captured.
    # Sends the `agent` that captured the item.
    ItemCapturedEvent<public>: listenable(agent) = external {}

    # Signaled when spawned item is dropped.
    # Sends the `agent` that dropped the item.
    ItemDroppedEvent<public>: listenable(agent) = external {}

    # Signaled when spawned item is picked up.
    # Sends the `agent` that picked up the item.
    ItemPickedUpEvent<public>: listenable(agent) = external {}

    # Signaled when spawned item is returned.
    # Sends the `agent` that returned the item.
    ItemReturnedEvent<public>: listenable(agent) = external {}
  }

  # Payload of `device_event_carryable_spawner_agent_impact`.
  carryable_spawner_agent_impact_result<public><native> := struct<epic_internal> {
    # Damage applied by the impact.
    Damage<public><native>: float

    # Whether the impact was a direct result of being thrown (as opposed to an
    # indirect hit from bouncing or rolling).
    ImpactedFromThrow<public><native>: logic

    # The agent responsible for the impact. Either the thrower, or if none
    # exists, the agent who instigated the carryable to spawn.
    Source<public><native>: ?agent

    # Agent impacted by the carryable.
    Target<public><native>: ?agent
  }

  using { /UnrealEngine.com/Temporary/SpatialMath }
  using { /Verse.org/Assets }
  # Verse path: /Fortnite.com/Devices
  # Used to spawn a carryable object into the experience.
  carryable_spawner_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Signaled when the carryable collides with an agent.
    # Damage applied is based off the collision velocity, as well as the
    # device's *Impact Damage* settings.
    # This event will fire even if the damage applied is 0.
    AgentCollideEvent<public>: listenable(carryable_spawner_agent_impact_result) = external {}

    # Despawn the carryable, if it exists.
    Despawn<public>(): void = external {}

    # Disables this device, preventing it from listening for inputs and
    # sending events.
    # When disabled, the carryable is unspawned, if it exists.
    Disable<override>(): void = external {}

    # Signaled when `agent` drops the carryable.
    # Includes manual drop as well as force drop, which can occur on entering a
    # state that doesn't support carrying, such as elimination.
    DropEvent<public>: listenable(agent) = external {}

    # Enables this device, allowing it to listen for inputs and send events.
    Enable<override>(): void = external {}

    # Explode the carryable, if it exists.
    Explode<public>(): void = external {}

    # Explode the carryable, if it exists.
    # Assigns the provided `agent` as the explosion instigator.
    Explode<public>(Agent: agent): void = external {}

    # Signaled when the carryable explodes.
    # Returns the instigating `agent`, if one exists.
    #  * The `agent` provided to the *Explode* function, or the agent who dealt
    #    lethal damage to the carryable.
    #  * Otherwise, the `agent` who most recently carried the item.
    # Returns an array of `agent`s affected by the explosion.
    ExplodeEvent<public>: listenable(tuple(?agent, []agent)) = external {}

    # Forces the carryable to be carried by the provided `player`, teleporting
    # it into their hands.
    # If not in a viable state to carry the item (such as in a vehicle), or if
    # the `player` fails the device's filters, it is ignored.
    ForcePlayerToCarry<public>(Player: player): void = external {}

    # Succeeds if the object is enabled, fails if it is disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Fails if the carryable does not exist in-world.
    IsSpawned<public>()<decides><reads>: void = external {}

    # Signaled when `agent` picks up the carryable.
    PickUpEvent<public>: listenable(agent) = external {}

    # Signaled when `agent` stops carrying the carryable.
    # This includes dropping, throwing, despawning, or force pickup by
    # another player.
    ReleaseEvent<public>: listenable(agent) = external {}

    # Set the material of the carryable.
    # Index describes which material index on the mesh the material will
    # apply to.
    # This will update immediately if already spawned, and also apply to any
    # carryable spawned from this device in the future.
    SetCarryableMaterial<public>(Material: material, ?Index: int = external {}): void = external {}

    # Set the mesh of the carryable.
    # This will update immediately if already spawned, and also apply to any
    # carryable spawned from this device in the future.
    SetCarryableMesh<public>(Mesh: mesh): void = external {}

    # Spawn the carryable from the device if it doesn't currently exist.
    Spawn<public>(): void = external {}

    # Signaled when the carryable spawns, either by the `Spawn` function, or
    # by timer.
    SpawnEvent<public>: listenable(tuple()) = external {}

    # Signaled when `agent` throws the carryable.
    ThrowEvent<public>: listenable(agent) = external {}

    # Maps to the device option for *Takes Damage*.
    # Whether or not the carryable takes damage / can be destroyed.
    var CanTakeDamage<public>: logic = external {}

    # Maps to the device option for *Explosion Character Damage*.
    # Describes how much damage is done to characters caught in the
    # carryable explosion.
    var ExplosionDamage<public>: float = external {}

    # Maps to the device option for *Explosion Environmental Damage*.
    # Describes how much damage is done to world objects caught in the
    # carryable explosion.
    var ExplosionEnvironmentalDamage<public>: float = external {}

    # Maps to the device option for *Explosion Impulse*.
    # Describes the strength of the knockback impulse applied by the
    # carryable explosion.
    var ExplosionImpulse<public>: float = external {}

    # Maps to the device option for *Explosion Radius*.
    # Describes the radius (in meters) of the carryable explosion.
    var ExplosionRadius<public>: float = external {}

    # Maps to the device option for *Impact Character Damage*.
    # Describes how much damage is done to characters hit by the carryable.
    # This value is scaled by the impact magnitude to calculate the
    # applied damage.
    var ImpactDamage<public>: float = external {}

    # Maps to the device option for *Impact Environmental Damage*.
    # Describes how much damage is done to world objects hit by the carryable.
    # This value is scaled by the impact magnitude to calculate the
    # applied damage.
    var ImpactEnvironmentalDamage<public>: float = external {}

    # Maps to the device option for *Initial Spawn Angle*.
    # The angle (in degrees) of the cone from which the carryable will be
    # randomly tossed when it first spawns.
    var InitialSpawnAngle<public>: float = external {}

    # Maps to the device option for *Initial Spawn Velocity*.
    # The velocity (in meters per second) applied to the carryable when it
    # first spawns.
    var InitialSpawnVelocity<public>: float = external {}

    # Maps to the device option for *Starting Health*.
    # Describes how much health the carryable spawns with.
    var StartingHealth<public>: float = external {}

    # The carryable transform, if the carryable exists in-world.
    var<private> CarryableObjectTransform<public>: ?(/UnrealEngine.com/Temporary/SpatialMath:)transform = external {}

    # The `agent` carrying the carryable, if one exists.
    var<private> CarryingAgent<public>: ?agent = external {}
  }

  # Creates a chair where `Agent`s can sit.
  chair_device<public> := class<final><concrete>(creative_device_base) {
    # Disables the Chair.
    # A disabled Chair cannot be interacted with
    # and any `agent` currently occupying the Chair will be ejected.
    Disable<public>(): void = external {}

    # Prevents any seated `agent` from leaving the Chair manually.
    # While Exit is disabled, call Eject to force them out.
    DisableExit<public>(): void = external {}

    # Ejects any `agent` currently in the chair.
    Eject<public>(): void = external {}

    # Makes `Agent` exit this chair if they are currently in the chair.
    Eject<public>(Agent: agent): void = external {}

    # Enables the Chair.
    # An enabled Chair can be interacted with and occupied
    # by any `agent` that meets the requirements.
    Enable<public>(): void = external {}

    # Allows any seated `agent` to leave the chair manually.
    EnableExit<public>(): void = external {}

    # Signaled when an `agent` stops sitting on the Chair.
    # Sends the standing `Agent`.
    ExitedEvent<public>: listenable(agent) = external {}

    # Returns the `agent` currently occupying the chair.
    GetSeatedAgent<public>(): ?agent = external {}

    # Succeeds if the chair is currently occupied.
    IsOccupied<public>()<transacts><decides>: void = external {}

    # Succeeds if `Agent` is currently in the chair .
    IsSeated<public>(Agent: agent)<transacts><decides>: void = external {}

    # Makes `Agent` sit on this chair if they meet the requirements.
    Seat<public>(Agent: agent): void = external {}

    # Signaled when an `agent` sits on the Chair.
    # Sends the sitting `agent`.
    SeatedEvent<public>: listenable(agent) = external {}
  }

  # Allows players to change their outfit in game!
  changing_booth_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when a `player` enters the changing booth device.
    PlayerEnterEvent<public>: listenable(player) = external {}

    # Signaled when a `player` exits the changing booth device.
    PlayerExitEvent<public>: listenable(player) = external {}
  }

  # Sends an Event for every signal it receives. A simple relay to connect
  # multiple devices together.
  # It can also broadcast an event to the playspace and listen for any other
  # channel devices broadcasting to the playspace.
  channel_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when either `Transmit` is called.
    ReceivedTransmitEvent<public>: listenable(?agent) = external {}

    # Calls `ReceivedTransmitEvent`, optionally with `Agent` as the instigator.
    Transmit<public>(Agent: ?agent): void = external {}
  }

  # Used to configure a single interactive mannequin, that can visualize
  # characters, clothing, and perform emotes.
  character_device<public> := class<concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Hides this device.
    Hide<public>(): void = external {}

    # Signaled when an `agent` interacts with this device.
    # Sends the `agent` that interacted with this device.
    InteractedWithEvent<public>: listenable(agent) = external {}

    # Plays an emote on the character created by this device.
    PlayEmote<public>(): void = external {}

    # Shows this device.
    Show<public>(): void = external {}
  }

  # Used to trigger level sequences that allow coordination of cinematic
  # animation, transformation, and audio tracks.
  cinematic_sequence_device<public> := class<final><concrete>(creative_device_base) {
    # Returns the playback rate of the sequence.
    GetPlayRate<public>()<transacts>: float = external {}

    # Returns the playback position (in frames) of the sequence.
    GetPlaybackFrame<public>()<transacts>: int = external {}

    # Returns the playback position (in time/seconds) of the sequence.
    GetPlaybackTime<public>()<transacts>: float = external {}

    # Returns the total length (in seconds) of the sequence.
    GetSequenceLength<public>()<transacts>: float = external {}

    # Go to the end and stop the sequence.
    GoToEndAndStop<public>(): void = external {}

    # Go to the end and stop the sequence. An instigating 'Agent' is required
    # when the device is set to anything except *Everyone*.
    GoToEndAndStop<public>(Agent: agent): void = external {}

    # Pauses the sequence.
    Pause<public>(): void = external {}

    # Pauses the sequence. An instigating 'Agent' is required when the device is
    # set to anything except *Everyone*.
    Pause<public>(Agent: agent): void = external {}

    # Plays the sequence. This will only work when the device is set
    # to *Everyone*
    Play<public>(): void = external {}

    # Plays the sequence. An instigating 'Agent' is required when the device is
    # set to anything except *Everyone*.
    Play<public>(Agent: agent): void = external {}

    # Plays the sequence in reverse. This will only work when the device is set
    # to *Everyone*
    PlayReverse<public>(): void = external {}

    # Plays the sequence in reverse. An instigating 'Agent' is required when the
    # device is set to anything except *Everyone*.
    PlayReverse<public>(Agent: agent): void = external {}

    # Set the playback rate of the sequence.
    SetPlayRate<public>(PlayRate: float): void = external {}

    # Set the playback position (in frames) of the sequence.
    SetPlaybackFrame<public>(PlaybackFrame: int): void = external {}

    # Set the playback position (in time/seconds) of the sequence.
    SetPlaybackTime<public>(PlaybackTime: float): void = external {}

    # Stops the sequence.
    Stop<public>(): void = external {}

    # Stops the sequence. An instigating 'Agent' is required when the device is
    # set to anything except *Everyone*.
    Stop<public>(Agent: agent): void = external {}

    # Signaled when the sequence is stopped.
    StoppedEvent<public>: listenable(tuple()) = external {}

    # Toggles between `Play` and `Stop`.
    TogglePause<public>(): void = external {}

    # Toggles between `Play` and `Stop`. An instigating 'Agent' is required when
    # the device is set to anything except *Everyone*.
    TogglePause<public>(Agent: agent): void = external {}
  }

  # Used together with `class_designer_device` to control how/when created
  # classes can be accessed by `agent`s.
  class_and_team_selector_device<public> := class<final><concrete>(creative_device_base) {
    # Changes the `Agent`'s class.
    ChangeClass<public>(Agent: agent): void = external {}

    # Changes the selecting team.
    ChangeSelectorTeam<public>(Agent: agent): void = external {}

    # Changes the `Agent`'s team.
    ChangeTeam<public>(Agent: agent): void = external {}

    # Changes the `Agent`'s team and class.
    ChangeTeamAndClass<public>(Agent: agent): void = external {}

    # Signaled when an `agent` changes class.
    # Sends the `agent` whose class changed.
    ClassSwitchedEvent<public>: listenable(agent) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when an `agent` changes teams.
    # Sends the `agent` whose team changed.
    TeamSwitchedEvent<public>: listenable(agent) = external {}
  }

  # Used together with `class_and_team_selector_device` to create class based
  # gameplay. Defines custom class attributes and inventory loadouts.
  class_designer_device<public> := class<final><concrete>(creative_device_base) {
    # Returns an array of agents that are currently of *Class* defined by
    # this device.
    GetClassMembers<public>()<reads>: []agent = external {}

    # Is true if `Agent` is on *Class* defined by this device.
    IsOfClass<public>(Agent: agent)<transacts><decides>: void = external {}
  }

  # Used to allow players to select their *Class* from a *Class Selector UI*.
  class_selector_ui_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when an `agent` changes a class.
    # Sends the `agent` that selected a class and the `int` class that the
    # player has changed to.
    ClassChangedEvent<public>: listenable(tuple(agent, int)) = external {}

    # Signaled when an `agent` selects a class.
    # Sends the `agent` that selected a class.
    ClassSelectedEvent<public>: listenable(agent) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Show the *Class Selector UI* to `Agent`.
    Show<public>(Agent: agent): void = external {}

    # Signaled when an `agent` closes the UI.
    # Sends the `agent` that closed the UI.
    UIClosedEvent<public>: listenable(agent) = external {}

    # Signaled when the UI is opened.
    # Sends the `agent` that is responsible for opening the UI.
    UIOpenedEvent<public>: listenable(agent) = external {}
  }

  # Used to place a collectible item into the world.
  collectible_object_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when the collectible item is collected.
    # Sends the `agent` that collected the item.
    CollectedEvent<public>: listenable(agent) = external {}

    # Makes the collectible invisible.
    Hide<public>(): void = external {}

    # Immediately respawns the object for the instigating agent.
    # This will be affected by the option *Consume If Collected By*.
    (/Fortnite.com/Devices/collectible_object_device:)Respawn<public>(Agent: agent): void = external {}

    # Immediately respawns the object for all agents.
    RespawnForAll<public>(): void = external {}

    # Makes the collectible visible.
    Show<public>(): void = external {}
  }

  # Used to create a tile that changes colors when `agent`s interact with it.
  color_changing_tiles_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when this device changes color.
    # Sends the `agent` that interacted with this device.
    ActivatedEvent<public>: listenable(agent) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Hides this device from the world.
    Hide<public>(): void = external {}

    # Resets this device to its initial settings.
    (/Fortnite.com/Devices/color_changing_tiles_device:)Reset<public>(): void = external {}

    # Sets the color of the tile to `Agent`'s team color.
    (/Fortnite.com/Devices/color_changing_tiles_device:)SetTeam<public>(Agent: agent): void = external {}

    # Shows this device in the world.
    Show<public>(): void = external {}
  }

  # Used to create a specialized button which can only be activated when
  # `agent`s are carrying specific items.
  conditional_button_device<public> := class<final><concrete>(creative_device_base) {
    # Activates this device. `Agent` is used as the instigator of the action.
    Activate<public>(Agent: agent): void = external {}

    # Signaled when this device is activated.
    # Sends the `agent` that activated this device.
    ActivatedEvent<public>: listenable(agent) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Returns the time (in seconds) that an interaction with this device will
    # take to complete.
    GetInteractionTime<public>()<transacts>: float = external {}

    # Returns how many items an `Agent` has of the item stored
    # at `KeyItemIndex`.
    GetItemCount<public>(Agent: agent, KeyItemIndex: int): int = external {}

    # Returns the total quantity of a specific key item type that needs to be
    # collected in order to activate the switch.
    GetItemCountRequired<public>(KeyItemIndex: int)<transacts>: int = external {}

    # Returns the score to be awarded for a key item.
    GetItemScore<public>(KeyItemIndex: int)<transacts>: int = external {}

    # Returns the remaining quantity of a specific key item type that needs to
    # be collected in order to activate the switch.
    GetRemainingItemCountRequired<public>(KeyItemIndex: int)<transacts>: int = external {}

    # Returns if the `Agent` has all of the items required to interact with
    # this Device.
    HasAllItems<public>(Agent: agent)<transacts><decides>: void = external {}

    # Returns if the `Agent` is currently holding any of the items stored in
    # the Device.
    IsHoldingItem<public>(Agent: agent)<transacts><decides>: void = external {}

    # Returns if the `Agent` is currently holding the item stored
    # at `KeyItemIndex`.
    IsHoldingItem<public>(Agent: agent, KeyItemIndex: int)<transacts><decides>: void = external {}

    # Signaled when this device fails to activate because `agent` didn't have
    # the required items.
    # Sends the `agent` that attempted to activate the device.
    NotEnoughItemsEvent<public>: listenable(agent) = external {}

    # Resets this device to its original settings.
    (/Fortnite.com/Devices/conditional_button_device:)Reset<public>(): void = external {}

    # Sets the text that appears when
    # `agent`s approach the device. `Text` is limited to `150` characters and
    # will revert back to default if empty.
    SetInteractionText<public>(Text: message): void = external {}

    # Sets the time (in seconds) that an interaction with this device should
    # take to complete.
    SetInteractionTime<public>(Time: float): void = external {}

    # Sets the quantity of a specific key item type that needs to be collected
    # in order to activate the switch.
    # `KeyItemIndex` ranges from `0` to number of key item types - 1.
    SetItemCountRequired<public>(KeyItemIndex: int, Count: int): void = external {}

    # Sets the score to be awarded for a key item. `KeyItemIndex` ranges from
    # `0` to number of key item types - 1.
    SetItemScore<public>(KeyItemIndex: int, Score: int): void = external {}

    # Toggles the conditional button state. `Agent` is used as the instigator of
    # the action.
    Toggle<public>(Agent: agent): void = external {}
  }

  # Used to set and trigger conversations made via the Conversation Graph. The
  # conversation triggered is assigned to the device.
  conversation_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Check if an `agent` can initiate a conversation.
    CanInitiateConversation<public>(Agent: agent)<transacts><decides>: void = external {}

    # Signalled when a conversation has ended early by EndConversation
    # or EndConversationForAll.
    CancelEvent<public>: listenable(agent) = external {}

    # Disables this device.
    # A disabled conversation device will not listen for inputs and
    # trigger conversations.
    Disable<override>(): void = external {}

    # Enables this device.
    # An enabled conversation device will listen for inputs and
    # trigger conversations.
    Enable<override>(): void = external {}

    # Ends the assigned conversation with the `agent`.
    EndConversation<public>(Agent: agent): void = external {}

    # Ends all active conversations with this device.
    EndConversationForAll<public>(): void = external {}

    # Signalled when a conversation has ended.
    EndEvent<public>: listenable(agent) = external {}

    # Returns the count of currently-active conversations with this device.
    GetActiveConversationsCount<public>()<transacts>: int = external {}

    # Hide the conversation UI for an 'agent'. Responses cannot be selected
    # while the UI is hidden. This will work with Box and Custom UI.
    HideConversation<public>(Agent: agent): void = external {}

    # Begins the assigned conversation with the `agent`.
    # The conversation will not start if the device or the `agent` are otherwise
    # incapable of having a conversation.
    InitiateConversation<public>(Agent: agent): void = external {}

    # Check if an `agent` is in an active conversation.
    IsAgentInConversation<public>(Agent: agent)<transacts><decides>: void = external {}

    # Check if the device is enabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Signaled when a choice node tied to this event is selected by an `agent`.
    # Sends the `agent` that triggered the event, and `EventNumber` is the
    # number specified in the Conversation Event node.
    OnConversationEvent<public>: listenable(tuple(agent, int)) = external {}

    # Show the conversation UI for an 'agent'. This will work with Box and
    # Custom UI.
    ShowConversation<public>(Agent: agent): void = external {}

    # Sets the number of conversations allowed at once with the device.
    # This will not make any conversations exit if there are more current
    # conversations than allowed after this call.
    var AllowedConversationCount<public>: int = external {}

    # The constant rate that characters are revealed over the course of a second
    # when a Speech node activates.
    # The exact characters in the respective speech node are revealed and do not
    # combine into glyphs.
    # When the value is changed, active conversations are not updated. Works
    # with the Box and Custom UI.
    # The value of CharactersPerSecond is the default value used when initiating
    # a conversation.
    # CharactersPerSecond will be clamped between 0.25 and 100.0. If set to
    # false all the characters will reveal instantly.
    var CharactersPerSecond<public>: ?float = external {}

    # The range that the Indicator Bubble will be seen at. Clamps to
    # range[0, 25].
    var IndicatorBubbleRange<public>: float = external {}

    # Whether the device will show conversation text in worldspace when using
    # the Radial UI type.
    var ShowConversationTextInWorldSpace<public>: logic = external {}

    # whether the device will show the Indicator Bubble when nearby.
    var ShowIndicatorBubble<public>: logic = external {}

    # Whether the device will show the Speaker when nearby.
    var ShowNameWhenNearby<public>: logic = external {}

    # The Speaker Name of the device. When the value is changed, active
    # conversations are not updated.
    # The value of SpeakerName is the default value used when initiating
    # a conversation.
    var SpeakerName<public>: message = external {}
  }

  # Used to place a crash pad that can bounce players and protect them from
  # fall damage.
  crash_pad_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when an `agent` is launched by this device.
    # Sends the launched `agent`.
    LaunchedEvent<public>: listenable(agent) = external {}
  }

  @predicts_compatible
  # Inherit from this to create a custom creative device. Inherited classes will
  # appear in the UEFN content browser the next time Verse compiles. Instances
  # of your derived `creative_device` can then be placed in the island by
  # dragging them from the content browser into the scene.
  creative_device<public><native> := class<concrete>(creative_object_interface) {
    @available { MinUploadedAtFNVersion := 4300 }
    # Adds a `tag` instance to this device. Returns a `tag_key` that is uniquely
    # associated with the added instance.
    AddTag<final><override><native>(Tag: tag)<transacts>: tag_key

    @available { MinUploadedAtFNVersion := 4300 }
    # Fails if at least one type in `tag_types` cannot be found on this device,
    # succeeds otherwise. Note that this means that if `tag_types` is empty this
    # call succeeds.
    ContainsAllTags<final><override><native>(tag_types: []castable_subtype(tag))<decides><reads>: void

    @available { MinUploadedAtFNVersion := 4300 }
    # Succeeds if at least one of the types in `tag_types` is found on this
    # device, fails otherwise. Note that this means that if `tag_types` is empty
    # this call fails.
    ContainsAnyTag<final><override><native>(tag_types: []castable_subtype(tag))<decides><reads>: void

    @available { MinUploadedAtFNVersion := 4300 }
    # Succeeds if at least one tag of type `tag_type` is found on this device,
    # fails otherwise.
    ContainsTag<final><override><native>(tag_type: castable_subtype(tag))<decides><reads>: void

    # Gets the global transform of this device.
    GetGlobalTransform<override>()<transacts>: (/Verse.org/SpatialMath:)transform = external {}

    # Returns the transform of the `creative_device` with units in cm.
    GetTransform<override>()<transacts>: (/UnrealEngine.com/Temporary/SpatialMath:)transform = external {}

    # Hides this device in the world.
    Hide<public><native>()<transacts>: void

    # Moves the `creative_device` to the specified `Position` and `Rotation`
    # over the specified time, in seconds. If an animation is currently playing
    # on the `creative_device` it will be stopped and put into the
    # `AnimationNotSet` state.
    MoveTo<public>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation,
      OverTime: float
    )<suspends>: move_to_result = external {}

    # Moves the `creative_device` to the specified `Transform` over the
    # specified time, in seconds. If an animation is currently playing on the
    # `creative_device` it will be stopped and put into the
    # `AnimationNotSet` state.
    MoveTo<public>(
      Transform: (/UnrealEngine.com/Temporary/SpatialMath:)transform,
      OverTime: float
    )<suspends>: move_to_result = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    # Moves the `creative_device` to the specified `Transform` over the
    # specified time, in seconds. If an animation is currently playing on the
    # `creative_device` it will be stopped and put into the
    # `AnimationNotSet` state.
    MoveTo<public>(
      Transform: (/Verse.org/SpatialMath:)transform,
      OverTime: float
    )<suspends>: move_to_result = external {}

    # Override to add custom logic when the game experience begins.
    OnBegin<public><native_callable>()<suspends>: void = external {}

    # Override to add custom logic when the game experience ends. Any coroutines
    # spawned inside `OnEnd` may never execute.
    OnEnd<public><native_callable>(): void = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    # Removes all tag instances of type `tag_type`, succeeds if at least one
    # instance was removed, fails otherwise.
    RemoveAllTags<final><override><native>(tag_type: castable_subtype(tag))<transacts><decides>: void

    @available { MinUploadedAtFNVersion := 4300 }
    # Removes all tag instances that are not of type `tag_type`, succeeds if at
    # least one instance was removed, fails otherwise.
    RemoveAllTagsExcept<final><override><native>(tag_type: castable_subtype(tag))<transacts><decides>: void

    @available { MinUploadedAtFNVersion := 4300 }
    # Removes all tag instances that are not of any of the types in `tag_types`,
    # succeeds if at least one instance was removed, fails otherwise.
    RemoveAllTagsExcept<final><override><native>(tag_types: []castable_subtype(tag))<transacts><decides>: void

    @available { MinUploadedAtFNVersion := 4300 }
    # Removes the tag instance associated with the `tag_key`, succeeds if an
    # instance was removed, fails otherwise.
    RemoveTag<final><override><native>(Key: tag_key)<transacts><decides>: void

    # Sets the global transform of this device.
    SetGlobalTransform<public>(NewGlobalTransform: (/Verse.org/SpatialMath:)transform)<transacts>: void = external {}

    # Shows this device in the world.
    Show<public><native>()<transacts>: void

    # Teleports the `creative_device` to the specified `Position`
    # and `Rotation`.
    TeleportTo<public>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation
    )<transacts><decides>: void = external {}

    # Teleports the `creative_device` to the specified location defined by
    # `Transform`, also applies rotation and scale accordingly.
    TeleportTo<public>(
      Transform: (/UnrealEngine.com/Temporary/SpatialMath:)transform
    )<transacts><decides>: void = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    # Teleports the `creative_device` to the specified location defined by
    # `Transform`, also applies rotation and scale accordingly.
    TeleportTo<public>(Transform: (/Verse.org/SpatialMath:)transform)<transacts><decides>: void = external {}
  }

  @predicts_compatible
  # Internal asset for representing creative devices.
  creative_device_asset<public><native> := class<epic_internal><final><computes> {}

  # Base class for creative_device.
  creative_device_base<public><native> := class<epic_internal><abstract>(creative_object) {}

  # Base class for creative devices and props.
  creative_object<public><native> := class<epic_internal>(creative_object_interface) {
    @available { MinUploadedAtFNVersion := 4300 }
    # Adds a `tag` instance to this object. Returns a `tag_key` that is uniquely
    # associated with the added instance.
    AddTag<final><override><native>(Tag: tag)<transacts>: tag_key

    @available { MinUploadedAtFNVersion := 4300 }
    # Fails if at least one type in `tag_types` cannot be found on this object,
    # succeeds otherwise. Note that this means that if `tag_types` is empty this
    # call succeeds.
    ContainsAllTags<final><override><native>(tag_types: []castable_subtype(tag))<decides><reads>: void

    @available { MinUploadedAtFNVersion := 4300 }
    # Succeeds if at least one of the types in `tag_types` is found on this
    # object, fails otherwise. Note that this means that if `tag_types` is empty
    # this call fails.
    ContainsAnyTag<final><override><native>(tag_types: []castable_subtype(tag))<decides><reads>: void

    @available { MinUploadedAtFNVersion := 4300 }
    # Succeeds if at least one tag of type `tag_type` is found on this object,
    # fails otherwise.
    ContainsTag<final><override><native>(tag_type: castable_subtype(tag))<decides><reads>: void

    # Gets the global transform of this object.
    GetGlobalTransform<override>()<transacts>: (/Verse.org/SpatialMath:)transform = external {}

    # Returns the transform of the `creative_object` with units in cm. You must
    # check `creative_object.IsValid` before calling this if there is a
    # possibility the object has been disposed or destroyed by gameplay.
    # Otherwise a runtime error will result.
    GetTransform<override>()<transacts>: (/UnrealEngine.com/Temporary/SpatialMath:)transform = external {}

    # Moves the `creative_object` to the specified `Position` and `Rotation`
    # over the specified time, in seconds. If an animation is currently playing
    # on the `creative_object` it will be stopped and put into the
    # `AnimationNotSet` state.
    MoveTo<public>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation,
      OverTime: float
    )<suspends>: move_to_result = external {}

    # Moves the `creative_object` to the specified `Transform` over the
    # specified time, in seconds. If an animation is currently playing on the
    # `creative_object` it will be stopped and put into the
    # `AnimationNotSet` state.
    MoveTo<public>(
      Transform: (/UnrealEngine.com/Temporary/SpatialMath:)transform,
      OverTime: float
    )<suspends>: move_to_result = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    # Moves the `creative_device` to the specified `Transform` over the
    # specified time, in seconds. If an animation is currently playing on the
    # `creative_device` it will be stopped and put into the
    # `AnimationNotSet` state.
    MoveTo<public>(
      Transform: (/Verse.org/SpatialMath:)transform,
      OverTime: float
    )<suspends>: move_to_result = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    # Removes all tag instances of type `tag_type`, succeeds if at least one
    # instance was removed, fails otherwise.
    RemoveAllTags<final><override><native>(tag_type: castable_subtype(tag))<transacts><decides>: void

    @available { MinUploadedAtFNVersion := 4300 }
    # Removes all tag instances that are not of type `tag_type`, succeeds if at
    # least one instance was removed, fails otherwise.
    RemoveAllTagsExcept<final><override><native>(tag_type: castable_subtype(tag))<transacts><decides>: void

    @available { MinUploadedAtFNVersion := 4300 }
    # Removes all tag instances that are not of any of the types in `tag_types`,
    # succeeds if at least one instance was removed, fails otherwise.
    RemoveAllTagsExcept<final><override><native>(tag_types: []castable_subtype(tag))<transacts><decides>: void

    @available { MinUploadedAtFNVersion := 4300 }
    # Removes the tag instance associated with the `tag_key`, succeeds if an
    # instance was removed, fails otherwise.
    RemoveTag<final><override><native>(Key: tag_key)<transacts><decides>: void

    # Sets the global transform of this object.
    SetGlobalTransform<public>(NewGlobalTransform: (/Verse.org/SpatialMath:)transform)<transacts>: void = external {}

    # Teleports the `creative_object` to the specified `Position`
    # and `Rotation`.
    TeleportTo<public>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation
    )<transacts><decides>: void = external {}

    # Teleports the `creative_object` to the specified location defined by
    # `Transform`, also applies rotation and scale accordingly.
    TeleportTo<public>(
      Transform: (/UnrealEngine.com/Temporary/SpatialMath:)transform
    )<transacts><decides>: void = external {}

    @available { MinUploadedAtFNVersion := 4000 }
    # Teleports the `creative_device` to the specified location defined by
    # `Transform`, also applies rotation and scale accordingly.
    TeleportTo<public>(Transform: (/Verse.org/SpatialMath:)transform)<transacts><decides>: void = external {}
  }

  creative_object_interface<public><native> := interface<epic_internal>(
    positional,
    @available { MinUploadedAtFNVersion := 4300 }
    has_tags
  ) {}

  # A Fortnite prop that has been placed or spawned in the island.
  creative_prop<public><native> := class<final><concrete>(creative_object, invalidatable) {
    # Apply an angular impulse to a ‘creative_prop’ with units in
    # Newton*meter*seconds. Will not do anything if physics is disabled.
    ApplyAngularImpulse<public><native>(AngularImpulse: (/Verse.org/SpatialMath:)vector3): void

    # Apply a force to a ‘creative_prop’ with units in Newtons. Will not do
    # anything if physics is disabled.
    ApplyForce<public><native>(Force: (/Verse.org/SpatialMath:)vector3): void

    # Apply a linear impulse to a ‘creative_prop’ with units in Newton*seconds.
    # Will not do anything if physics is disabled.
    ApplyLinearImpulse<public><native>(LinearImpulse: (/Verse.org/SpatialMath:)vector3): void

    # Apply a torque to a ‘creative_prop’ with units in Newton*meters. Will not
    # do anything if physics is disabled.
    ApplyTorque<public><native>(Torque: (/Verse.org/SpatialMath:)vector3): void

    # Destroys the `creative_prop` and remove it from the island.
    Dispose<native><override>(): void

    # Returns a ‘creative_prop’s angular velocity in radians/second.
    GetAngularVelocity<public><native>()<reads>: (/Verse.org/SpatialMath:)vector3

    # Get whether a ‘creative_prop’ is dynamic (affected by physics functions).
    GetDynamic<public><native>()<reads>: logic

    # Returns a ‘creative_prop’s linear velocity in meters/second.
    GetLinearVelocity<public><native>()<reads>: (/Verse.org/SpatialMath:)vector3

    # Returns a ‘creative_prop’s mass in kilograms.
    GetMass<public><native>()<reads>: float

    # Hides the `creative_prop` in the world and disable collisions.
    Hide<public><native>()<transacts>: void

    # Succeeds if this object has been disposed of either via `Dispose()` or
    # through an external system.
    IsDisposed<public><final><native>()<transacts><decides>: void

    # Succeeds if this object has not been disposed of either via `Dispose()` or
    # through an external system.
    IsValid<native><override>()<transacts><decides>: void

    # Set a ‘creative_prop’s angular velocity in radians/seconds. Will not do
    # anything if physics is disabled.
    SetAngularVelocity<public><native>(AngularVelocity: (/Verse.org/SpatialMath:)vector3): void

    # Set whether a ‘creative_prop’ is dynamic (affected by physics functions).
    # Will not do anything if physics is disabled OR the prop does not have
    # a FortPhysicsComponent.
    SetDynamic<public><native>(Dynamic: logic): void

    # Set a ‘creative_prop’s linear velocity in meters/second. Will not do
    # anything if physics is disabled.
    SetLinearVelocity<public><native>(LinearVelocity: (/Verse.org/SpatialMath:)vector3): void

    # Changes the Material of the Mesh used by this instance. Optionally can
    # specify which Mesh element index to apply the material to, otherwise
    # defaults to the 0 (default) Mesh element
    SetMaterial<public><native>(Material: material, ?Index: int = external {})<transacts>: void

    # Changes the Mesh used by this instance.
    SetMesh<public><native>(Mesh: mesh)<transacts>: void

    # Shows the `creative_prop` in the world and enable collisions.
    Show<public><native>()<transacts>: void

    # Enable/disable whether this prop can be damaged. If disabled, the creative
    # prop will not take damage from attacks.
    var CanBeDamaged<public>: logic = external {}
  }

  @ignore_constructor_access_specifier
  # Asset used to spawn `creative_prop` instances.
  creative_prop_asset<public><native> := class<epic_internal><final><computes><concrete> {}

  # Used to customize one creature type at a time. Place multiple
  # `creature_manager_device`s for each type of creature on your island.
  # Changing properties will respect the `Affected Creatures` property of the
  # device. If `Affected Creatures` is set to `New Pawns Only`, only new spawns
  # will get the changed property values. If set to `New and Existing Pawns`,
  # all creatures spawned from this device and new ones will have the
  # new properties.
  creature_manager_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when a creature of the selected *Creature Type* is eliminated.
    # Sends the `agent` that eliminated the creature.
    MatchingCreatureTypeEliminatedEvent<public>: listenable(agent) = external {}

    # Determines if the selected Creature type can be knocked back by
    # weapon impacts.
    var AllowWeaponKnockback<public>: logic = external {}

    # If a value is given, the `DamageToEnvironment` value of the creature
    # is overridden.
    # If an override is not specified, the default `DamageToEnvironment` of the
    # creature is used.
    # This value is clamped between 0 and 500.
    var DamageToEnvironment<public>: ?float = external {}

    # If a value is given, the `DamageToPlayer` value of the creature
    # is overridden.
    # If an override is not specified, the default `DamageToPlayer` of the
    # creature is used.
    # This value is clamped between 0 and 500.
    var DamageToPlayer<public>: ?float = external {}

    # If set, the health value of the creature is overridden.
    # If an override is not specified, the default Health of the creature
    # is used.
    # This value is clamped between 1 and 10000.
    var MaxHealth<public>: ?int = external {}

    # If a value is given, the `SpeedMultiplier` value is applied to the default
    # speed of the creature.
    # If an override is not specified, the creature moves at its default speed.
    # This value is clamped between 0.0 and 2.0.
    var MovementSpeed<public>: ?float = external {}

    # If a value is given, the `Score` value of the creature is overridden.
    # If an override is not specified, the default `Score` of the creature
    # is used.
    # This value is clamped between 0 and 100.
    var Score<public>: ?int = external {}
  }

  # Used to spawn a creature at a specified location.
  creature_placer_device<public> := class<final><concrete>(creative_device_base) {
    # Despawns the creature.
    Despawn<public>(): void = external {}

    # Signaled when the creature is eliminated.
    #  * Sends the `agent` that eliminated the creature.
    #  * Sends `false` if the creature was eliminated by something other than an
    #    `agent` (e.g. a vehicle).
    EliminatedEvent<public>: listenable(?agent) = external {}

    # Spawns the creature.
    Spawn<public>(): void = external {}

    # Spawn a creature at the given position. When Rotation is not provided, it
    # will default to the Device's rotation.
    # Returns the agent spawned or false if the device has reached its maximum
    # spawn count.
    # This function is '<suspends>' because it takes time to load the creature
    # before it can be returned.
    SpawnAt<public>(
      Position: (/Verse.org/SpatialMath:)vector3,
      ?Rotation: ?(/Verse.org/SpatialMath:)rotation = external {}
    )<suspends>: ?agent = external {}

    # Signaled when a creature is spawned.
    # Sends the `agent` creature who was spawned.
    SpawnedEvent<public>: listenable(agent) = external {}
  }

  # Used to spawn one or more waves of creatures of customizable types at
  # selected time intervals.
  creature_spawner_device<public> := class<final><concrete>(creative_device_base) {
    # Destroys this device.
    DestroySpawner<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Eliminates all creatures spawned by this device.
    EliminateCreatures<public>(): void = external {}

    # Signaled when a creature is eliminated.
    #  `Source` is the `agent` that has eliminated the creature. If the creature
    #  was eliminated by a non-agent then `Source` is 'false'.
    #  `Target` is the creature that was eliminated.
    EliminatedEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Returns the spawn limit of the device.
    GetSpawnLimit<public>()<transacts>: int = external {}

    # Spawn a creature at the given position. When Rotation is not provided, it
    # will default to the Device's rotation.
    # Returns the agent spawned or false if the device has reached its maximum
    # spawn count.
    # This function is `<suspends>` because it takes time to load the creature
    # before it can be returned.
    SpawnAt<public>(
      Position: (/Verse.org/SpatialMath:)vector3,
      ?Rotation: ?(/Verse.org/SpatialMath:)rotation = external {}
    )<suspends>: ?agent = external {}

    # Signaled when a creature is spawned.
    # Sends the `agent` creature who was spawned.
    SpawnedEvent<public>: listenable(agent) = external {}
  }

  # Verse path: /Fortnite.com/Devices
  # Spawns a crowd to cheer you on.
  crowd_volume_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Verse path: /Fortnite.com/Devices
  # Used to create a light which can have its color and brightness manipulated
  # in response to in-game events.
  customizable_light_device<public> := class<final><concrete>(creative_device_base) {
    # Dims the light by *Dimming Amount*.
    DimLight<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Resets the light to its initial state.
    (/Fortnite.com/Devices/customizable_light_device:)Reset<public>(): void = external {}

    # Toggles between `TurnOn` and `TurnOff`.
    Toggle<public>(): void = external {}

    # Turns off the light.
    TurnOff<public>(): void = external {}

    # Turns on the light.
    TurnOn<public>(): void = external {}

    # Brightens the light by *Dimming Amount*.
    UndimLight<public>(): void = external {}
  }

  # Used to amplify an `agent`'s damage temporarily. This applies to any weapon
  # the `agent` is using at the time of the powerup.
  damage_amplifier_powerup_device<public> := class<final><concrete>(powerup_device) {
    # Returns the current *Magnitude* for the powerup.
    # For the Damage Amplifier Powerup, this is the damage multiplier.
    GetMagnitude<public>()<transacts>: float = external {}

    # Sets the *Magnitude* for this powerup, clamped to the Min and Max defined
    # in the device.
    # Will not apply to any currently applied effects.
    # For the Damage Amplifier Powerup, this is the damage multiplier.
    SetMagnitude<public>(Magnitude: float): void = external {}
  }

  # Used to specify an area volume which can damage `agent`s, vehicles,
  # and creatures.
  damage_volume_device<public> := class<final><concrete>(effect_volume_device) {
    # Signaled when an `agent` enters the volume.
    # Sends the `agent` entering the volume.
    AgentEntersEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` exits the volume.
    # Sends the `agent` exiting the volume.
    AgentExitsEvent<public>: listenable(agent) = external {}

    # Returns an array of agents that are currently occupying the volume.
    GetAgentsInVolume<public>()<reads>: []agent = external {}

    # Returns the damage to be applied each tick within the volume.
    GetDamage<public>()<transacts>: int = external {}

    # Is true when `Agent` is in the zone.
    IsInVolume<public>(Agent: agent)<transacts><decides>: void = external {}

    # Signaled when a `creative_prop` enters the device volume.
    PropEnterEvent<public>: listenable(creative_prop) = external {}

    # Signaled when a `creative_prop` exits the device volume.
    PropExitEvent<public>: listenable(creative_prop) = external {}

    # Sets the damage to be applied each tick within the volume. `Damage` is
    # clamped between `1` and `500`.
    SetDamage<public>(Damage: int): void = external {}

    # Updates *Selected Class* to `Agent`'s class.
    UpdateSelectedClass<public>(Agent: agent): void = external {}

    # Updates *Selected Team* to `Agent`'s team.
    UpdateSelectedTeam<public>(Agent: agent): void = external {}
  }

  # Used to project a hologram of a character performing dance emotes.
  dance_mannequin_device<public> := class<final><concrete>(creative_device_base) {
    # Activates the hologram using *Default Preset* options.
    ActivateDefaultPreset<public>(): void = external {}

    # Activates the hologram using *Preset 2* options.
    ActivatePreset2<public>(): void = external {}

    # Activates the hologram using *Preset 3* options.
    ActivatePreset3<public>(): void = external {}

    # Activates the hologram using `Agent`'s skin and emotes.
    ActivateSkinAndEmoteCapture<public>(Agent: agent): void = external {}

    # Deactivates the hologram.
    DeactivateSkinAndEmoteCapture<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  using { /Verse.org/Colors }
  using { /Verse.org/Native }
  using { /Verse.org/SpatialMath }
  # Verse path: /Fortnite.com/Devices
  @available { MinUploadedAtFNVersion := 4310 }
  # Used with `day_sequence_device.DayNightCycleMode` to define how the device
  # controls the day/night cycle time.
  day_night_cycle_mode<public> := enum<open> {
    # Makes no changes to the day/night cycle time.
    Default

    # Forces the day/night cycle to stay fixed at `DayNightCycleTime`.
    FixedTime

    # Applies a time warp local to this device's sequence. Does not affect the
    # global time.
    LocalFixedTime

    # Uses a random, fixed time for the day/night cycle.
    RandomFixedTime

    # Starts the day/night cycle at a random time, then lets it continue.
    RandomStartTime

    # Sets the day/night cycle to `DayNightCycleTime` when the device is
    # enabled, then lets it continue.
    StartAtSpecifiedTime
  }

  @available { MinUploadedAtFNVersion := 4310 }
  # Used with `day_sequence_device.BlendMode` to define how the device blends
  # its settings when `IsVolumeEnabled` is `true`.
  day_sequence_blend_mode<public> := enum<open> {
    # Blend weight is always `1.0`.
    Global

    # Blend weight moves between `0.0` and `1.0` at a fixed rate after the blend
    # target crosses the volume boundary.
    Time

    # Blend weight moves between `0.0` and `1.0` according to how far the blend
    # target is from the volume boundary.
    Volume
  }

  @available { MinUploadedAtFNVersion := 4310 }
  # Controls the lighting and atmosphere of your island over time. You can fade
  # in and out the device's visual effects, and toggle individual components
  # like fog, sun, skylight, sky atmosphere, skybox, and clouds based on the
  # device's override settings. Values set from Verse are sent to every player
  # and replace the Details panel settings until the round ends, then the device
  # returns to those settings. Set the look players should see at spawn in the
  # Details panel and apply Verse changes in `OnBegin`.
  day_sequence_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Disables this device.
    Disable<override>(): void = external {}

    # Enables this device.
    Enable<override>(): void = external {}

    # Fades in this device's visual effects at the speed set by `FadeSpeed`.
    FadeIn<public>(): void = external {}

    # Fades out this device's visual effects at the speed set by `FadeSpeed`.
    FadeOut<public>(): void = external {}

    # Succeeds if this device is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Maps to the device option for *Blend Distance*.Distance in centimeters
    # from the volume boundary over which the settings are blended, from `0.0`
    # to `1000000.0`. Values outside the range are clamped. Setting it to `NaN`,
    # `Inf` or `-Inf` is ignored. Only used when `BlendMode` is `Volume`.
    var BlendDistance<public>: float = external {}

    # Maps to the device option for *Blending*.How this device blends its
    # settings at the volume boundary. Only used when `IsVolumeEnabled`
    # is `true`.
    var BlendMode<public>: day_sequence_blend_mode = external {}

    # Maps to the device option for *Blend Time*.Time in seconds over which the
    # settings are blended, from `0.0` to `1000000.0`. Values outside the range
    # are clamped. Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only used
    # when `BlendMode` is `Volume` or `Time`.
    var BlendTime<public>: float = external {}

    # Maps to the device option for *Cloud Coverage*.Cloud coverage from `0.0`
    # (no clouds) to `1.0` (full coverage). Values outside the range are
    # clamped. Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only used when
    # `ShouldOverrideCloud` is `true`.
    var CloudCoverage<public>: float = external {}

    # Maps to the device option for *Cloud Direction X*.X component of the
    # direction in which the clouds move, from `-1.0` to `1.0`. Values outside
    # the range are clamped. Setting it to `NaN`, `Inf` or `-Inf` is ignored.
    # Only used when `ShouldOverrideCloud` is `true`.
    var CloudDirectionX<public>: float = external {}

    # Maps to the device option for *Cloud Direction Y*.Y component of the
    # direction in which the clouds move, from `-1.0` to `1.0`. Values outside
    # the range are clamped. Setting it to `NaN`, `Inf` or `-Inf` is ignored.
    # Only used when `ShouldOverrideCloud` is `true`.
    var CloudDirectionY<public>: float = external {}

    # Maps to the device option for *Cloud Light Color*.Color of the lit side of
    # the clouds. A color with a `NaN`, `Inf` or `-Inf` channel is ignored. Only
    # used when `ShouldOverrideCloud` is `true`.
    var CloudLightColor<public>: color = external {}

    # Maps to the device option for *Cloud Lighting Brightness*.Unitless
    # brightness of the cloud lighting, `0.0` or more. Values below `0.0` are
    # clamped to `0.0`. Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only
    # used when `ShouldOverrideCloud` is `true`.
    var CloudLightingBrightness<public>: float = external {}

    # Maps to the device option for *Cloud Opacity*.Opacity of the clouds from
    # `0.0` to `1.0`. Values outside the range are clamped. Setting it to `NaN`,
    # `Inf` or `-Inf` is ignored. Only used when `ShouldOverrideCloud`
    # is `true`.
    var CloudOpacity<public>: float = external {}

    # Maps to the device option for *Cloud Shadow Color*.Color of the shadowed
    # side of the clouds. A color with a `NaN`, `Inf` or `-Inf` channel is
    # ignored. Only used when `ShouldOverrideCloud` is `true`.
    var CloudShadowColor<public>: color = external {}

    # Maps to the device option for *Cloud Size*.Unitless scale of the cloud
    # shapes from `0.2` to `5.0`, `1.0` is the device default. Values outside
    # the range are clamped. Setting it to `NaN`, `Inf` or `-Inf` is ignored.
    # Only used when `ShouldOverrideCloud` is `true`.
    var CloudSize<public>: float = external {}

    # Maps to the device option for *Cloud Speed*.Unitless speed multiplier of
    # the cloud movement, `0.0` or more, `1.0` is the device default. Values
    # below `0.0` are clamped to `0.0`. Setting it to `NaN`, `Inf` or `-Inf` is
    # ignored. Only used when `ShouldOverrideCloud` is `true`.
    var CloudSpeed<public>: float = external {}

    # Maps to the device option for *Custom Sun Color Blend*.Blend between the
    # default sun disc color and `SunColor`, `0.0` or more, `1.0` fully replaces
    # the default color. Values below `0.0` are clamped to `0.0`. Setting it to
    # `NaN`, `Inf` or `-Inf` is ignored. Only used when `ShouldOverrideSky`
    # is `true`.
    var CustomSunColorBlend<public>: float = external {}

    # Maps to the device option for *Day Night Cycle Mode*.How this device
    # controls the day/night cycle time.
    var DayNightCycleMode<public>: day_night_cycle_mode = external {}

    # Maps to the device option for *Day Night Cycle Time*.Time of day in hours
    # from `0.0` to `24.0`. Values outside the range are clamped. Setting it to
    # `NaN`, `Inf` or `-Inf` is ignored. Used when `DayNightCycleMode` is
    # `FixedTime`, `StartAtSpecifiedTime` or `LocalFixedTime`.
    var DayNightCycleTime<public>: float = external {}

    # Maps to the device option for *Fade Speed*.Unitless speed multiplier for
    # `FadeIn` and `FadeOut`, `1.0` is the device default. `0.0` stops a fade
    # from progressing. Setting it to `NaN`, `Inf` or `-Inf` is ignored.
    var FadeSpeed<public>: float = external {}

    # Maps to the device option for *Fog Color*.Color of the fog. A color with a
    # `NaN`, `Inf` or `-Inf` channel is ignored. Only used when
    # `ShouldOverrideFog` is `true`.
    var FogColor<public>: color = external {}

    # Maps to the device option for *Fog Density*.Unitless density of the fog
    # from `0.0` to `10.0`. Values outside the range are clamped. Setting it to
    # `NaN`, `Inf` or `-Inf` is ignored. Only used when `ShouldOverrideFog`
    # is `true`.
    var FogDensity<public>: float = external {}

    # Maps to the device option for *Fog Directional Inscattering Color*.Color
    # of the fog inscattering towards the sun. A color with a `NaN`, `Inf` or
    # `-Inf` channel is ignored. Only used when `ShouldOverrideFog` is `true`.
    var FogDirectionalInscatteringColor<public>: color = external {}

    # Maps to the device option for *Fog Height Falloff*.Unitless rate at which
    # the fog density falls off with height, from `0.0` to `2.0`. Values outside
    # the range are clamped. Setting it to `NaN`, `Inf` or `-Inf` is ignored.
    # Only used when `ShouldOverrideFog` is `true`.
    var FogHeightFalloff<public>: float = external {}

    # Maps to the device option for *Fog Max Opacity*.Maximum opacity of the fog
    # from `0.0` to `1.0`. Values outside the range are clamped. Setting it to
    # `NaN`, `Inf` or `-Inf` is ignored. Only used when `ShouldOverrideFog`
    # is `true`.
    var FogMaxOpacity<public>: float = external {}

    # Maps to the device option for *Enable Fog Component*.If `true`, the fog
    # component of this device is enabled. Only used when `ShouldOverrideFog`
    # is `true`.
    var IsFogEnabled<public>: logic = external {}

    # Maps to the device option for *Enable Sky Atmosphere Component*.If `true`,
    # the sky atmosphere component of this device is enabled. Only used when
    # `ShouldOverrideSky` is `true`.
    var IsSkyAtmosphereEnabled<public>: logic = external {}

    # Maps to the device option for *Enable Skybox Component*.If `true`, the
    # skybox component of this device is enabled. Only used when
    # `ShouldOverrideSky` is `true`.
    var IsSkyboxEnabled<public>: logic = external {}

    # Maps to the device option for *Enable Skylight Component*.If `true`, the
    # skylight component of this device is enabled. Only used when
    # `ShouldOverrideSkylight` is `true`.
    var IsSkylightEnabled<public>: logic = external {}

    # Maps to the device option for *Enable Sun Component*.If `true`, the sun
    # component of this device is enabled. Only used when
    # `ShouldOverrideSunlight` is `true`.
    var IsSunEnabled<public>: logic = external {}

    # Maps to the device option for *Enable Sun Flare*.If `true`, the sun flare
    # is enabled. Only used when `ShouldOverrideSunlight` is `true`.
    var IsSunFlareEnabled<public>: logic = external {}

    # Maps to the device option for *Use Volume*.If `true`, this device only
    # applies its settings inside its volume, blended according to `BlendMode`.
    var IsVolumeEnabled<public>: logic = external {}

    # Maps to the device option for *Moon Color*.Color of the moon in the sky. A
    # color with a `NaN`, `Inf` or `-Inf` channel is ignored. Only used when
    # `ShouldOverrideSky` is `true`.
    var MoonColor<public>: color = external {}

    # Maps to the device option for *Moon Halo Intensity*.Unitless intensity of
    # the halo around the moon, `0.0` or more. Values below `0.0` are clamped to
    # `0.0`. Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only used when
    # `ShouldOverrideSky` is `true`.
    var MoonHaloIntensity<public>: float = external {}

    # Maps to the device option for *Moon Halo Size*.Unitless size of the halo
    # around the moon, `0.0` or more. Values below `0.0` are clamped to `0.0`.
    # Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only used when
    # `ShouldOverrideSky` is `true`.
    var MoonHaloSize<public>: float = external {}

    # Maps to the device option for *Moon Intensity*.Unitless intensity of the
    # moon in the sky, `0.0` or more. Values below `0.0` are clamped to `0.0`.
    # Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only used when
    # `ShouldOverrideSky` is `true`.
    var MoonIntensity<public>: float = external {}

    # Maps to the device option for *Moon Size*.Unitless size of the moon in the
    # sky from `0.0` to `1.0`. Values outside the range are clamped. Setting it
    # to `NaN`, `Inf` or `-Inf` is ignored. Only used when `ShouldOverrideSky`
    # is `true`.
    var MoonSize<public>: float = external {}

    # Maps to the device option for *Priority*.Priority of this device relative
    # to other Day Sequence devices. Settings of a device with a higher priority
    # are applied on top of those with a lower priority.
    var Priority<public>: int = external {}

    # Maps to the device option for *Secondary Fog Density*.Unitless density of
    # the secondary fog layer from `0.0` to `10.0`. Values outside the range are
    # clamped. Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only used when
    # `ShouldOverrideFog` is `true`.
    var SecondaryFogDensity<public>: float = external {}

    # Maps to the device option for *Secondary Fog Falloff*.Unitless rate at
    # which the secondary fog density falls off with height, from `0.0` to
    # `2.0`. Values outside the range are clamped. Setting it to `NaN`, `Inf` or
    # `-Inf` is ignored. Only used when `ShouldOverrideFog` is `true`.
    var SecondaryFogFalloff<public>: float = external {}

    # Maps to the device option for *Secondary Fog Offset*.Height offset of the
    # secondary fog layer in centimeters, relative to the device. Setting it to
    # `NaN`, `Inf` or `-Inf` is ignored. Only used when `ShouldOverrideFog`
    # is `true`.
    var SecondaryFogOffset<public>: float = external {}

    # Maps to the device option for *Override Clouds*.If `true`, the cloud
    # settings of this device are applied.
    var ShouldOverrideCloud<public>: logic = external {}

    # Maps to the device option for *Override Fog*.If `true`, the fog settings
    # of this device are applied.
    var ShouldOverrideFog<public>: logic = external {}

    # Maps to the device option for *Override Sky*.If `true`, the sky settings
    # of this device are applied.
    var ShouldOverrideSky<public>: logic = external {}

    # Maps to the device option for *Override Skylight*.If `true`, the skylight
    # settings of this device are applied.
    var ShouldOverrideSkylight<public>: logic = external {}

    # Maps to the device option for *Override Sunlight*.If `true`, the sunlight
    # settings of this device are applied.
    var ShouldOverrideSunlight<public>: logic = external {}

    # Maps to the device option for *Sky Gradient Blend*.How strongly the sky
    # gradient colors blend onto the sky, from `0.0` to `5.0`. Values outside
    # the range are clamped. Setting it to `NaN`, `Inf` or `-Inf` is ignored.
    # Only used when `ShouldOverrideSky` is `true`.
    var SkyGradientBlend<public>: float = external {}

    # Maps to the device option for *Sky Gradient High Color*.Color of the sky
    # gradient at the zenith. A color with a `NaN`, `Inf` or `-Inf` channel is
    # ignored. Only used when `ShouldOverrideSky` is `true`.
    var SkyGradientHighColor<public>: color = external {}

    # Maps to the device option for *Sky Gradient Low Color*.Color of the sky
    # gradient near the horizon. A color with a `NaN`, `Inf` or `-Inf` channel
    # is ignored. Only used when `ShouldOverrideSky` is `true`.
    var SkyGradientLowColor<public>: color = external {}

    # Maps to the device option for *Sky Gradient Mid Color*.Color of the sky
    # gradient between the horizon and the zenith. A color with a `NaN`, `Inf`
    # or `-Inf` channel is ignored. Only used when `ShouldOverrideSky`
    # is `true`.
    var SkyGradientMidColor<public>: color = external {}

    # Maps to the device option for *Skylight Color*.Color of the skylight. A
    # color with a `NaN`, `Inf` or `-Inf` channel is ignored. Only used when
    # `ShouldOverrideSkylight` is `true`.
    var SkylightColor<public>: color = external {}

    # Maps to the device option for *Skylight Intensity*.Unitless intensity
    # scale of the skylight, `0.0` or more. Values below `0.0` are clamped to
    # `0.0`. Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only used when
    # `ShouldOverrideSkylight` is `true`.
    var SkylightIntensity<public>: float = external {}

    # Maps to the device option for *Star Brightness*.Unitless brightness of the
    # stars from `0.0` to `20.0`. Values outside the range are clamped. Setting
    # it to `NaN`, `Inf` or `-Inf` is ignored. Only used when
    # `ShouldOverrideSky` is `true`.
    var StarBrightness<public>: float = external {}

    # Maps to the device option for *Sun Color*.Color of the sun disc in the
    # sky. A color with a `NaN`, `Inf` or `-Inf` channel is ignored. Only used
    # when `ShouldOverrideSky` is `true`.
    var SunColor<public>: color = external {}

    # Maps to the device option for *Sun Intensity*.Unitless intensity of the
    # sun disc in the sky, `0.0` or more. Values below `0.0` are clamped to
    # `0.0`. Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only used when
    # `ShouldOverrideSky` is `true`.
    var SunIntensity<public>: float = external {}

    # Maps to the device option for *Sun Size*.Unitless size of the sun disc in
    # the sky, `0.0` or more. Values below `0.0` are clamped to `0.0`. Setting
    # it to `NaN`, `Inf` or `-Inf` is ignored. Only used when
    # `ShouldOverrideSky` is `true`.
    var SunSize<public>: float = external {}

    # Maps to the device option for *Sunlight Color*.Color of the sunlight. A
    # color with a `NaN`, `Inf` or `-Inf` channel is ignored. Only used when
    # `ShouldOverrideSunlight` is `true`.
    var SunlightColor<public>: color = external {}

    # Maps to the device option for *Sunlight Intensity*.Intensity of the
    # sunlight in lux, `0.0` or more. Values below `0.0` are clamped to `0.0`.
    # Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only used when
    # `ShouldOverrideSunlight` is `true`.
    var SunlightIntensity<public>: float = external {}

    # Maps to the device option for *Sunlight Rotation X*.Rotation of the
    # sunlight around the X axis in degrees. Values outside `0.0` to `360.0`
    # wrap around. Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only used
    # when `ShouldOverrideSunlight` is `true`.
    var SunlightRotationX<public>: float = external {}

    # Maps to the device option for *Sunlight Rotation Z*.Rotation of the
    # sunlight around the Z axis in degrees. Values outside `0.0` to `360.0`
    # wrap around. Setting it to `NaN`, `Inf` or `-Inf` is ignored. Only used
    # when `ShouldOverrideSunlight` is `true`.
    var SunlightRotationZ<public>: float = external {}

    # Maps to the device option for *Sunlight Volumetric Scattering*.Unitless
    # intensity of the volumetric scattering of the sunlight in the fog, `0.0`
    # or more. Values below `0.0` are clamped to `0.0`. Setting it to `NaN`,
    # `Inf` or `-Inf` is ignored. Only used when `ShouldOverrideFog` is `true`.
    var SunlightVolumetricScattering<public>: float = external {}

    # Maps to the device options *Volume Extent X*, *Volume Extent Y* and
    # *Volume Extent Z*.Size of the trigger volume in centimeters along the
    # Forward, Left and Up axes, `0.0` or more per axis. The Details panel shows
    # these options in meters. Values below `0.0` are clamped to `0.0`. `0.0` on
    # an axis shrinks the volume to 5 centimeters on that axis. A value with a
    # `NaN`, `Inf` or `-Inf` component is ignored. Only used when
    # `IsVolumeEnabled` is `true`.
    var VolumeExtent<public>: (/Verse.org/SpatialMath:)vector3 = external {}
  }

  # Payload of `device_event_ai_interaction`.
  device_ai_interaction_result<public><native> := struct<epic_internal> {
    # Optional agent that triggered the interaction
    Source<public><native>: ?agent

    # Optional agent targeted by `Source`.
    Target<public><native>: ?agent
  }

  # Used to apply a cosmetic disguise to the player.
  # The disguise to apply is defined on the device, as are the conditions for
  # when the disguise breaks.
  disguise_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Signaled when any disguise is successfully applied to `player`.
    # Includes disguises applied by any disguise device, or by a disguise kit.
    ApplyAnyDisguiseEvent<public>: listenable(player) = external {}

    # Applies the disguise to the provided `player`.
    # If the provided `player` does not pass the device's filter settings, or if
    # another disguise is already present and the device's *Stomp Existing
    # Disguise* option is set to false, the disguise will not be applied.
    ApplyDisguise<public>(Player: player): void = external {}

    # Signaled when a disguise from this device is successfully applied
    # to `player`.
    ApplyDisguiseEvent<public>: listenable(player) = external {}

    # Signaled when any applied disguise on `player` is broken.
    # Includes disguises applied by any disguise device, or by a disguise kit.
    # The second optional `agent` describes who broke the disguise (the damage
    # source if broken by damage or elimination).
    # The conditions triggering a disguise to break are set in the device's
    # user options.
    BreakAnyDisguiseEvent<public>: listenable(tuple(player, ?agent)) = external {}

    # Signaled when a disguise applied by this device on `player` is broken.
    # The second optional `agent` describes who broke the disguise (the damage
    # source if broken by damage or elimination).
    # The conditions triggering a disguise to break are set in the device's
    # user options.
    BreakDisguiseEvent<public>: listenable(tuple(player, ?agent)) = external {}

    # Disables this device, preventing it from listening to inputs.
    # Disguises applied by this device are not removed when the device
    # is disabled.
    Disable<override>(): void = external {}

    # Enables this device, allowing it to listen for inputs.
    Enable<override>(): void = external {}

    # Succeeds if the provided `player` has any disguise applied.
    # Includes disguises applied by any disguise device, or by a disguise kit.
    IsAnyDisguiseApplied<public>(Player: player)<transacts><decides>: void = external {}

    # Succeeds if the provided `player` has a disguise applied from this device.
    IsDisguiseApplied<public>(Player: player)<transacts><decides>: void = external {}

    # Succeeds if the object is enabled, fails if it is disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Removes any applied disguise from `player`.
    # Includes disguises applied by any disguise device, or by a disguise kit.
    RemoveAnyDisguise<public>(Player: player): void = external {}

    # Signaled when any applied disguise on `player` is removed.
    # Includes disguises applied by any disguise device, or by a disguise kit.
    # Removal can occur from calling the *Remove Disguise* function, or from
    # getting replaced by another disguise.
    # This event will not trigger if the disguise is broken.
    RemoveAnyDisguiseEvent<public>: listenable(player) = external {}

    # Removes the disguise applied by this device, if it exists, from the
    # provided `player`.
    RemoveDisguise<public>(Player: player): void = external {}

    # Signaled when a disguise applied by this device on `player` is removed.
    # Removal can occur from calling the *Remove Disguise* function, or from
    # getting replaced by another disguise.
    # This event will not trigger if the disguise is broken.
    RemoveDisguiseEvent<public>: listenable(player) = external {}

    # Maps to the user option for *Should Apply Disguise on Spawn*.
    # If this is true, the device will apply a disguise to the player as soon as
    # they spawn, so long as they pass the device's filter options.
    var ShouldApplyDisguiseOnPlayerSpawn<public>: logic = external {}
  }

  # Used to customize (or prevent) the 'down but not out' player state between
  # 'healthy' and 'removed from game'.
  down_but_not_out_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when an `agent` is set to the `down but not out` player state.
    # Sends the `agent` that was downed.
    AgentDownedEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` in the `down but not out` player state
    # is dropped.
    # Sends the `agent` that was dropped.
    AgentDroppedEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` in the `down but not out` player state is
    # picked up.
    # Sends the `agent` that was picked up.
    AgentPickedUpEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` in the `down but not out` player state
    # is revived.
    # Sends the `agent` that was revived.
    AgentRevivedEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` in the `down but not out` player state is thrown.
    # Sends the `agent` that was thrown.
    AgentThrownEvent<public>: listenable(agent) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Sets the `Agent` to the `down but not out` player state.
    Down<public>(Agent: agent): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Sets the `Agent` to the `healthy` player state if they are in the
    # `down but not out` player state.
    Revive<public>(Agent: agent): void = external {}

    # Signaled when an `agent` is the aggressor of a shake down.
    # Sends the `agent` that is the aggressor.
    ShakeDownEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` is the victim of a shake down.
    # Sends the `agent` that is the victim.
    ShakenDownEvent<public>: listenable(agent) = external {}
  }

  # Use to create a sprite that players can trade in a weapon for a random
  # legendary weapon or a custom item list.
  earth_sprite_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Disable the device.
    Disable<override>(): void = external {}

    # Disable the device's ability to grant items. Can still interact and
    # consume weapons.
    DisableItemGranting<public>(): void = external {}

    # Prevents the `agent` from trading.
    DisableTradingForPlayer<public>(Agent: agent): void = external {}

    # Enable the device, and resets all trade counts the Sprite is tracking.
    Enable<override>(): void = external {}

    # Enable the device's ability to grant items.
    EnableItemGranting<public>(): void = external {}

    # Allows a `agent` to trade, and will reset the `agent`'s trade count for
    # this Sprite.
    EnableTradingForPlayer<public>(Agent: agent): void = external {}

    # Triggers when the grant timer has completed.
    # Sends the triggering `agent`.
    GrantTimerCompletedEvent<public>: listenable(?agent) = external {}

    # Makes the Earth Sprite invisible.
    Hide<public>(): void = external {}

    # Succeeds if the device is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Makes the Earth Sprite visible.
    Show<public>(): void = external {}

    # Triggers when a player gives the Earth Sprite a weapon.
    # Sends the triggering `agent`.
    WeaponConsumedEvent<public>: listenable(agent) = external {}
  }

  # Base class for types of volumes with special gameplay properties.
  effect_volume_device<public> := class<epic_internal><abstract>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Used to send custom messages to the elimination feed.
  elimination_feed_device<public> := class<final><concrete>(creative_device_base) {
    # Activates this device.
    # Requires *Activated by Team / Class* be set to `All`.
    Activate<public>(): void = external {}

    # Activates this device. `Agent` is used as the instigator of the action.
    Activate<public>(Agent: agent): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Used to spawn items when an `agent` or specified target is eliminated.
  elimination_manager_device<public> := class<final><concrete>(base_item_spawner_device) {
    # Signaled when a qualifying elimination occurs.
    # Sends the eliminated `agent`.
    EliminatedEvent<public>: listenable(agent) = external {}

    # Signaled when a qualifying elimination occurs.
    # Sends the eliminator `agent`. If the eliminator is a non-agent then
    # `false` is returned.
    EliminationEvent<public>: listenable(?agent) = external {}
  }

  # A configurable EMP Volume Hazard that slows Rocket Racing Vehicles.
  emp_volume_hazard_rocketracing_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Disable this device. While disabled, this has no effect on Rocket
    # Racing Vehicles.
    Disable<override>(): void = external {}

    # Enable this device. While enabled, this slows Rocket Racing Vehicles.
    Enable<override>(): void = external {}

    # Succeeds if the device is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Signals when a Rocket Racing Vehicle triggers this device, returning the
    # `agent` driving the instigating vehicle, if applicable.
    TriggerEvent<public>: listenable(?agent) = external {}
  }

  # Used to configure rules that can end the current round or game.
  end_game_device<public> := class<final><concrete>(creative_device_base) {
    # Ends the round/game. Uses `Agent`'s team to determine if the round/game
    # ends when *Activating Team* is enabled.
    Activate<public>(Agent: agent): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Used to customize high level properties of the game mode.
  experience_settings_device<public> := class<final><concrete>(creative_device_base) {}

  # Hazard which deals damage in a radius around it when destroyed or triggered.
  explosive_device<public> := class<final><concrete>(creative_device_base) {
    # Triggers this device to explode. Passes `Agent` as the instigator of the
    # resulting `ExplodedEvent`.
    Explode<public>(Agent: agent): void = external {}

    # Signaled when this device explodes.
    # Sends the `agent` that caused the explosion.
    ExplodedEvent<public>: listenable(agent) = external {}

    # Hides this device from the world.
    Hide<public>(): void = external {}

    # Resets this device.
    (/Fortnite.com/Devices/explosive_device:)Reset<public>(): void = external {}

    # Shows this device in the world.
    Show<public>(): void = external {}
  }

  # Used to specify an area which allows (or prevents) various objects, terrain,
  # or buildings from being set on fire.
  fire_volume_device<public> := class<final><concrete>(effect_volume_device) {
    # Extinguishes objects inside this device area.
    Extinguish<public>(): void = external {}

    # Ignites objects inside this device area.
    Ignite<public>(): void = external {}
  }

  # Used to spawn fireflies that can be collected by `agent`s.
  firefly_spawner_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when a firefly is collected.
    # Sends the `agent` collected the firefly.
    OnFirefliesCollected<public>: listenable(agent) = external {}

    # Resets respawn count.
    ResetRespawnCount<public>(): void = external {}

    # Spawns new fireflies. The previous fireflies will be destroyed before a
    # new fireflies spawn.
    (/Fortnite.com/Devices/firefly_spawner_device:)Respawn<public>(): void = external {}
  }

  # Used to add fishing mechanics to experiences, such as:
  #  * Fishing competitions between players.
  #  * Collecting fish as a resource.
  #  * Fishing minigames with their own rewards.
  fishing_zone_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when an `agent` catches a fish.
    # Sends the `agent` that caught the fish.
    CaughtEvent<public>: listenable(agent) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Signaled when all items have been caught and removed.
    # Sends the `agent` that caught the last fish.
    EmptyEvent<public>: listenable(agent) = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Resets the number of available uses for this device back to
    # *Uses Allowed*.
    (/Fortnite.com/Devices/fishing_zone_device:)Reset<public>(): void = external {}

    # Returns all caught and removed items to the inventory. This only works
    # when *Pool Type* is set to *Device Inventory*.
    Restock<public>(): void = external {}
  }

  # Used to provide fuel sources for vehicles. Can also be used to deal
  # considerable damage to `agent`s and the environment when destroyed.
  fuel_pump_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Grants fuel to `Agent`.
    Empty<public>(Agent: agent): void = external {}

    # Signaled when the fuel pump is emptied.
    # Sends the `agent` that emptied the fuel pump.
    EmptyEvent<public>: listenable(agent) = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Resets fuel stock to *Fuel Capacity* value.
    (/Fortnite.com/Devices/fuel_pump_device:)Reset<public>(): void = external {}
  }

  # Used to update the camera's current viewpoint and rotation based on current
  # camera mode.
  gameplay_camera_device<public> := class<epic_internal><abstract>(creative_device_base) {
    # Adds the camera to the `Agent`'s camera stack and pushes it to be the
    # active camera.
    AddTo<public>(Agent: agent): void = external {}

    # Adds the camera to all `Agent`s camera stacks and pushes it to be the
    # active camera.
    AddToAll<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Removes the camera from the `Agent`'s camera stack and pops from being the
    # active camera replacing it with the next one in the stack.
    RemoveFrom<public>(Agent: agent): void = external {}

    # Removes the camera from all `Agent`s camera stacks and pops from being the
    # active camera replacing it with the next one in the stack.
    RemoveFromAll<public>(): void = external {}
  }

  # Used to update the camera's viewpoint from the perspective of the
  # player character.
  gameplay_camera_first_person_device<public> := class<final><concrete>(gameplay_camera_device) {}

  # Used to update the camera’s current viewpoint and rotation based on a
  # fixed angle.
  gameplay_camera_fixed_angle_device<public> := class<final><concrete>(gameplay_camera_device) {}

  # Used to update the camera’s current viewpoint and rotation based on a
  # fixed point.
  gameplay_camera_fixed_point_device<public> := class<final><concrete>(gameplay_camera_device) {}

  # Used to update the camera's viewpoint to follow the target and be
  # rotated manually.
  gameplay_camera_orbit_device<public> := class<final><concrete>(gameplay_camera_device) {}

  # Used to update the gameplay controls scheme based on current control mode.
  gameplay_controls_device<public> := class<epic_internal><abstract>(creative_device_base) {
    # Adds the gameplay control to the `Player`'s gameplay controls stack and
    # pushes it to be the active control.
    AddTo<public>(Agent: agent): void = external {}

    # Adds the gameplay control to all `Agent`s gameplay controls stack and
    # pushes it to be the active control.
    AddToAll<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Removes the gameplay control from the `Agent`'s gameplay controls stack
    # and pops from being the active control replacing it with the next one in
    # the stack.
    RemoveFrom<public>(Agent: agent): void = external {}

    # Removes the gameplay control from all `Agent`s gameplay controls stack and
    # pops from being the active control replacing it with the next one in
    # the stack.
    RemoveFromAll<public>(): void = external {}
  }

  # Used to adapt the controls to side scroller functionality
  gameplay_controls_side_scroller_device<public> := class<final><concrete>(gameplay_controls_device) {}

  # Used to adapt the controls to the camera perspective
  gameplay_controls_third_person_device<public> := class<final><concrete>(gameplay_controls_device) {}

  # Used to let `agent`s slide on any surface with accompanying visual and
  # audio effects.
  grind_powerup_device<public> := class<final><concrete>(powerup_device) {}

  # Used to create customizable Grind Rails.
  grind_rail_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device, preventing players from grinding on the rail.
    Disable<public>(): void = external {}

    # Enables this device, letting players grind on the rail.
    Enable<public>(): void = external {}

    # Signaled when an `agent` starts grinding on this `grind_rail_device`.
    EndedGrindingEvent<public>: listenable(agent) = external {}

    # Hides the track. Players can still grind on the track if it is enabled.
    Hide<public>(): void = external {}

    # Sets the color of the Grind Rail.
    SetRailColor<public>(Color: color): void = external {}

    # Make this track visible.
    Show<public>(): void = external {}

    # Signaled when an `agent` starts grinding on this `grind_rail_device`.
    StartedGrindingEvent<public>: listenable(agent) = external {}
  }

  # Used with `guard_spawner_device.Accuracy` to define how accurate the NPC is
  # when it fires at targets.
  guard_spawner_accuracy<public> := enum<open> {
    # Fairly accurate, hitting targets consistently.
    High

    # Not accurate, missing most shots fired.
    Low

    # Somewhat accurate, hitting targets occasionally.
    Moderate

    # Very accurate, hitting most shots fired.
    VeryHigh
  }

  # Used to spawn guards that can patrol and attack other `agent`s.
  # Changing properties will only affect newly spawned guards.
  guard_spawner_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when a guard has identified an opponent.
    # `Source` is the guard who is aware.
    # `Target` is the agent who alerted the guard.
    AlertedEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Signaled when guard is damaged.
    # `Source` is the `agent` that damaged the guard. If the guard was damaged
    # by a non-agent then `false` is returned.
    # `Target` is the guard that was damaged.
    DamagedEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Despawns guards.
    Despawn<public>(): void = external {}

    # Despawns guards. `Instigator` will be considered as the eliminator of
    # those guards.
    Despawn<public>(Instigator: agent): void = external {}

    # Disables this device. Guards will despawn if *Despawn Guards When
    # Disabled* is set.
    Disable<public>(): void = external {}

    # Dismisses all hired guards that were recruited by `Instigator`.
    DismissAgentHiredGuards<public>(Instigator: agent): void = external {}

    # Dismisses all hired guards.
    DismissAllHiredGuards<public>(): void = external {}

    # Signaled when a guard is dismissed by a player.
    # `Source` is the `agent` who dismissed the guard.
    # `Target` is the guard that was dismissed.
    DismissedEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Signaled when a guard is eliminated.
    # `Source` is the `agent` that eliminated the guard. If the guard was
    # eliminated by a non-agent then `Source` is 'false'.
    # `Target` is the guard that was eliminated.
    EliminatedEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Signaled when a guard eliminates an agent.
    # `Source` is the guard that eliminated the agent.
    # `Target` is the agent that was eliminated.
    EliminatingEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Enables this device. Guards will start to spawn.
    Enable<public>(): void = external {}

    # Forces guards to attack `Target`, bypassing perception checks.
    # 'ForgetTime' ranges from 0.0 to 600.0 (in seconds, default is 600.0), it
    # is the time after which the target will be ignored if not found.
    # 'ForgetDistance' ranges from 0.0 to 100000.0 (in centimeters, default is
    # 100000.0), it is the distance at which the target will be ignored if
    # not found.
    ForceAttackTarget<public>(
      Target: agent,
      ?ForgetTime: float = external {},
      ?ForgetDistance: float = external {}
    ): void = external {}

    # Get all agents created by this device.
    GetAgents<public>()<transacts>: []agent = external {}

    # Gets the name of the guard in the hire the guard conversation and
    # elimination feed.
    GetName<public>(): string = external {}

    # Returns the spawn limit of the device.
    GetSpawnLimit<public>()<transacts>: int = external {}

    # Hires guards to `Instigator`'s team.
    Hire<public>(Instigator: agent): void = external {}

    # Signaled when a guard is hired by a player.
    # `Source` is the `agent` who hired the guard.
    # `Target` is the guard that was hired.
    HiredEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Resets the spawn count allowing spawning of a new batch of guards.
    (/Fortnite.com/Devices/guard_spawner_device:)Reset<public>(): void = external {}

    # Allows guards to be hired.
    SetGuardsHireable<public>(): void = external {}

    # Prevents guards from being hired.
    SetGuardsNotHireable<public>(): void = external {}

    # Sets the name of the guard in the hire the guard conversation and
    # elimination feed.
    SetName<public>(InText: message): void = external {}

    # Tries to spawn a guard.
    Spawn<public>(): void = external {}

    # Tries to spawn a guard. If *Auto Hire When Spawned* is set to *Triggering
    # Player* the guard will be hired by `Instigator`.
    Spawn<public>(Instigator: agent): void = external {}

    # Spawn a guard at the given position. When Rotation is not provided, it
    # will default to the Device`s rotation.
    # Returns the agent spawned or false if the device has reached its maximum
    # spawn count.
    # This function is `<suspends>` because it takes time to load the NPC before
    # it can be returned.
    SpawnAt<public>(
      Position: (/Verse.org/SpatialMath:)vector3,
      ?Rotation: ?(/Verse.org/SpatialMath:)rotation = external {}
    )<suspends>: ?agent = external {}

    # Signaled when a guard is spawned.
    # Sends the `agent` guard who was spawned.
    SpawnedEvent<public>: listenable(agent) = external {}

    # Signaled when a guard becomes suspicious.
    # Sends the `agent` guard who is suspicious.
    SuspiciousEvent<public>: listenable(agent) = external {}

    # Signaled when a guard has lost track of a target.
    # `Source` is the guard that lost track of a target.
    # `Target` is the `agent` no longer targeted by the guard.
    TargetLostEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Signaled when a guard becomes unaware.
    # Sends the `agent` guard who is unaware.
    UnawareEvent<public>: listenable(agent) = external {}

    # Determines how the guard uses its `VisibilityRange` as defined
    # by `guard_spawner_visibility_range_restriction`.
    var Accuracy<public>: guard_spawner_accuracy = external {}

    # If true, agents can hire the guard.
    var CanBeHired<public>: logic = external {}

    # Determines if the guard despawns when it is dismissed.
    var DespawnOnDismissal<public>: logic = external {}

    # Determines if the guard displays its alertness level over its head.
    var DisplayAlertness<public>: logic = external {}

    # Determines the starting health of the guard.
    # This value is clamped between 1 and 10000.
    var InitialHealth<public>: float = external {}

    # Determines the starting shield of the guard.
    # This value is clamped between 1 and 10000.
    var InitialShield<public>: float = external {}

    # Whether the guard can receive damage.
    var Invincible<public>: logic = external {}

    # The health value of the guard.
    # This value is clamped between 1 and 10000.
    var MaxHealth<public>: float = external {}

    # Determines the maximum shield value of the guard.
    # This value is clamped between 1 and 10000.
    var MaxShield<public>: float = external {}

    # Determines if the guard obeys ping commands from its hired player.
    var ObeyCommands<public>: logic = external {}

    # Distance in centimeters from its spawn position from which the guard will
    # peacefully roam.
    # This value is clamped between 200.0 and 25000.0.
    var PatrolRange<public>: float = external {}

    # Determines if the guard is healed when it is hired.
    var RestoreHealthAndShieldOnHire<public>: logic = external {}

    # If true, displays the guard's health to players.
    var ShowHealthBar<public>: logic = external {}

    # Determines the range, in centimeters, from which the guard will respond.
    # This value is clamped between 0.0 and 25000.0.
    var VisibilityRange<public>: float = external {}

    # Determines how the guard uses its `VisibilityRange` as defined
    # by `guard_spawner_visibility_range_restriction`.
    var VisibilityRangeRestriction<public>: guard_spawner_visibility_range_restriction = external {}
  }

  # Used with `guard_spawner_device.VisibilityRangeRestriction` to define how
  # the guard uses `guard_spawner_device.VisibilityRange`
  guard_spawner_visibility_range_restriction<public> := enum<open> {
    # The NPC uses its `VisibilityRange` both when it is unaware and when it has
    # a target.
    Always

    # The NPC only uses its `VisibilityRange` when it does not have a target.
    # Otherwise, the guard has an infinite range.
    OnlyWhenUnaware
  }

  # An interface for shared functionality between different spire devices
  has_spire_functionality<public> := interface<epic_internal>(enableable) {
    # Triggers when the Spire becomes activated from players entering
    # the `Activation Distance`
    ActivateEvent<public>: listenable(?agent)

    # Triggers when the Spire becomes deactivated, either from players leaving
    # the `Activation Distance`
    DeactivateEvent<public>: listenable(tuple())

    # Sets the Spire’s health to zero, destroying it.
    Destroy<public>(): void

    # Triggers when the Spire is destroyed from damage or events
    DestroyEvent<public>: listenable(?agent)

    # If this Spire is currently activated.
    #  * Succeeds if activated. Fails if deactivated
    #  * An activated will react to enemies and take damage
    #  * Becomes activated from being enabled and players entering
    #    the `Activation Distance`
    IsActivated<public>()<transacts><decides>: void

    # Succeeds if this Spire’s health has reached 0. Fails otherwise
    IsDestroyed<public>()<transacts><decides>: void

    # Succeeds if this Spire is in a spawned state. Fails if the Spire is
    # destroyed or has not spawned.
    IsSpawned<public>()<transacts><decides>: void

    # Resets the Spire to its initial state.
    (/Fortnite.com/Devices/has_spire_functionality:)Reset<public>(): void

    # Spawns the Spire, causing it to become visible and enabling collision
    #  *  Does nothing if the Spire is already spawned or destroyed
    Spawn<public>(): void

    # Determines the distance where approaching players activate the Spire.
    var ActivationDistance<public>: float

    # The Spire's current health. Clamped between 0 and `MaxHealth`.
    #  * Setting this value does nothing if the Spire is destroyed.
    var Health<public>: float

    # Determines if a Spire-specific icon should be displayed on the map while
    # the Spire is spawned
    var ShowMapIcon<public>: logic

    # The maximum health of this Spire.
    var<private> MaxHealth<public>: float
  }

  # Use to create a cactus with healing fruits that can be burst to heal
  # nearby players.
  healing_cactus_device<public> := class<final><concrete>(creative_device_base) {
    # Burst the plant if the device is enabled, passing in the
    # triggering `agent`.
    # If there is no triggering `agent`, players will only be healed if
    # `Heal Targets` is set to `Everyone`.
    Burst<public>(): void = external {}

    # Burst the plant if the device is enabled, passing in the
    # triggering `agent`.
    # If there is no triggering `agent`, players will only be healed if
    # `Heal Targets` is set to `Everyone`.
    Burst<public>(Agent: agent): void = external {}

    # Triggers when the plant bursts, passing in the triggering `agent`.
    BurstEvent<public>: listenable(?agent) = external {}

    # Disables the device to prevent interaction and growth.
    Disable<public>(): void = external {}

    # Enables the device to allow interaction and let it grow.
    Enable<public>(): void = external {}

    # Grows the plant if the device is enabled. If `Infinite Regrowths` is
    # `false`, this is limited by `Maximum Regrowths`.
    # If someone is too close, the plant won't grow until they move away.
    Grow<public>(): void = external {}

    # Triggers when the plant grows.
    GrowEvent<public>: listenable(tuple()) = external {}
  }

  # Verse path: /Fortnite.com/Devices
  # Used to regenerate an `agent`'s health and/or shields.
  health_powerup_device<public> := class<final><concrete>(powerup_device) {
    # Returns the current *Magnitude* for the powerup.
    # For the Health Powerup, this is the amount of health or shield that the
    # powerup will add or remove,
    GetMagnitude<public>()<transacts>: float = external {}

    # Sets the *Magnitude* for this powerup, clamped to the Min and Max defined
    # in the device.
    # Will not apply to any currently applied effects.
    # For the Health Powerup, this is the amount of health or shield that the
    # powerup will add or remove,
    SetMagnitude<public>(Magnitude: float): void = external {}
  }

  # An indestructible chest that can be locked and unlocked.
  hero_chest_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Disable the device. While disabled, the chest can't be interacted with.
    Disable<override>(): void = external {}

    # Enable the device, allowing interaction.
    Enable<override>(): void = external {}

    # Returns the chest rank as a `string`.
    GetRankAsString<public>(): string = external {}

    # Succeeds if the device is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Succeeds if the chest is locked for `Agent`.
    IsLocked<public>(Agent: agent)<transacts><decides>: void = external {}

    # Succeeds if the chest's default locked state is Locked.
    #  * The default locked state is initialized by the *Start Locked* user
    #    option and is overridden by *LockForAll* and *UnlockForAll*.
    IsLockedForAll<public>()<transacts><decides>: void = external {}

    # Succeeds if the chest is currently open, fails if it's closed.
    IsOpen<public>()<transacts><decides>: void = external {}

    # Lock the chest for `Agent`. Has no effect if the chest is open.
    Lock<public>(Agent: agent): void = external {}

    # Lock the chest for everyone, and set this chest's default state to Locked.
    LockForAll<public>(): void = external {}

    # Open the chest.
    Open<public>(): void = external {}

    # Triggers whenever the chest is opened, returning the `agent` who opened it
    # if applicable.
    OpenEvent<public>: listenable(?agent) = external {}

    # Close the chest, refresh its loot, and set the chest to its default locked
    # state for everyone.
    #  * The default locked state is initialized by the *Start Locked* user
    #    option and is overridden by *LockForAll* and *UnlockForAll*.
    (/Fortnite.com/Devices/hero_chest_device:)Reset<public>(): void = external {}

    # Unlock the chest for `Agent`. Has no effect if the chest is open.
    Unlock<public>(Agent: agent): void = external {}

    # Unlock the chest for everyone, and set this chest's default state
    # to Unlocked.
    UnlockForAll<public>(): void = external {}

    # Determines the hologram that appears above the chest, as well as the loot
    # the chest contains.
    #  * From low to high, the ranks are C, B, A, and S.
    var ChestRank<public>: hero_chest_rank = external {}

    # Descriptive text shown when interacting while the chest is locked.
    #  * By default, this says 'You cannot open this right now.'.
    var LockedDescription<public>: message = external {}

    # Main text shown when interacting while the chest is locked.
    #  * The default is 'Rank X Chest' where X is the value of *Rank*.
    var LockedLabel<public>: message = external {}

    # Additional text shown when interacting while the chest is locked.
    #  * By default, this says 'Unable to open'.
    var LockedSublabel<public>: message = external {}

    # Whether to show the rank hologram while the chest is closed.
    var ShowHologram<public>: logic = external {}
  }

  hero_chest_rank<public> := enum<open> {
    A

    B

    C

    S
  }

  # Used to apply a temporary hero transformation to a player.
  # The transformation to apply is specified on the device, as are the
  # conditions for when the transformation will end.
  hero_device<public> := class<final><concrete>(creative_device_base) {
    # Applies the hero transformation to the provided `player`.
    # If the provided `player` does not pass the device's filter settings, or if
    # another transformation is already present and the device's *Stomp Existing
    # Transformation* option is set to false, the transformation will not
    # be applied.
    ApplyTransformation<public>(Player: player): void = external {}

    # Signaled when a hero transformation from this device is successfully
    # applied to `player`.
    ApplyTransformationEvent<public>: listenable(player) = external {}

    # Succeeds if the provided `player` has a hero transformation applied from
    # this device.
    IsTransformationApplied<public>(Player: player)<transacts><decides>: void = external {}

    # Removes the transformations applied by this device, if it exists, from
    # all players
    RemoveAllMyTransformations<public>(): void = external {}

    # Removes any applied hero transformations from `player`.
    # Includes hero transformations applied by any hero device instance.
    RemoveAnyTransformation<public>(Player: player): void = external {}

    # Removes the transformation applied by this device, if it exists, from the
    # provided `player`.
    RemoveTransformation<public>(Player: player): void = external {}

    # Signaled when a transformation applied by this device on `player`
    # is removed.
    # Removal can occur from calling the *Remove Transformation* function, or
    # from getting replaced by another transformation.
    # This event will not trigger if the transformation is ended due to outlined
    # conditions or elimination.
    RemoveTransformationEvent<public>: listenable(player) = external {}

    # Signaled when a transformation applied by this device on `player` ends.
    # The second optional `agent` describes who ended the transformation if
    # ended by elimination.
    # The conditions outlining when a transformation will end are set in the
    # device's user options.
    TransformedPlayerEliminateEvent<public>: listenable(tuple(player, ?agent)) = external {}
  }

  # The hiding prop device can be used to give players a place to hide, or to
  # allow players a special way to commence a Hidden Travel to another
  # Hiding prop.
  hiding_prop_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Signaled when a player hides in this Hiding prop.
    BeginPlayerHideEvent<public>: listenable(player) = external {}

    # Disable this device.
    #  When this device is disabled, it cannot be interacted with.
    Disable<override>(): void = external {}

    # Eject all players hiding in this hiding prop.
    #  Returns an array of all players that were ejected.
    EjectAllHiddenPlayers<public>(): []player = external {}

    # Eject a specific player from this hiding prop.
    EjectHiddenPlayer<public>(Player: player)<transacts><decides>: void = external {}

    # Enable this device.
    #  When this device is enabled, it can be interacted with.
    Enable<override>(): void = external {}

    # Signaled when a player stops hiding in this hiding prop.
    EndPlayerHideEvent<public>: listenable(player) = external {}

    # Hides all players within the provided meters of a hiding prop.
    #  Returns an array of all players that were hidden.
    #  This event will not allow more players than is specified in
    #  'MaxNumberOfOccupants' to be hidden in this device.
    HideNearbyPlayers<public>(DistanceInMeters: float): []player = external {}

    # Succeeds if the object is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Signaled when a hidden travel completes to another hiding prop.
    PlayerHiddenTravelEvent<public>: listenable(tuple(player, hiding_prop_device)) = external {}

    # This value maps to the 'Attempt No Repeat Destinations' user option.
    #  If this is set to On, the prop will avoid sending a player to the
    #  previous hiding prop twice in a row, unless there is no other hiding
    #  prop available.
    #  Modifying this value will take effect the next time a player attempts a
    #  hidden travel.
    #  Leaving this value unset means that this hiding_prop_device will not be
    #  able to initiate hidden travel.
    var AttemptNoRepeatDestinations<public>: logic = external {}

    # This value maps to the 'Block Hide Time' user option.
    #  When a player leaves the prop, this determines the amount of time another
    #  player must wait before they can hide in the prop.
    #  Modifying this value will not affect any player who is currently blocked
    #  from hiding, but will affect all players who eject from the hiding prop
    #  after it has been modified.
    var BlockHideTime<public>: float = external {}

    # This value controls whether or not Hidden Travel is enabled or disabled
    #  Modifying this value will take effect the next time a player attempts a
    #  hidden travel.
    var EnableHiddenTravel<public>: logic = external {}

    # This value maps to the 'Hidden Travel Group' user option.
    #  To make use of the hidden travel feature, you must assign this hiding
    #  prop to a Hidden Travel Group.
    #  Modifying this value will take effect the next time a player attempts a
    #  hidden travel.
    #  Leaving this value unset will make it so other hiding_prop_device are
    #  ineligible to travel to this one.
    var HiddenTravelGroup<public>: ?int = external {}

    # This value maps to the 'Hidden Travel Target Group' user option.
    #  Determines which group of hiding props can be targeted as a hidden
    #  travel destination.
    #  You can set this to the same value as the Hidden Travel Group option, or
    #  if you have multiple groups of hiding props you can target a
    #  different group.
    #  Modifying this value will take effect the next time a player attempts a
    #  hidden travel.
    #  Leaving this value unset means that this hiding_prop_device will not be
    #  able to cause a Hidden Travel when players hide inside of it.
    var HiddenTravelTargetGroup<public>: ?int = external {}

    # This value maps to the 'Max Hiding Time' user option.
    #  Sets a maximum amount of time a player can hide in the prop before
    #  being ejected.
    #  Setting this value to False will disable any limit to how long a player
    #  can hide.
    #  Modifying this value will instantly take effect, if any players hiding
    #  are now exceeding the Max Hiding time, they will be immediately ejected.
    var MaxHideTime<public>: ?float = external {}

    # This value maps to the 'Max Number Of Occupants' user option.
    #  Determines how many players can hide in this prop at one time.
    #  Modifying this value will not eject any players who are currently hiding,
    #  but will otherwise take effect immediately.
    var MaxNumberOfOccupants<public>: int = external {}

    # This value maps to the 'Should Wobble While Hiding' user option.
    #  Modifying this value will take effect the next time a player hides inside
    #  of this device.
    #  By default, the prop alerts other players with sound and animation that a
    #  player is hiding in the prop. Set this to Off to disable these effects.
    var ShouldWobbleWhileHiding<public>: logic = external {}
  }

  # A strange organic object that may have something or someone inside of it.
  hive_stash_device<public> := class<final><concrete>(creative_device_base, enableable, healthful) {
    # Clear the link between the hive stash and a spawner device.
    ClearSpawnerLink<public>(): void = external {}

    # Disable the device, preventing players from interacting with it. Changes
    # to health and state, such as those caused by damage, can still be applied.
    Disable<override>(): void = external {}

    # Enable the device, allowing players to interact with it.
    Enable<override>(): void = external {}

    # Get the device's current health.
    GetHealth<override>()<transacts>: float = external {}

    # Get the device's current maximum health.
    GetMaxHealth<override>()<transacts>: float = external {}

    # Succeeds if the device currently has a linked spawner, fails otherwise.
    HasLinkedSpawner<public>()<transacts><decides>: void = external {}

    # Succeeds if the device is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Succeeds if the hive stash is currently open, fails otherwise.
    IsOpen<public>()<transacts><decides>: void = external {}

    # Open the hive stash. If a spawner is linked, trigger it and rescue the
    # resulting `agent` from the hive stash.
    #  * When the `agent` is rescued, if `ShouldPlayRescuedAnimation` is `true`,
    #    they will play a short animation to get off the hive stash.
    Open<public>(): void = external {}

    # Triggers whenever the hive stash is opened, returning the instigating
    # `agent` if applicable.
    OpenEvent<public>: listenable(?agent) = external {}

    # Teleport `Agent` to the hive stash. If `ShouldPlayRescuedAnimation` is
    # `true`, they will play a short animation to get off the hive stash.
    #  * If the hive stash is closed, it will burst open first, ignoring a
    #    linked spawner. This will not clear a linked spawner.
    #  * Has no effect if `Agent` cannot be teleported for any reason, such as
    #    not being in the game anymore.
    RescueAgent<public>(Agent: agent): void = external {}

    # Triggers when the rescue animation ends.
    #  * Returns the rescued `agent`.
    RescueAnimationEndEvent<public>: listenable(agent) = external {}

    # Triggers whenever an `agent` is rescued, either by the hive stash opening
    # with a linked spawner, or by calling `RescueAgent` while the hive stash
    # is closed.
    #  * Returns the rescued `agent`.
    RescueEvent<public>: listenable(agent) = external {}

    # Reset the hive stash. This closes it, sets it to full health, and sets
    # `ShouldPlayRescuedAnimation`, `CanBeDamaged`, `CanDropItems`,
    # `InteractTextOverride`, and `HiveStashStyle` to their initial values.
    #  * This can also clear the link to a spawner depending
    #    on `ShouldKeepLinkOnReset`.
    #  * The hive stash will not reset if the rescue animation is
    #    currently playing.
    (/Fortnite.com/Devices/hive_stash_device:)Reset<public>(): void = external {}

    # Set the device's current health.
    SetHealth<override>(Health: float)<transacts>: void = external {}

    # Link the hive stash to `GuardSpawner`. This overrides the hive stash's
    # existing link if one exists.
    #  * If the hive stash opens with a linked spawner, trigger the spawner and
    #    rescue the resulting `agent` from the hive stash.
    #  * The rescued `agent` respects its spawner's events, functions, spawn
    #    count, and spawn limits.
    SetLinkedSpawner<public>(GuardSpawner: guard_spawner_device): void = external {}

    # Link the hive stash to `NPCSpawner`. This overrides the hive stash's
    # existing link if one exists.
    #  * If the hive stash opens with a linked spawner, trigger the spawner and
    #    rescue the resulting `agent` from the hive stash.
    #  * The rescued `agent` respects its spawner's events, functions, spawn
    #    count, and spawn limits.
    SetLinkedSpawner<public>(NPCSpawner: npc_spawner_device): void = external {}

    # If `Agent` was spawned by a `guard_spawner_device` or
    # `npc_spawner_device`, link the hive stash to that spawner. This overrides
    # the hive stash's existing link if one exists.
    #  * Fails if `Agent` is not from a `guard_spawner_device` or
    #    `npc_spawner_device`, or if `Agent` was already eliminated.
    #  * If the hive stash opens with a linked spawner, trigger the spawner and
    #    rescue the resulting `agent` from the hive stash.
    #  * The rescued `agent` respects its spawner's events, functions, spawn
    #    count, and spawn limits.
    SetLinkedSpawnerFromAgent<public>(Agent: agent)<transacts><decides>: void = external {}

    # Set the device's current maximum health.
    SetMaxHealth<override>(MaxHealth: float)<transacts>: void = external {}

    # Whether the hive stash can be damaged.
    #  * `true` by default.
    var CanBeDamaged<public>: logic = external {}

    # Whether the hive stash drops items when opened. This can happen in
    # addition to an `agent` being rescued.
    #  * `true` by default.
    var CanDropItems<public>: logic = external {}

    # Determines what players can see inside the hive stash, as well as its
    # interaction text. This does not affect what comes out of the hive stash
    # when it opens.
    # See `SetLinkedSpawner` and `SetLinkedSpawnerFromAgent` for
    # more information.
    #  * `Empty` shows nothing and says `Break Open`.
    #  * `Loot` shows a chest and says `Break Open`.
    #  * `Trapped` shows a floating character and says `Rescue`.
    var HiveStashStyle<public>: hive_stash_style = external {}

    # If set, this overrides the text shown when interacting while the hive
    # stash is closed.
    var InteractTextOverride<public>: message = external {}

    # Whether to keep or clear a spawner link when `Reset` is called. Links can
    # always be cleared with `ClearSpawnerLink`.
    #  * `true` by default.
    var ShouldKeepLinkOnReset<public>: logic = external {}

    # Whether an `agent` spawned from registered data or teleported by
    # `FreeAgent` plays a short animation to get them off the hive stash.
    #  * The animation may not work properly on skeletons other than the average
    #    player skeleton.
    #  * `true` by default.
    var ShouldPlayRescuedAnimation<public>: logic = external {}
  }

  hive_stash_style<public> := enum<open> {
    Empty

    Loot

    Trapped
  }

  # Used to create a holographic screen that displays a clock or other
  # curated images.
  holoscreen_device<public> := class<final><concrete>(creative_device_base) {}

  # Used to show or hide parts of the HUD for players or teams. Use this with
  # other devices such as the `hud_message_device`, `map_indicator_device`, and
  # `billboard_device` to control exactly how much information players can see
  # during a game, as well as how and when they see that information.
  hud_controller_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Resets the *Affected Class* option to its starting value.
    ResetAffectedClass<public>(): void = external {}

    # Resets the *Affected Team* option to its starting value.
    ResetAffectedTeam<public>(): void = external {}

    # Sets the *Affected Class* option to `Agent`'s class.
    UpdateAffectedClass<public>(Agent: agent): void = external {}

    # Sets the *Affected Team* option to `Agent`'s team.
    UpdateAffectedTeam<public>(Agent: agent): void = external {}
  }

  # Used to show custom HUD messages to one or more `agent`s.
  hud_message_device<public> := class<final><concrete>(creative_device_base) {
    # Clears all queued *Messages* from all players that are affected by this
    # HUD Message Device.
    ClearAllMessages<public>(): void = external {}

    # Called when all queued *Messages* from all players that are affected by
    # this HUD Message Device have been cleared.
    ClearAllMessagesEvent<public>: listenable(agent) = external {}

    # Returns the time (in seconds) for which the HUD message will be displayed.
    # `0.0` means the message is displayed persistently.
    GetDisplayTime<public>()<transacts>: float = external {}

    # Hides the HUD message.
    Hide<public>(): void = external {}

    @available { MinUploadedAtFNVersion := 3100 }
    # Hides the currently set HUD *Message* on `Agent`s screen.
    # Use this when the device is setup to target specific `agent`s.
    Hide<public>(Agent: agent): void = external {}

    # Called when a *Message* has been Hidden on-screen. Returns an `Agent` if
    # it was Hidden from a specified `Agent`'s screen.
    HideMessageEvent<public>: listenable(agent) = external {}

    # Sets the time (in seconds) the HUD message will be displayed. `0.0` will
    # display the HUD message persistently.
    SetDisplayTime<public>(Time: float): void = external {}

    # Sets the *Message* to be displayed when the HUD message is activated.
    # `Text` is clamped to 150 characters.
    SetText<public>(Text: message): void = external {}

    # Shows the currently set *Message* HUD message on screen. Will replace any
    # previously active message.
    Show<public>(): void = external {}

    # Shows the currently set HUD *Message* on `Agent`s screen. Will replace any
    # previously active message.
    # Use this when the device is setup to target specific `agent`s.
    Show<public>(Agent: agent): void = external {}

    # Displays a Custom message to a specific *Agent* that you define.Setting
    # *DisplayTime* to `0.0` will display the HUD message persistently.If not
    # defined, or less than `0.0` the message will show for the time set on
    # the device.
    Show<public>(Agent: agent, Message: message, ?DisplayTime: float = external {}): void = external {}

    # Displays a Custom message that you define for all PlayersSetting
    # *DisplayTime* to `0.0` will display the HUD message persistently.If not
    # defined, or less than `0.0` the message will show for the time set on
    # the device.
    Show<public>(Message: message, ?DisplayTime: float = external {}): void = external {}

    # Called when a *Message* has been Shown on-screen. Returns an `Agent` if it
    # was Shown on a specified `Agent`'s screen.
    ShowMessageEvent<public>: listenable(agent) = external {}
  }

  # Used to listen for the player activating or releasing certain inputs.
  # The input is defined by the *Input* option.
  # Players can configure the key for the input in the Creative Input Actions
  # section of the Keyboard Settings.
  input_trigger_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    # A disabled Input Trigger will not listen for inputs
    # and will never show on the HUD.
    Disable<public>(): void = external {}

    # Enables this device.
    # An Input Trigger will listen for inputs from players that meet the
    # device requirements.
    Enable<public>(): void = external {}

    # Succeeds if `Agent` is currently holding the input.
    IsHeld<public>(Agent: agent)<transacts><decides>: void = external {}

    # Signaled when the tracked input is pressed by an `agent`.
    # Sends the `agent` that pressed the input.
    PressedEvent<public>: listenable(agent) = external {}

    # Adds `Agent` to the registered player list.
    # *Registered Player Behavior* determines whether registered players meet
    # the device requirements.
    Register<public>(Agent: agent): void = external {}

    # Signaled when the tracked input is released by an `agent`.
    # Sends the `agent` that released the input.
    # Sends the `float` duration that the input was held.
    ReleasedEvent<public>: listenable(tuple(agent, float)) = external {}

    # Removes `Agent` from the registered player list.
    # *Registered Player Behavior* determines whether registered players meet
    # the device requirements.
    Unregister<public>(Agent: agent): void = external {}

    # Clears the list of registered players.
    # *Registered Player Behavior* determines whether registered players meet
    # the device requirements.
    UnregisterAll<public>(): void = external {}
  }

  # Used to grant items to
  # `agent`s. Items can either be dropped at the `agent`'s location or added
  # directly to their inventory.
  item_granter_device<public> := class<final><concrete>(creative_device_base) {
    # Clears saved data for `Agent`, preventing them from receiving items while
    # offline. This only works when *Grant While Offline* is set to *Yes*.
    ClearSaveData<public>(Agent: agent): void = external {}

    # Cycles to the next item. If *Grant on Cycle* is set `Agent` will be
    # granted the item.
    CycleToNextItem<public>(Agent: agent): void = external {}

    # Cycles to the previous item. If *Grant on Cycle* is set `Agent` will be
    # granted the item.
    CycleToPreviousItem<public>(Agent: agent): void = external {}

    # Cycles to a random item. If *Grant on Cycle* is set `Agent` will be
    # granted the item.
    CycleToRandomItem<public>(Agent: agent): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Returns the number of items this Item Granter will award for the item at
    # the specified `Index`.
    # This will return 0 if `Index` is invalid.
    # If *Cycle Behavior* is *Stop*, `Index` is clamped to the number of items
    # in the Item Granter.
    #  If *Cycle Behavior* is *Wrap*, `Index` is modulo'd to the number of items
    #  in the Item Granter.
    GetItemGrantCountAtIndex<public>(Index: int)<transacts>: int = external {}

    # Returns the current Item Index that this device will grant when activated.
    GetItemIndex<public>()<transacts>: int = external {}

    # Grants an item to `Agent`.
    GrantItem<public>(Agent: agent): void = external {}

    @available { MinUploadedAtFNVersion := 3100 }
    # Grants an item at a specific `ItemIndex` to an `Agent`.
    #  `Index` should be between `0` and the available item count - 1.
    #  If Value is out of bounds, which item is granted is determined by
    #  *Cycle Behavior*.
    GrantItemIndex<public>(Agent: agent, ItemIndex: int): void = external {}

    @available { MinUploadedAtFNVersion := 3100 }
    # Grants an item at a specific `ItemIndex` to all players.
    #  Only functions when *Receiving Players* is set to *All* or *Team Index*.
    #  `Index` should be between `0` and the available item count - 1.
    #  If Value is out of bounds, which item is granted is determined by
    #  *Cycle Behavior*.
    GrantItemIndex<public>(ItemIndex: int): void = external {}

    # Grants an item without requiring an agent reference.
    #  This only works when *Receiving Players* is set to *All* or *Team Index*.
    GrantItemToAll<public>(): void = external {}

    # Signaled when an item is granted to an `agent`.
    # Sends the `agent` that was granted the item, as well as the number of
    # items granted.
    GrantItemWithCountEvent<public>: listenable(tuple(agent, int)) = external {}

    # Signaled when an item is granted to an `agent`.
    # Sends the `agent` that was granted the item.
    ItemGrantedEvent<public>: listenable(agent) = external {}

    # Restocks this device back to its starting inventory count.
    RestockItems<public>(): void = external {}

    # Sets the number of items this Item Granter will award for the item at the
    # specified `ItemIndex`.
    # `Count` must be greater than 0.
    # If *Cycle Behavior* is *Stop*, `ItemIndex` is clamped to the number of
    # items in the Item Granter.
    #  If *Cycle Behavior* is *Wrap*, `ItemIndex` is modulo'd to the number of
    #  items in the Item Granter.
    SetItemGrantCountAtIndex<public>(ItemIndex: int, Count: int): void = external {}

    # Sets the next item to be granted.
    #  * `Index` should be between `0` and the available item count - 1.
    #  * Calling `SetNextItem` with an invalid index will do nothing.
    SetNextItem<public>(Index: int): void = external {}

    # Gets or sets the default number of items that will be awarded for all
    # items in the Item Granter that have not been overwritten.
    # `Count` must be greater than 0.
    var DefaultItemCount<public>: int = external {}
  }

  # Verse path: /Fortnite.com/Devices
  # Allows pickup items to be placed in the world..
  item_placer_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Used to cause `agent`s to drop or lose items from their inventory. For
  # example, if an `agent` is *Down But Not Out*, they could drop items from
  # their inventory, and other `agent`s could then pick up those items.
  item_remover_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Remove items from `Agent`s inventory. The items that are removed can be
    # configured using *Affected Items*.
    Remove<public>(Agent: agent): void = external {}
  }

  # Verse path: /Fortnite.com/Devices
  # Allows the item shop to be opened when activated
  item_shop_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Used to configuration and spawn items that players can pick up and use.
  item_spawner_device<public> := class<final><concrete>(base_item_spawner_device) {
    # Cycles device to next configured item.
    CycleToNextItem<public>(): void = external {}

    # Returns device *Respawn Item on Timer* option (see `SetTimeBetweenSpawns`)
    GetEnableRespawnTimer<public>()<transacts>: logic = external {}

    # Returns the *Time Between Spawns* (in seconds) after an item is collected
    # before the next is spawned, if this device has *Respawn Item on Timer*
    # enabled (see `SetEnableRespawnTimer`)
    GetTimeBetweenSpawns<public>()<transacts>: float = external {}

    # Sets device *Respawn Item on Timer* option (see `SetTimeBetweenSpawns`)
    SetEnableRespawnTimer<public>((local:)Respawn: logic): void = external {}

    # Sets the *Time Between Spawns* (in seconds) after an item is collected
    # before the next is spawned, if this device has *Respawn Item on Timer*
    # enabled (see `SetEnableRespawnTimer`)
    SetTimeBetweenSpawns<public>(Time: float): void = external {}

    # Spawns the current item.
    SpawnItem<public>(): void = external {}
  }

  # Used to customize the state and accessibility of doors. `lock_device` only
  # works with assets that have a door attached.
  lock_device<public> := class<final><concrete>(creative_device_base) {
    # Closes the door. `Agent` is the instigator of the action.
    Close<public>(Agent: agent): void = external {}

    # Locks the door. `Agent` is the instigator of the action.
    Lock<public>(Agent: agent): void = external {}

    # Opens the door. `Agent` is the instigator of the action.
    Open<public>(Agent: agent): void = external {}

    # Toggles between `Lock` and `Unlock`. `Agent` is the instigator of
    # the action.
    ToggleLocked<public>(Agent: agent): void = external {}

    # Toggles between `Open` and `Close`. `Agent` is the instigator of
    # the action.
    ToggleOpened<public>(Agent: agent): void = external {}

    # Unlocks the door. `Agent` is the instigator of the action.
    Unlock<public>(Agent: agent): void = external {}
  }

  # Used to control the behavior of the map & minimap.
  # Activation for a given `agent` can occur automatically via the device's
  # *Activate Automatically* user option, by the `agent` entering and exiting
  # the device's volume if using the *Activate on Trigger* user option, or via
  # events from other devices or verse.
  # When more than one map controller is activated for a given `agent`, the one
  # with the highest *Map Priority* user option applies.
  map_controller_device<public> := class<final><concrete>(creative_device_base) {
    # Adds the map controller to all `agent`s in the experience.
    # If multiple map controllers are active for an `agent`, the one with the
    # highest *Map Priority* is used.
    Activate<public>(): void = external {}

    # Adds the map controller to the provided `Agent`'s map controller stack.
    # If multiple map controllers are active for an `agent`, the one with the
    # highest *Map Priority* is used.
    Activate<public>(Agent: agent): void = external {}

    # Removes the map controller from all `agent`s in the experience.
    # The next highest priority active map controller will be used, or if none
    # exists, the default behavior will be restored.
    Deactivate<public>(): void = external {}

    # Removes the map controller from the provided `Agent`'s map
    # controller stack.
    # The next highest priority active map controller will be used, or if none
    # exists, the default behavior will be restored.
    Deactivate<public>(Agent: agent): void = external {}

    # Disables the device.
    # Disabling the device will deactivate it for all `agents` in the
    # experience, turn off the trigger functionality, and prevent it from
    # responding to events.
    Disable<public>(): void = external {}

    # Enables the device.
    # Enabling the device will allow it to be activated, both by incoming
    # events, and by trigger if using *Activate on Trigger*.
    Enable<public>(): void = external {}

    # Returns the *Capture Box Size* (in meters).
    GetCaptureBoxSize<public>()<transacts>: float = external {}

    # Sets the *Capture Box Size* (in meters).
    # *Capture Box Size* refers to the length and width of the area used for
    # both the map capture image as well as the activation trigger.
    # Value is clamped between `25.0` and `2500.0` meters.
    SetCaptureBoxSize<public>(Size: float): void = external {}
  }

  # Used to create custom points of interest and markers on the minimap and
  # overview map.
  map_indicator_device<public> := class<final><concrete>(creative_device_base) {
    # Activates an objective pulse at `Agent`'s location pointing toward
    # this device.
    ActivateObjectivePulse<public>(Agent: agent): void = external {}

    # Deactivates the objective pulse at `Agent`'s location.
    DeactivateObjectivePulse<public>(Agent: agent): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Used to take players to different islands and to link experiences together.
  matchmaking_portal_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Results for `MoveTo`.
  move_to_result<public> := enum {
    # The destination has been reached.
    DestinationReached

    # The destination will not be reached. See debug log in UEFN for more info.
    WillNotReachDestination
  }

  # Used to temporarily modify the speed of `agent`s and vehicles.
  movement_modulator_device<public> := class<final><concrete>(creative_device_base) {
    # Activates this device's movement effect on `Agent`.
    Activate<public>(Agent: agent): void = external {}

    # Signaled when this device is activated by an `agent`.
    # Sends the `agent` that activated this device.
    ActivationEvent<public>: listenable(agent) = external {}

    # Applies the provided `SpeedEffect` to the `Agent`.
    ApplyMovementSpeed<public>(Agent: agent, MovementSpeed: movement_modulator_speed): void = external {}

    # Clears movement speed effects from the provided `Agent` applied by
    # this device.
    # This does not affect velocity or impulses.
    ClearMovementSpeed<public>(Agent: agent): void = external {}

    # Removes the movement effect from `Agent`.
    Deactivate<public>(Agent: agent)<transacts>: void = external {}

    # Removes the movement effect from all Agents.
    DeactivateForAll<public>()<transacts>: void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Changes the color of the device`s base. A color with a `NaN`, `Inf` or
    # `-Inf` channel is ignored.
    var BaseColor<public>: color = external {}

    # Determines if the device`s base has collision. Only affects collision
    # if visible.
    var DoesBaseCollide<public>: logic = external {}

    # The impulse effect that is applied to an agent who steps on the device.
    # If a value is not specified, no impulse is applied.
    var Impulse<public>: ?movement_modulator_impulse = external {}

    # The time, in seconds, after the device is activated before it can be
    # activated again.
    # A negative value means that the device never resets.
    var ResetDelay<public>: float = external {}

    # Determines if non-player agents who step on the device`s base can activate
    # the device.
    var ShouldAffectNPCs<public>: logic = external {}

    # Determines if players who step on the device`s base can activate
    # the device.
    var ShouldAffectPlayers<public>: logic = external {}

    # Determines if audio and visual effects are applied to agents when the
    # device is activated.
    var ShouldPlayActivateEffects<public>: logic = external {}

    # Determines if the VFX are visible.
    var ShouldPlayBaseVisualEffects<public>: logic = external {}

    # Determines if the base is visible.
    var ShouldShowBase<public>: logic = external {}

    # The speed multiplier and duration effect that is applied to the agent or
    # piloted vehicle when the device is stepped on.
    # If false, no speed effect is applied.
    var Speed<public>: ?movement_modulator_speed = external {}
  }

  # Used by `movement_modulator_device.Impulse` to set the impulse effect.
  movement_modulator_impulse<public> := class {
    # An impulse applied relative to the forward of the device or agent, as
    # defined by `ShouldUseInstigatorForward`. Only forward and up are applied.
    var Impulse<public>: (/Verse.org/SpatialMath:)vector3 = external {}

    # Determines if the `Impulse.Up` applies to physical creative_props.
    var ShouldApplyUpwardImpulseToProps<public>: logic = external {}

    # If true, `Impulse` is applied relative to the instigator`s forward.
    # If false, `Impulse` is applied relative to the device`s forward.
    var ShouldUseInstigatorForward<public>: logic = external {}
  }

  # Used by `movement_modulator_device.Speed` to set the speed multiplier and
  # duration of the speed effect.
  movement_modulator_speed<public> := class {
    # The time, in seconds, the speed effect lasts on the agent.
    var Duration<public>: float = external {}

    # The `SpeedMultiplier` value that is applied to the default speed of the
    # affected agent on activation.
    # An agent under the effects of the device will not have the new value
    # applied, if this changes.
    var SpeedMultiplier<public>: float = external {}
  }

  # Used to specify a zone where custom gameplay effects can be applied (e.g.
  # gravity, no build, no weapons).
  mutator_zone_device<public> := class<final><concrete>(effect_volume_device) {
    # Signaled when an `agent` in this zone begins emoting. This will not signal
    # if the `agent` is on the *Safe Team* or if *Affects Players* is disabled.
    # Sends the `agent` that started emoting.
    AgentBeginsEmotingEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` in this zone ends emoting. This will not signal
    # if the `agent` is on the *Safe Team* or if *Affects Players* is disabled.
    # Sends the `agent` that stopped emoting.
    AgentEndsEmotingEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` enters this zone.
    # Sends the `agent` entering this zone.
    AgentEntersEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` exits this zone.
    # Sends the `agent` exiting this zone.
    AgentExitsEvent<public>: listenable(agent) = external {}

    # Returns an array of agents that are currently occupying the volume.
    GetAgentsInVolume<public>()<reads>: []agent = external {}

    # Is true when `Agent` is in the zone.
    IsInVolume<public>(Agent: agent)<transacts><decides>: void = external {}

    # Updates *Selected Class* to `Agent`'s class.
    UpdateSelectedClass<public>(Agent: agent): void = external {}

    # Updates *Selected Team* to `Agent`'s team.
    UpdateSelectedTeam<public>(Agent: agent): void = external {}
  }

  # Used to create an environmental prop that applies Nitro to those around it
  # when it is destroyed.
  nitro_barrel_spawner_device<public> := class<final><concrete>(creative_device_base) {
    # Allows the barrel to respawn after it explodes, waiting
    # *RespawnDelay* seconds.
    AllowRespawn<public>(): void = external {}

    # Disables and hides the barrel.Disabling the device will remove an existing
    # barrel and reset the respawn delay.
    Disable<public>(): void = external {}

    # Prevents the barrel from respawning.The *RespawnDelay* countdown will not
    # start. If the countdown has already started, the barrel will not respawn
    # when it ends.
    DisallowRespawn<public>(): void = external {}

    # Enables and shows the barrel.Enabling the device when it's disabled will
    # spawn a new barrel.
    Enable<public>(): void = external {}

    # Triggers when the barrel explodes after being launched. Sends the
    # launching `agent`.If the launcher is a non-agent, sends `false`.
    ExplodedEvent<public>: listenable(?agent) = external {}

    # Returns the force multiplier to launch the barrel.
    GetLaunchForceMultiplier<public>(): float = external {}

    # Returns the delay between exploding and respawning (if allowed),
    # in seconds.
    GetRespawnDelay<public>(): float = external {}

    # Succeeds if the barrel is enabled and visible.
    IsEnabled<public>()<transacts><decides>: void = external {}

    # Succeeds if the barrel has respawn allowed.
    IsRespawnAllowed<public>()<transacts><decides>: void = external {}

    # Triggers when an `agent` launches the barrel. Sends the launching
    # `agent`.If the launcher is a non-agent, sends `false`.
    LaunchedEvent<public>: listenable(?agent) = external {}

    # Sets the multiplier applied to the force used when launching.This is
    # clamped between `0.25` and `2.0`.
    SetLaunchForceMultiplier<public>(LaunchForceMultiplier: float): void = external {}

    # Sets the delay time to respawn the barrel, clamped between `0.0` and
    # `1000.0` seconds.This will override the delay timer if set during the
    # delay countdown.
    SetRespawnDelay<public>(RespawnDelay: float): void = external {}
  }

  # Use to create a flaming hoop that accelerates and applies nitro to players
  # and vehicles.
  nitro_hoop_device<public> := class<final><concrete>(creative_device_base) {
    # Allow the device to enter the cooldown state after a player or vehicle
    # triggers it.
    AllowCooldown<public>(): void = external {}

    # Triggers when the device enters the cooldown state, becoming disabled.
    # This is not triggered by manually calling `Disable`.
    CooldownStartEvent<public>: listenable(tuple()) = external {}

    # Disable the device. This causes the device to enter the cooldown state
    # until the device is re-enabled by `Enable`, `DisallowCooldown`,
    # or `Enable on Phase`.
    Disable<public>(): void = external {}

    # Prevent the device from entering the cooldown state after use. Until
    # `AllowCooldown` is called, triggering the device will not begin cooldown.
    # If the device is currently in the cooldown state, this ends the cooldown
    # state and re-enables the device.
    DisallowCooldown<public>(): void = external {}

    # Enable the device. If the device is currently in the cooldown state, this
    # also ends the cooldown state.
    Enable<public>(): void = external {}

    # Triggers when the device becomes enabled after being disabled, potentially
    # through the cooldown state.
    EnabledEvent<public>: listenable(tuple()) = external {}

    # Return the duration of the cooldown delay in seconds. This is the delay
    # between triggering a cooldown and entering the cooldown phase.
    GetCooldownDelay<public>(): float = external {}

    # Return the default duration of the cooldown state in seconds.
    GetDefaultCooldownDuration<public>(): float = external {}

    # Succeeds if the device is currently enabled.
    # The device is not enabled if it is in the cooldown state, or has otherwise
    # been manually disabled.
    IsEnabled<public>()<transacts><decides>: void = external {}

    # Triggers when a player triggers the device.
    # Sends the triggering `agent`.
    PlayerTriggeredEvent<public>: listenable(agent) = external {}

    # Set the duration of the cooldown delay to `Seconds`. This is the delay
    # between triggering a cooldown and entering the cooldown phase.
    #  * The cooldown delay does not apply to cooldowns triggered by
    #    *StartCooldown* or *Disable*.
    #  * `Seconds` is clamped between `0.0` and `5.0`.
    SetCooldownDelay<public>(Seconds: float): void = external {}

    # Set the default duration of the cooldown state to `Seconds`.
    #  * `Seconds` is clamped between `1.0` and `60.0`.
    SetDefaultCooldownDuration<public>(Seconds: float): void = external {}

    # Enter the cooldown state for `Seconds` seconds. If the device is already
    # in the cooldown state, re-enable it after `Seconds` seconds.
    # `Seconds` is clamped to a minimum of `1.0`.
    StartCooldown<public>(Seconds: float): void = external {}

    # Triggers when a vehicle triggers the device.
    # Sends the driver as the triggering `agent`. If the vehicle has no driver
    # then `false` is returned.
    VehicleTriggeredEvent<public>: listenable(?agent) = external {}
  }

  using { /Fortnite.com/Assets }
  # Used to spawn NPCs made with Character Definition asset.
  npc_spawner_device<public> := class<final><concrete>(creative_device_base) {
    # Despawns all characters. If set, `Instigator` will be considered as the
    # eliminator of those characters.
    DespawnAll<public>(Instigator: ?agent): void = external {}

    # Disables this device. Characters will despawn if *Despawn AIs When
    # Disabled* is set.
    Disable<public>(): void = external {}

    # Signaled when a character is eliminated.
    # `Source` is the `agent` that eliminated the character. If the character
    # was eliminated by a non-agent then `Source` is 'false'.
    # `Target` is the character that was eliminated.
    EliminatedEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Enables this device. Characters will start to spawn.
    Enable<public>(): void = external {}

    # Get all agents created by this device.
    GetAgents<public>()<transacts>: []agent = external {}

    # Resets the spawn count allowing spawning of a new batch of characters.
    (/Fortnite.com/Devices/npc_spawner_device:)Reset<public>(): void = external {}

    # Set the NPC character definition to use. Fails if the character type is
    # different from one in the current definition.
    SetNPCCharacterDefinition<public>(
      CharacterDefinition: npc_character_definition
    )<transacts><decides>: void = external {}

    # Tries to spawn a character.
    Spawn<public>(): void = external {}

    # Spawn a NPC at the given position. When Rotation is not provided, it will
    # default to the Device`s rotation.
    # Returns the agent spawned or false if the device has reached its maximum
    # spawn count.
    # This function is `<suspends>` because it takes time to load the NPC before
    # it can be returned.
    SpawnAt<public>(
      Position: (/Verse.org/SpatialMath:)vector3,
      ?Rotation: ?(/Verse.org/SpatialMath:)rotation = external {}
    )<suspends>: ?agent = external {}

    # Signaled when a character is spawned.
    # Sends the `agent` character who was spawned.
    SpawnedEvent<public>: listenable(agent) = external {}
  }

  # Provides a collection of destructible devices that you can select from to
  # use as objectives in your game.
  objective_device<public> := class<final><concrete>(creative_device_base, healthful, damageable, healable) {
    # Activates an objective pulse at `Agent`'s location pointing toward
    # this device.
    ActivateObjectivePulse<public>(Agent: agent): void = external {}

    Damage<override>(Amount: float): void = external {}

    Damage<override>(Args: damage_args): void = external {}

    DamagedEvent<override>(): listenable(damage_result) = external {}

    # Deactivates the objective pulse at `Agent`'s location.
    DeactivateObjectivePulse<public>(Agent: agent): void = external {}

    # Destroys the objective item. This is done regardless of the visibility or
    # health of the item.
    Destroy<public>(Agent: agent): void = external {}

    # Signaled when this device has been destroyed by an `agent`.
    # Sends the `agent` that destroyed this device.
    DestroyedEvent<public>: listenable(agent) = external {}

    GetHealth<override>()<transacts>: float = external {}

    GetMaxHealth<override>()<transacts>: float = external {}

    Heal<override>(Amount: float): void = external {}

    Heal<override>(Args: healing_args): void = external {}

    HealedEvent<override>(): listenable(healing_result) = external {}

    # Hides this device from the world.
    Hide<public>(): void = external {}

    SetHealth<override>(Health: float)<transacts>: void = external {}

    # Sets the device either invulnerable or damageable
    SetInvulnerable<public>(Invulnerable: logic): void = external {}

    SetMaxHealth<override>(MaxHealth: float)<transacts>: void = external {}

    # Shows this device in the world.
    Show<public>(): void = external {}
  }

  # A boss-like environmental encounter that will attack players with
  # different abilities
  overlord_spire_device<public> := class<final><concrete>(creative_device_base, has_spire_functionality) {
    # Triggers when the Spire becomes activated from players entering
    # the `Activation Distance`
    ActivateEvent<override>: listenable(?agent) = external {}

    # Triggers when the Spire begins charging up its beam attack
    BeginBeamEvent<public>: listenable(tuple()) = external {}

    # Triggers when the Spire starts spawning homing projectiles to fire
    BeginHomingProjectileEvent<public>: listenable(tuple()) = external {}

    # Triggers when the Spire begins to perform the scream.
    BeginScreamEvent<public>: listenable(tuple()) = external {}

    # Triggers when the Spire begins its slam attack
    BeginSlamEvent<public>: listenable(tuple()) = external {}

    # Triggers when the Spire begins trying to recover from the slam attack,
    # when the appendage weakpoint is stuck in the ground.
    BeginSlamRecoverEvent<public>: listenable(tuple()) = external {}

    # Removes the target set from `SetTarget` and allows the Spire to return to
    # its normal targeting pattern
    ClearTarget<public>(): void = external {}

    # Triggers when the Spire becomes deactivated, either from players leaving
    # the `Activation Distance`
    DeactivateEvent<override>: listenable(tuple()) = external {}

    # Sets the Spire's health to zero, destroying it.
    #  *  Does nothing if the Spire has not spawned or is already destroyed.
    Destroy<override>(): void = external {}

    # Triggers when the Spire is destroyed from damage or events
    #  * Includes the `agent` that destroyed it, if any.
    DestroyEvent<override>: listenable(?agent) = external {}

    # Disable the device which causes the Spire to become deactivated, stopping
    # the behaviors and attacks, as well as preventing activation when players
    # are within the `Activation Distance`.
    #  * Does nothing if the Spire is destroyed or already disabled.
    Disable<override>(): void = external {}

    # Enable the device, causing the Spire to become activated when players are
    # within the `Activation Distance`.
    #  * Does nothing if the Spire is destroyed or already enabled.
    Enable<override>(): void = external {}

    # Triggers when the Spire finishes shooting its beam attack
    EndBeamEvent<public>: listenable(tuple()) = external {}

    # Triggers when the last homing projectile has exploded
    EndHomingProjectileEvent<public>: listenable(tuple()) = external {}

    # Triggers when the Spire has finished performing the scream
    EndScreamEvent<public>: listenable(tuple()) = external {}

    # Triggers when the Spire has finished recovering from the slam attack
    EndSlamEvent<public>: listenable(tuple()) = external {}

    # Triggers when the Spire finishes recovering from the slam attack and the
    # appendage weakpoint is no longer stuck in the ground.
    EndSlamRecoverEvent<public>: listenable(tuple()) = external {}

    # Fades out the preview clouds above where the Spire spawns.
    HideClouds<public>(): void = external {}

    # If this Spire is currently activated.
    #  * Succeeds if activated. Fails if deactivated
    #  * An activated will react to enemies and take damage * Becomes activated
    #    from being enabled and players entering the `Activation Distance`
    IsActivated<override>()<transacts><decides>: void = external {}

    # Succeeds if this Spire's health has reached 0. Fails otherwise
    IsDestroyed<override>()<transacts><decides>: void = external {}

    # Succeeds if the device is enabled. Fails if the Spire is disabled. While
    # disabled, the Spire is deactivated and will not react to approaching
    # players, nor take damage.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Succeeds if this Spire is in a spawned state. Fails if the Spire is
    # destroyed or has not spawned.
    IsSpawned<override>()<transacts><decides>: void = external {}

    # Resets the Spire to its initial state.
    (/Fortnite.com/Devices/has_spire_functionality:)Reset<override>(): void = external {}

    # Sets the main target of the Spire, causing the Spire to focus attacks on
    # the 'TargetAgent' while they are within the `Activation Distance`.
    #  * `TargetAgent` is an invalid `agent`, this function will clear
    #    the target.
    SetTarget<public>(TargetAgent: ?agent): void = external {}

    # Fades in the preview clouds above where the Spire spawns.
    ShowClouds<public>(): void = external {}

    # Spawns the Spire, causing it to become visible and enabling collision
    #  *  Does nothing if the Spire is already spawned or destroyed
    Spawn<override>(): void = external {}

    # Triggers when the Spire is spawned, either from players entering the
    # `Activation Distance` or by events.
    SpawnEvent<public>: listenable(tuple()) = external {}

    # Triggers when the Spire's player target is changed to a different player
    TargetChangeEvent<public>: listenable(agent) = external {}

    # Determines the distance where approaching players activate the Spire.
    #  * Values are clamped between `500.0` and `10000.0` cm
    var ActivationDistance<override>: float = external {}

    # Determines the distance/angle that the beam will travel
    #  * Values are clamped between `0.0` and `360.0` degrees
    var BeamArc<public>: float = external {}

    # Determines the amount of time that the Spire must wait to use the beam
    # attack after previously using it
    #  * Values are clamped between `0.0` and `60.0` seconds
    var BeamCooldownTime<public>: float = external {}

    # Determines how much total damage the beam attack does per second
    # to buildings.
    #  * Values are clamped between `0.0` and `1000.0`
    #  * A portion of the damage is applied multiple times per second while a
    #    target is within the beam.
    var BeamDamagePerSecondToBuildings<public>: float = external {}

    # Determines how much total damage the beam attack does per second
    # to creatures.
    #  * Values are clamped between `0.0` and `1000.0`
    #  * A portion of the damage is applied multiple times per second while a
    #    target is within the beam.
    var BeamDamagePerSecondToCreatures<public>: float = external {}

    # Determines how much total damage the beam attack does per second
    # to guards.
    #  * Values are clamped between `0.0` and `1000.0`
    #  * A portion of the damage is applied multiple times per second while a
    #    target is within the beam.
    var BeamDamagePerSecondToGuards<public>: float = external {}

    # Determines how much total damage the beam attack does per second
    # to players.
    #  * Values are clamped between `0.0` and `1000.0`
    #  * A portion of the damage is applied multiple times per second while a
    #    target is within the beam.
    var BeamDamagePerSecondToPlayers<public>: float = external {}

    # Determines how much total damage the beam attack does per second
    # to vehicles.
    #  * Values are clamped between `0.0` and `1000.0`
    #  * A portion of the damage is applied multiple times per second while a
    #    target is within the beam.
    var BeamDamagePerSecondToVehicles<public>: float = external {}

    # Determines how much total damage the beam attack does per second
    # to wildlife.
    #  * Values are clamped between `0.0` and `1000.0`
    #  * A portion of the damage is applied multiple times per second while a
    #    target is within the beam.
    var BeamDamagePerSecondToWildlife<public>: float = external {}

    # Determines how long the Spire takes to complete the beam attack
    #  * Values are clamped between `1.0` and `60.0` seconds
    var BeamDuration<public>: float = external {}

    # The Spire's current health. Clamped between 0 and `MaxHealth`.
    #  * Setting this value does nothing if the Spire is destroyed.
    var Health<override>: float = external {}

    # Determines the amount of time that the Spire must wait to use the homing
    # projectile attack after previously using it
    #  * Values are clamped between `0.0` and `60.0` seconds
    var HomingProjectileCooldownTime<public>: float = external {}

    # Determines how much total damage the homing projectile attack does
    # to creatures.
    #  * Values are clamped between `0.0` and `10000.0`
    var HomingProjectileDamageCreatures<public>: float = external {}

    # Determines how much total damage the homing projectile attack does
    # to buildings.
    #  * Values are clamped between `0.0` and `10000.0`
    var HomingProjectileDamageToBuildings<public>: float = external {}

    # Determines how much total damage the homing projectile attack does
    # to guards.
    #  * Values are clamped between `0.0` and `10000.0`
    var HomingProjectileDamageToGuards<public>: float = external {}

    # Determines how much total damage the homing projectile attack does
    # to players.
    #  * Values are clamped between `0.0` and `10000.0`
    var HomingProjectileDamageToPlayers<public>: float = external {}

    # Determines how much total damage the homing projectile attack does
    # to vehicles.
    #  * Values are clamped between `0.0` and `10000.0`
    var HomingProjectileDamageToVehicles<public>: float = external {}

    # Determines how much total damage the homing projectile attack does
    # to wildlife.
    #  * Values are clamped between `0.0` and `10000.0`
    var HomingProjectileDamageWildlife<public>: float = external {}

    # Determines the maximum speed that homing projectiles can accelerate to.
    #  * Values are clamped between `100.0` and `5000.0` meters per second
    var HomingProjectileMaxSpeed<public>: float = external {}

    # Determines if the Spire is able to use the beam attack. Setting this to
    # false will not interrupt the attack if it is currently in progress.
    var IsBeamAttackEnabled<public>: logic = external {}

    # Determines if the Spire is able to use the homing projectile attack.
    # Setting this to false will not interrupt the attack if it is currently
    # in progress.
    var IsHomingProjectileAttackEnabled<public>: logic = external {}

    # Determines if the Spire is able to perform the scream attack.
    #  * The scream is an ability used when the spire drops below a health
    #    threshold. It performs an animation and events can be hooked up to it
    #    for things like spawning a wave of Guards to fight for it.
    #  * Setting this to false will not interrupt the ability if it is currently
    #    in progress.
    var IsScreamAttackEnabled<public>: logic = external {}

    # Determines if the Spire is able to use the slam attack. Setting this to
    # false will not interrupt the attack if it is currently in progress.
    var IsSlamAttackEnabled<public>: logic = external {}

    # The maximum health of this Spire.
    var MaxHealth<override>: float = external {}

    # Determines the maximum amount of time that the Spire must wait to use
    # another ability after previously using one
    #  * The actual time to wait after each ability is chosen at random between
    #    this value and MinimumTimeBetweenAbilities
    #  * This is effectively a global cooldown across all abilities.
    #  * Values are clamped between `0.0` and `60.0` seconds
    var MaximumTimeBetweenAbilities<public>: float = external {}

    # Determines the minimum amount of time that the Spire must wait to use
    # another ability after previously using one
    #  * The actual time to wait after each ability is chosen at random between
    #    this value and MaximumTimeBetweenAbilities
    #  * This is effectively a global cooldown across all abilities.
    #  * Values are clamped between `0.0` and `60.0` seconds
    var MinimumTimeBetweenAbilities<public>: float = external {}

    # Determines the number of homing projectiles that can be fired per attack.
    #  * Values are clamped between `1` and `20` projectiles
    var NumberOfHomingProjectiles<public>: int = external {}

    # Determines if a Spire-specific icon should be displayed on the map while
    # the Spire is spawned
    var ShowMapIcon<override>: logic = external {}

    # Determines how much total damage the slam attack does to creatures.
    #  * Values are clamped between `0.0` and `10000.0`
    var SlamAttackDamageCreatures<public>: float = external {}

    # Determines how much total damage the slam attack does to buildings.
    #  * Values are clamped between `0.0` and `10000.0`
    var SlamAttackDamageToBuildings<public>: float = external {}

    # Determines how much total damage the slam attack does to guards.
    #  * Values are clamped between `0.0` and `10000.0`
    var SlamAttackDamageToGuards<public>: float = external {}

    # Determines how much total damage the slam attack does to players.
    #  * Values are clamped between `0.0` and `10000.0`
    var SlamAttackDamageToPlayers<public>: float = external {}

    # Determines how much total damage the slam attack does to vehicles.
    #  * Values are clamped between `0.0` and `10000.0`
    var SlamAttackDamageToVehicles<public>: float = external {}

    # Determines how much total damage the slam attack does to wildlife.
    #  * Values are clamped between `0.0` and `10000.0`
    var SlamAttackDamageWildlife<public>: float = external {}

    # Determines the amount of time the Spire must wait to use the slam attack
    # after previously using it
    #  * Values are clamped between `0.0` and `60.0` seconds
    var SlamCooldownTime<public>: float = external {}

    # Determines the radius that the slam attack initially affects before the
    # shockwave spreads.
    #  * Values are clamped between `100.0` and `1000.0` meters
    var SlamInitialRadius<public>: float = external {}

    # Determines the amount of time it takes for the Spire to recover from the
    # slam attack.
    #  * Values are clamped between `0.0` and `60.0` seconds
    #  * The higher the value, the longer the weakpoint is exposed.
    var SlamRecoveryTime<public>: float = external {}

    # Determines the time it takes for the slam attack's shockwave to reach the
    # maximum radius.
    #  * Values are clamped between `1.0` and `30.0` seconds
    var SlamShockwaveDuration<public>: float = external {}

    # Determines the maximum radius that the slam attack's shockwave can spread
    #  * Values are clamped between `100.0` and `5000.0` meters
    var SlamShockwaveMaxRadius<public>: float = external {}

    # Succeeds if the Spire must wait until all projectiles have spawned before
    # moving on to the next attack
    #  * Fails if the Spire will move on to the next attack when it finishes the
    #    spawning animation.
    #  * This setting is useful to make the encounter more challenging by
    #    allowing the Spire to shoot a large number of homing projectiles and to
    #    move on to another attack while they are still spawning
    var WaitForAllProjectilesToSpawnBeforeNextAttack<public>: logic = external {}
  }

  # Specialized `trigger_base_device` that will fire output events based on line
  # of sight between `agent`s and the device.
  perception_trigger_device<public> := class<final><concrete>(trigger_base_device) {
    # Signaled when an `agent` has direct line of sight to this device.
    # Sends the `agent` that has seen this device.
    AgentLooksAtDeviceEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` has lost direct line of sight to this device.
    # Sends the `agent` that has lost sight of this device.
    AgentLooksAwayFromDeviceEvent<public>: listenable(agent) = external {}

    # Signaled when this device loses direct line of sight to an `agent`.
    # Sends the `agent` this device has lost sight of.
    DeviceLosesSightOfAgentEvent<public>: listenable(agent) = external {}

    # Signaled when this device has direct line of sight to an `agent`.
    # Sends the `agent` seen by this device.
    DeviceSeesAgentEvent<public>: listenable(agent) = external {}

    # Returns an array of agents that are currently of the class defined by
    # this device.
    GetLookingAtDeviceAgents<public>()<reads>: []agent = external {}

    # Returns an array of agents that are currently of the class defined by
    # this device.
    GetPerceivedAgents<public>()<reads>: []agent = external {}

    # Succeeds when `Agent` is registered to this checkpoint.
    IsLookingAtDevice<public>(Agent: agent)<transacts><decides>: void = external {}

    # Succeeds when `Agent` is registered to this checkpoint.
    IsPerceived<public>(Agent: agent)<transacts><decides>: void = external {}
  }

  # Verse path: /Fortnite.com/Devices
  # Physics boulder that can be dislodged and damage `agent`s, vehicles,
  # creatures, and structures.
  physics_boulder_device<public> := class<final><concrete>(physics_object_base_device) {
    # Signaled when the balanced boulder is destroyed.
    BalancedBoulderDestroyedEvent<public>: listenable(tuple()) = external {}

    # Signaled when the balanced boulder is spawned on the base.
    BalancedBoulderSpawnedEvent<public>: listenable(tuple()) = external {}

    # Signaled when the base of the boulder is destroyed.
    BaseDestroyedEvent<public>: listenable(tuple()) = external {}

    # Destroys the boulder's base.
    DestroyBase<public>(): void = external {}

    # Destroys the current rolling boulder.
    DestroyRollingBoulder<public>(): void = external {}

    # Releases the boulder sitting on the base, if there is one.
    ReleaseRollingBoulder<public>(): void = external {}

    # Signaled when the rolling boulder is destroyed.
    RollingBoulderDestroyedEvent<public>: listenable(tuple()) = external {}
  }

  # Base class for various physics-based gameplay elements
  # (e.g. boulders/trees).
  physics_object_base_device<public> := class<epic_internal><abstract>(prop_spawner_base_device) {}

  # Physics tree that can be chopped down, and damage players, vehicles,
  # creatures, and structures.
  physics_tree_device<public> := class<final><concrete>(physics_object_base_device) {
    # Destroys the current log.
    DestroyLog<public>(): void = external {}

    # Destroys the current stump.
    DestroyStump<public>(): void = external {}

    # Signaled when the log created by a tree is destroyed.
    LogDestroyedEvent<public>: listenable(tuple()) = external {}

    # Releases the log from the tree, if there is one.
    ReleaseLog<public>(): void = external {}

    # Signaled when the stump created by a tree is destroyed.
    StumpDestroyedEvent<public>: listenable(tuple()) = external {}

    # Signaled when a tree has taken enough damage to be knocked down.
    TreeKnockedDownEvent<public>: listenable(tuple()) = external {}

    # Signaled when a tree is spawned.
    TreeSpawnedEvent<public>: listenable(tuple()) = external {}
  }

  # A triggered bumper that can knock players back, damage them, and
  # award points.
  pinball_bumper_device<public> := class<final><concrete>(creative_device_base) {
    # Activates this device.
    Activate<public>(): void = external {}

    # Signaled when this device is activated by an `agent`.
    # Sends the `agent` that activated this device.
    ActivatedEvent<public>: listenable(agent) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Used to move, damage, and give scores to players that interact with it. By
  # default, it is activated by any player touching its front face, which
  # rotates it counterclockwise and knocks those players away from it and
  # slightly upward.
  pinball_flipper_device<public> := class<final><concrete>(creative_device_base) {
    # Causes `Agent` to activate this device.
    Activate<public>(Agent: agent): void = external {}

    # Signaled when this device is activated by an `agent`.
    # Sends the `agent` that activated this device.
    ActivatedEvent<public>: listenable(agent) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Used to set an `agent`'s spawn point when activated. This can also clear the
  # `agent`'s inventory.
  player_checkpoint_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when this device is first activated by any `agent`.
    # Sends the `agent` that activated this device.
    FirstActivationEvent<public>: listenable(agent) = external {}

    # Signaled each time a new `agent` activates this device.
    # Sends the `agent` that activated this device.
    FirstActivationPerAgentEvent<public>: listenable(agent) = external {}

    # Returns an array of agents that are currently registered to
    # this checkpoint.
    GetRegisteredAgents<public>()<reads>: []agent = external {}

    # Succeeds when `Agent` is registered to this checkpoint.
    IsRegistered<public>(Agent: agent)<transacts><decides>: void = external {}

    # Registers this checkpoint for `Agent`. This sets the respawn point and can
    # clear `Agent`'s inventory depending on this device's settings. Multiple
    # `agent`s can be registered to this device at one time.
    Register<public>(Agent: agent): void = external {}
  }

  # Used to track and react to how many players are in a particular area, and
  # optionally display that information in game.
  player_counter_device<public> := class<final><concrete>(creative_device_base) {
    # Triggers an evaluation of the current count vs *Target Player Count*,
    # signaling `CountSucceedsEvent` or `CountFailsEvent` based on the
    # evaluation result.
    CompareToTarget<public>(): void = external {}

    # Signaled when the player count does not match *Target Player Count*. The
    # frequency of evaluation against *Target Player Count* can be controlled
    # through the device settings.
    CountFailsEvent<public>: listenable(tuple()) = external {}

    # Signaled when the player count matches *Target Player Count*. The
    # frequency of evaluation against *Target Player Count* can be controlled
    # through the device settings.
    CountSucceedsEvent<public>: listenable(tuple()) = external {}

    # Signaled when a valid player enters the zone and is counted. The frequency
    # of evaluation against the *Target Player Count* can be controlled through
    # the device settings.
    # Sends the `agent` that is now being counted.
    CountedEvent<public>: listenable(agent) = external {}

    # Decrements *Target Player Count* by `1`. Immediately triggers a
    # new comparison.
    DecrementTargetCount<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Returns the number of players currently counted by this device
    GetCount<public>()<transacts>: int = external {}

    # Returns an array of agents that are currently counted by the device.
    GetCountedAgents<public>()<reads>: []agent = external {}

    # Returns the number of players required for this counter to succeed.
    GetTargetCount<public>()<transacts>: int = external {}

    # Hide this device info panel from the world.
    HideInfoPanel<public>(): void = external {}

    # Increments *Target Player Count* by `1`. Immediately triggers a
    # new comparison.
    IncrementTargetCount<public>(): void = external {}

    # Is true if `Agent` is currently counted by this device.
    IsCounted<public>(Agent: agent)<transacts><decides>: void = external {}

    # Is true if the device is currently succeeding in its comparison.
    IsPassingTest<public>()<transacts><decides>: void = external {}

    # Returns whether this device is represented in the world as an info panel
    # showing Current + Required player counts.
    IsShowingInfoPanel<public>()<transacts><decides>: void = external {}

    # Adds the player to the registered player list.
    # *Track Registered Players* determines how registered players are counted.
    Register<public>(Agent: agent): void = external {}

    # Signaled when a player is no longer counted by this device, such as when
    # they leave the zone, leave the game, or are assigned to a different `team`
    # or class.
    # Sends the `agent` that is no longer being counted.
    RemovedEvent<public>: listenable(agent) = external {}

    # Resets *Target Player Count* to the default value defined in the device
    # settings. If *Target Player Count* was previously incremented or
    # decremented, this reset immediately triggers a new comparison.
    (/Fortnite.com/Devices/player_counter_device:)Reset<public>(): void = external {}

    # Sets the number of players required for this counter to succeed.
    # Immediately triggers a new comparison.
    SetTargetCount<public>(Count: int): void = external {}

    # Show this device in the world as an info panel showing Current + Required
    # player counts.
    ShowInfoPanel<public>(): void = external {}

    # Triggers `CountedEvent` for all `agent`s currently being counted.
    TransmitForAllCounted<public>(): void = external {}

    # Removes the player from the registered player list.
    # *Track Registered Players* determines how registered players are counted.
    Unregister<public>(Agent: agent): void = external {}

    # Clears all players from the list of registered players.
    # *Track Registered Players* determines how registered players are counted.
    UnregisterAll<public>(): void = external {}
  }

  # Used to mark an `agent`'s position on the minimap and configure the
  # information shown for marked `agent`s.
  #
  # Example configuration options:
  #  * Health and shield bars for marked players.
  #  * Distance to a marked player.
  #
  # Example marker appearance options:
  #  * Customized text label displayed on marked players.
  #  * Alternative minimap icon and icon color.
  player_marker_device<public> := class<final><concrete>(creative_device_base) {
    # Attaches a marker to `Agent`.
    Attach<public>(Agent: agent): void = external {}

    # Detaches a marker from `Agent`.
    Detach<public>(Agent: agent): void = external {}

    # Detaches markers from all marked `agent`s.
    DetachFromAll<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when the first item type monitored on marked agents has changed.
    # Sends the marked `agent`.
    FirstItemValueChangedEvent<public>: listenable(agent) = external {}

    # Signaled when a marked `agent` meets the quantity condition for the first
    # monitored item type (e.g. Fewer Than, Equal To, More Than X).
    # Sends the marked `agent`.
    FirstItemValueReachedEvent<public>: listenable(agent) = external {}

    # Signaled when the second item type monitored on marked agents has changed.
    # Sends the marked `agent`.
    SecondItemValueChangedEvent<public>: listenable(agent) = external {}

    # Signaled when a marked `agent` meets the quantity condition for the second
    # monitored item type (e.g. Fewer Than, Equal To, More Than X).
    # Sends the marked `agent`.
    SecondItemValueReachedEvent<public>: listenable(agent) = external {}
  }

  # Used to update the player character's movement settings on different
  # movement mode.
  player_movement_settings_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Adds the movement settings to the provided agent, activating if it is in
    # the highest priority.
    #  * The highest priority device is applied to players and test players.
    #    Ties are broken by which is applied most recently.
    #  * Fails if the provided agent is unsupported including NPC agents like
    #    Guard, Wildlife or Custom NPCs.
    AddTo<public>(Agent: agent): void = external {}

    # Adds the movement settings to all the agents in the scene, activating if
    # it is in the highest priority.
    #  * The highest priority device is applied to players and test players.
    #    Ties are broken by which is applied most recently.
    AddToAll<public>(): void = external {}

    # Disables this device, revoking its change to the registered
    # player characters.
    # Disabling this does not clear the list of registered players.
    Disable<override>(): void = external {}

    # Enables this device, allowing its properties to affect the registered
    # player characters' movement.
    Enable<override>(): void = external {}

    # Returns the priority of the device, the active device in the highest
    # priority will be applied to the provided agents.
    GetPriority<public>()<reads>: float = external {}

    # Returns the player agents registered to this device.
    GetRegisteredAgents<public>()<reads>: []agent = external {}

    # Succeeds if the object is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Removes the movement settings from the provided agent.
    # Fails if the provided agent doesn't have the movement settings applied.
    RemoveFrom<public>(Agent: agent): void = external {}

    # Removes the movement settings from all the active agents.
    RemoveFromAll<public>(): void = external {}
  }

  # Used to relay `agent` statistics to other devices and `agent`s. Can transmit
  # statistics such as elimination count, eliminated count, or scores when
  # certain conditions are met. Can also project a hologram of the `agent` and
  # display text that can be altered in various positions and curvatures.
  player_reference_device<public> := class<final><concrete>(creative_device_base) {
    # Ends the round/game.
    Activate<public>(): void = external {}

    # Signaled when this device is activated.
    # Sends the `agent` stored in the device.
    ActivatedEvent<public>: listenable(agent) = external {}

    # Signaled when the `agent` tracked by this device is replaced.
    # Sends the new `agent` stored in the device.
    AgentReplacedEvent<public>: listenable(agent) = external {}

    # Signaled when the `agent` tracked by this fails to be updated.
    # Sends the `agent` that attempted to be stored in this device.
    AgentUpdateFailsEvent<public>: listenable(agent) = external {}

    # Signaled when the `agent` tracked by this device is updated.
    # Sends the new `agent` stored in the device.
    AgentUpdatedEvent<public>: listenable(agent) = external {}

    # Clears the state of this device.
    Clear<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Returns the `agent` currently referenced by the device.
    GetAgent<public>(): ?agent = external {}

    # Returns the stat value that this device is currently tracking
    GetStatValue<public>(): int = external {}

    # Is true when `Agent` is the player being referenced by the device.
    IsReferenced<public>(Agent: agent)<transacts><decides>: void = external {}

    # Registers `Agent` as the `agent` being tracked by this device.
    Register<public>(Agent: agent): void = external {}

    # Signaled when a stat tracked by this device is updated.
    # Sends the `agent` stored in the device.
    TrackedStatChangedEvent<public>: listenable(agent) = external {}
  }

  # Used to spawn an `agent` on an island. Use
  # multiple `player_spawner_device`s to spawn multiple `agent`s.
  player_spawner_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Spawn `Player` from this device.
    # Uses the device's `ShouldRespawnAlivePlayers` setting to control behavior
    # when called on an alive player.
    # If the device is not a valid spawn for that player, they will respawn from
    # a valid spawn device, or from skydive if none are found.
    SpawnPlayer<public>(Player: player): void = external {}

    # Signaled when an `agent` is spawned from this device.
    # Sends the `agent` that spawned.
    SpawnedEvent<public>: listenable(agent) = external {}
  }

  # Used to create HUD text boxes that give players information, and allows
  # responses to be customized to player choices.
  popup_dialog_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Signaled when this device is dismissed by an `agent`.
    # Sends the `agent` who dismissed the popup.
    DismissedEvent<public>: listenable(agent) = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Returns the *Button Text* for this popup at a specified index.
    GetButtonText<public>(Index: int)<transacts>: string = external {}

    # Returns the *Description* text for this popup.
    GetDescriptionText<public>()<transacts>: string = external {}

    # Returns the *Title* text for this popup.
    GetTitleText<public>()<transacts>: string = external {}

    # Hides the popup from all `agent`s in the experience.
    Hide<public>(): void = external {}

    # Hides the popup from `Agent`.
    Hide<public>(Agent: agent): void = external {}

    # Signaled when *Button <Index>* on this device is pushed by an `agent`.
    # Sends the `agent` that pushed the button.
    # Sends the `int` index of the button that was clicked.
    RespondingButtonEvent<public>: listenable(tuple(agent, int)) = external {}

    # Sets the number of buttons this popup has.
    # Button Count is not updated on active Popups.
    SetButtonCount<public>(Count: int): void = external {}

    # Sets the *Button Text* for a button at a specific index on this popup.
    #  * `Text` should be no more than `24` characters.
    #  * If `Text` is empty the button will show *OK* instead.
    #  * Button 1 uses `Index` 0.
    SetButtonText<public>(Text: message, Index: int): void = external {}

    # Sets the *Description* text for this popup. `Text` should be no more than
    # `350` characters.
    SetDescriptionText<public>(Text: message): void = external {}

    # Sets the *Title* text for this popup. `Text` should be no more than
    # `32` characters.
    SetTitleText<public>(Text: message): void = external {}

    # Shows the popup to all `agent`s in the experience.
    Show<public>(): void = external {}

    # Shows the popup to `Agent`.
    Show<public>(Agent: agent): void = external {}

    # Signaled when this device is shown to an `agent`.
    # Sends the `agent` looking at the popup.
    ShownEvent<public>: listenable(agent) = external {}

    # Signaled when this device times out while an `agent` is looking at it.
    # Sends the `agent` who was looking at the popup.
    TimeOutEvent<public>: listenable(agent) = external {}
  }

  # Used to apply Post Process Effects to players through the creative device
  # rather than a Post Process Volume.
  post_process_device<public> := class<final><concrete>(creative_device_base) {
    # Starts blending in the post process effect to the set strength only for
    # the instigating `Agent`.
    BlendIn<public>(Agent: agent): void = external {}

    # Starts blending in the post process effect to the set strength for
    # all players.
    BlendInForAll<public>(): void = external {}

    # Starts blending out the post process effect to 0 strength only for the
    # instigating `Agent`.
    BlendOut<public>(Agent: agent): void = external {}

    # Starts blending out the post process effect to 0 strength for all players.
    BlendOutForAll<public>(): void = external {}

    # Signaled when a blend in event has finished. Sends the `agent` that used
    # this device.
    BlendingInCompleteEvent<public>: listenable(?agent) = external {}

    # Signaled when a blend out event has finished. Sends the `agent` that used
    # this device.
    BlendingOutCompleteEvent<public>: listenable(?agent) = external {}

    # Disables this device for all players.
    Disable<public>(): void = external {}

    # Disables this device only for the instigating `Agent`.
    Disable<public>(Agent: agent): void = external {}

    # Enables this device for all players.
    Enable<public>(): void = external {}

    # Enables this device only for the instigating `Agent`.
    Enable<public>(Agent: agent): void = external {}

    # Resets to the starting strength, ending any ongoing blending only for the
    # instigating `Agent`.
    (/Fortnite.com/Devices/post_process_device:)Reset<public>(Agent: agent): void = external {}

    # Resets to the starting strength, ending any ongoing blending for
    # all players.
    ResetForAll<public>(): void = external {}
  }

  # Base class for various powerup devices offering common events
  # like `ItemPickedUpEvent`.
  powerup_device<public> := class<epic_internal><abstract>(creative_device_base) {
    @available { MinUploadedAtFNVersion := 4120 }
    # Removes the powerup effect from `Agent`.
    Clear<public>(Agent: agent): void = external {}

    # Removes the powerup effect without an agent reference.
    # Requires *Apply To* set to *All Players*.
    ClearForAll<public>(): void = external {}

    # Despawns this powerup from the experience.
    Despawn<public>(): void = external {}

    # Returns the *Duration* that this powerup will be active for on any player
    # it is applied to.
    GetDuration<public>()<transacts>: float = external {}

    # If the `Agent` has the effect applied to them, this will return the
    # remaining time the effect has.
    # Returns -1.0 if the effect has an infinite duration.
    # Returns 0.0 if the `Agent` does not have the effect applied.
    GetRemainingTime<public>(Agent: agent)<transacts>: float = external {}

    # Returns the `Agent` has the powerup's effect (or another of the same type)
    # applied to them.
    HasEffect<public>(Agent: agent)<transacts><decides>: void = external {}

    # Succeeds if the powerup is currently spawned.
    IsSpawned<public>()<transacts><decides>: void = external {}

    # Signaled when the powerup is picked up by an `agent`.
    # Sends the `agent` that picked up the powerup.
    ItemPickedUpEvent<public>: listenable(agent) = external {}

    # Grants this powerup without an agent reference.
    # Requires *Apply To* set to *All Players*.
    Pickup<public>(): void = external {}

    # Grants this powerup to `Agent`.
    Pickup<public>(Agent: agent): void = external {}

    # Updates the *Duration* for this powerup, clamped to the Min and Max
    # defined in the device.
    # Will not apply to any currently applied effects.
    SetDuration<public>(Time: float): void = external {}

    # Spawns the powerup into the experience so users can interact with it.
    Spawn<public>(): void = external {}
  }

  # This device is used to associate changes in progression with a mesh
  # transition. As the device's progression changes, it will transition between
  # a set of defined meshes.
  #  The ThresholdMesh field can be found under the 'Visuals' category on an
  #  instance of a progress_based_mesh_device in Unreal Editor Fortnite.
  progress_based_mesh_device<public> := class<final><concrete>(creative_device_base) {
    # This event is fired whenever 'CurrentProgress' reaches 0.
    EmptyEvent<public>: listenable(tuple()) = external {}

    # This event is fired whenever 'CurrentProgress' reaches
    # the 'ProgressTarget'.
    FillEvent<public>: listenable(tuple()) = external {}

    # This event is fired whenever 'CurrentProgress' value gets changed, whether
    # through direct modification, or as a result of the Progress or
    # Regress state.
    ProgressChangeEvent<public>: listenable(float) = external {}

    # # This event fires whenever this device changes meshes as a result of
    # 'CurrentProgress' value causing a new Threshold to be met.
    #  The ThresholdMeshe field can be found under the 'Visuals' category on an
    #  instance of a progress_based_mesh_device in Unreal Editor Fortnite.
    ProgressThresholdCrossEvent<public>: listenable(float) = external {}

    # The current progress this device has made towards its ProgressTarget.
    #  This value will be clamped between 0 and Progress Target.
    #  Modifying this value will cause changes Mesh Changes corresponding to
    #  your defined ThresholdMeshes.
    var CurrentProgress<public>: float = external {}

    # This value maps to the 'ProgressRate' user option.
    #  When this device is in the Progress state, 'CurrentProgress' will be
    #  increased by this value per second until it reaches the 'ProgressTarget'.
    #  Utilizing this value is not required, as 'CurrentProgress' can also be
    #  modified directly.
    var ProgressRate<public>: float = external {}

    # The current state of this device.
    var ProgressState<public>: progress_device_state = external {}

    # This value maps to the 'ProgressTarget' user option.
    #  The target Progress goal of this value.
    #  Setting this value will clamp it between 0 and 100.
    #  If 'ProgressTarget' is set to a value lower than 'CurrentProgress',
    #  'CurrentProgress' will be clamped to 'ProgressTarget', and fire any
    #  threshold related events.
    var ProgressTarget<public>: float = external {}

    # This value maps to the 'RegressRate' user option.
    #  When this device is in the Regress state, 'CurrentProgress' will be
    #  decreased by this value per second until it reaches the 0.
    #  Utilizing this value is not required, as 'CurrentProgress' can also be
    #  modified directly.
    var RegressRate<public>: float = external {}
  }

  # Verse path: /Fortnite.com/Devices
  # The state of a progress_based_mesh_device.
  progress_device_state<public> := enum<open> {
    # This device is currently paused. It will not progress or
    # regress automatically.
    Pause

    # This device is currently progressing, and will increase its
    # 'CurrentProgress' by its 'ProgressRate'.
    Progress

    # This device is currently regressing, and will decrease its
    # 'CurrentProgress' by its 'RegressRate'.
    Regress
  }

  # Used to manipulate the properties of one or more props in a specified area
  # (e.g. Visibility/Destructibility).
  prop_manipulator_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when props affected by this device are damaged.
    # Sends the `agent` that damaged the prop.
    DamagedEvent<public>: listenable(agent) = external {}

    # Signaled when props affected by this device are destroyed.
    # Sends the `agent` that destroyed the prop.
    DestroyedEvent<public>: listenable(agent) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Sets the *Override Resource* option to *No*.
    DisableResourceNodeOverrides<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Empties the resources of all props affected by this device.
    ExhaustResources<public>(): void = external {}

    # Signaled when prop resource nodes affected by this device are harvested.
    # Sends the `agent` that harvested resources from the prop.
    HarvestingEvent<public>: listenable(agent) = external {}

    # Hides all props affected by this device.
    HideProps<public>(): void = external {}

    # Signaled when prop resource nodes affected by this device are completely
    # depleted of energy.
    # Sends the `agent` that depleted the prop's energy.
    ResourceDepletionEvent<public>: listenable(agent) = external {}

    # Restocks the resources of all props affected by this device.
    RestockResources<public>(): void = external {}

    # Restores health of all props affected by this device.
    RestoreHealth<public>(): void = external {}

    # Sets the *Override Resource* option to *Yes*.
    SetResourceOverridesActive<public>(): void = external {}

    # Shows all props affected by this device.
    ShowProps<public>(): void = external {}
  }

  # Used to move around a building or prop, and customize responses to various
  # collision event types.
  prop_mover_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when the prop hits a creature, animal, or NPC.
    AIHitEvent<public>: listenable(tuple()) = external {}

    # Moves the prop forward based on this device's default configuration,
    # ignoring the prop's previous movement.
    Advance<public>(): void = external {}

    # Signaled when the prop hits an `agent`.
    # Sends the `agent` hit by the prop.
    AgentHitEvent<public>: listenable(agent) = external {}

    # Signaled when the prop movement begins.
    BeganEvent<public>: listenable(tuple()) = external {}

    # Begins the prop moving.
    Begin<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Signaled when this device is disabled.
    DisabledEvent<public>: listenable(tuple()) = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when this device is enabled.
    EnabledEvent<public>: listenable(tuple()) = external {}

    # Ends the prop moving.
    End<public>(): void = external {}

    # Signaled when the prop movement ends.
    EndedEvent<public>: listenable(tuple()) = external {}

    # Signaled when the prop reaches its destination.
    FinishedEvent<public>: listenable(tuple()) = external {}

    # Returns the total distance (in meters) that the prop will move.
    GetTargetDistance<public>()<transacts>: float = external {}

    # Returns the speed (in meters per second) at which the prop mover will move
    # the prop to its destination.
    GetTargetSpeed<public>()<transacts>: float = external {}

    # Signaled when the prop changes its direction.
    MovementModeChangedEvent<public>: listenable(tuple()) = external {}

    # Signaled when the prop hits another prop.
    PropHitEvent<public>: listenable(tuple()) = external {}

    # Moves the prop to its original position.
    (/Fortnite.com/Devices/prop_mover_device:)Reset<public>(): void = external {}

    # Reverses the prop's moving direction.
    Reverse<public>(): void = external {}

    # Sets the total distance (in meters) that the prop will move.
    SetTargetDistance<public>(InDistance: float): void = external {}

    # Sets the speed (in meters per second) at which the prop will move to
    # its destination.
    SetTargetSpeed<public>(Speed: float): void = external {}
  }

  # Allows customization of the Prop-o-Matic weapon functions and how the game
  # reacts to players using it.
  prop_o_matic_manager_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when an `agent` begins entering a disguise.
    # Sends the `agent` that began entering the disguise.
    BeginEnteringDisguiseEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` exits a disguise.
    # Sends the `agent` that exited the disguise.
    ExitingDisguiseEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` finishes entering a disguise.
    # Sends the `agent` that finished entering the disguise.
    FinishEnteringDisguiseEvent<public>: listenable(agent) = external {}

    # Returns whether a player is currently hiding or not.
    IsPlayerProp<public>(Agent: agent)<transacts><decides>: void = external {}

    # Signaled when all player props have been pinged.
    PingAllPlayerPropsEvent<public>: listenable(tuple()) = external {}

    # Manually ping a specific player if they are currently a prop.
    PingPlayerProp<public>(Agent: agent): void = external {}

    # Signaled when a player prop has been pinged.
    # Sends the `agent` that was pinged.
    PingPlayerPropEvent<public>: listenable(agent) = external {}

    # Manually ping all players that are currently hiding as props.
    PingPlayerProps<public>(): void = external {}

    # Adjust the ping time.
    SetPingFrequency<public>(Time: float): void = external {}

    # Toggle Pinging props on/off.
    SetPingProps<public>(On: logic): void = external {}

    # Toggle showing the prop ping cooldown.
    SetShowPropPingCooldown<public>(On: logic): void = external {}

    # Toggle showing the props remaining on the UI.
    SetShowPropsRemaining<public>(On: logic): void = external {}
  }

  # Base class for devices that spawn a prop object.
  prop_spawner_base_device<public> := class<epic_internal><abstract>(creative_device_base) {
    # Destroys all props spawned from this device.
    DestroyAllSpawnedObjects<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Spawns the prop associated with this device.
    SpawnObject<public>(): void = external {}
  }

  # A device used to damage players who collide with it. Can also be used as a
  # trigger to activate other devices.
  pulse_trigger_device<public> := class<final><concrete>(creative_device_base) {
    # Starts the damage pulse.
    Begin<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Stops the damage pulse.
    End<public>(): void = external {}

    # Returns the damage to be applied to those hit by an active pulse. Clamped
    # between `0 <= GetDamage <= 100000`.
    GetDamage<public>()<transacts>: float = external {}

    # Returns the total number of times this pulse will complete before ending.
    # `0` indicates the pulse will continue indefinitely.
    GetLoopCount<public>()<transacts>: int = external {}

    # Returns the speed (in meters per second) at which the pulses generated by
    # this pulse trigger will travel.
    GetWaveSpeed<public>()<transacts>: float = external {}

    # Resumes the damage pulse from the last position where it was stopped.
    ResumePulse<public>(): void = external {}

    @deprecated { Message := "Use `ResumePulse` instead." }
    # This function is deprecated. Use `ResumePulse` instead of this.
    # Resumes the damage sequence from the last position where it was stopped.
    ResumeSequence<public>(): void = external {}

    # Sets the damage to be applied to those hit by an active pulse. Clamped
    # between `0 <= GetDamage <= 100000`.
    # Pulse visuals will change to reflect whether the pulse causes damage
    # or not.
    SetDamage<public>(Damage: float): void = external {}

    # Sets the total number of times this pulse will complete before ending.
    # `LoopCount = 0` indicates the pulse should continue indefinitely.
    SetLoopCount<public>(LoopCount: int): void = external {}

    # Sets the speed (in meters per second) at which the pulses generated by
    # this pulse trigger will travel.
    SetWaveSpeed<public>(Speed: float): void = external {}
  }

  # Used in tandem with `race_manager_device` to define the route players
  # must traverse.
  race_checkpoint_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when this checkpoint becomes the current checkpoint for `agent`.
    # Sends the `agent` who is now targeting this checkpoint.
    CheckpointBecomesCurrentEvent<public>: listenable(agent) = external {}

    # Signaled when this checkpoint becomes the next checkpoint that `agent`s
    # need to pass for the first time.
    # Sends the first `agent` who is now targeting this checkpoint.
    CheckpointBecomesCurrentForTheFirstTimeEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` passes this checkpoint.
    # Sends the `agent` that passed this checkpoint.
    CheckpointCompletedEvent<public>: listenable(agent) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Sets this checkpoint as the current checkpoint for `Agent`. This only
    # functions if `Agent` has not already passed this checkpoint.
    SetAsCurrentCheckpoint<public>(Agent: agent): void = external {}
  }

  # Used with the `race_checkpoint_device` to create more advanced racing modes.
  race_manager_device<public> := class<final><concrete>(creative_device_base) {
    # Begins the race.
    Begin<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Ends the race.
    End<public>(): void = external {}

    # Signaled when an `agent` completes their first lap.
    # Sends the `agent` that finished the lap.
    FirstLapCompletedEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` completes a lap.
    # Sends the `agent` that finished the lap.
    LapCompletedEvent<public>: listenable(agent) = external {}

    # Signaled when the race begins.
    # Sends the `agent` that started the race.
    RaceBeganEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` finishes the race.
    # Sends the `agent` that finished the race.
    RaceCompletedEvent<public>: listenable(agent) = external {}
  }

  # Used to play curated music from the device or one or more
  # registered `agent`s.
  radio_device<public> := class<final><concrete>(creative_device_base) {
    # Hides this device from the world.
    Hide<public>()<transacts>: void = external {}

    # Starts playing audio from this device.
    Play<public>(): void = external {}

    # Adds the specified agent as a target for the Radio to play audio from
    Register<public>(Agent: agent): void = external {}

    # Shows this device in the world.
    Show<public>()<transacts>: void = external {}

    # Stops playing audio from this device.
    Stop<public>(): void = external {}

    # Removes the specified agent as a target for the Radio to play audio from
    # if previously Registered
    Unregister<public>(Agent: agent): void = external {}

    # Removes all previously registered agents as targets for the Radio to play
    # audio from
    UnregisterAll<public>(): void = external {}
  }

  # Verse path: /Fortnite.com/Devices
  # Used to trigger in game events based on real world time.
  real_time_clock_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Signaled when the optional second *Duration* time has been reached.
    DurationElapsedEvent<public>: listenable(tuple()) = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when this device is enabled after the target time has
    # been reached.
    EnablingAfterTimeReachedEvent<public>: listenable(tuple()) = external {}

    # Signaled when this device is enabled before the target time has
    # been reached.
    EnablingBeforeTimeReachedEvent<public>: listenable(tuple()) = external {}

    # Signaled when the target time is reached.
    TimeReachedEvent<public>: listenable(tuple()) = external {}
  }

  reboot_card_purchase_options<public> := class<final><concrete> {
    # Determines if players can purchase a reboot card when the timer
    # has expired.
    var CanPurchaseExpiredRebootCard<public>: logic = external {}

    # Determines how much of the set currency it costs to purchase an eliminated
    # player's reboot card. Clamped between `0` and `99999`.
    var CostToPurchaseRebootCard<public>: int = external {}

    # Determines if the item's rarity is displayed to the player if they are
    # missing resources.
    var ShowItemRarityOnInteractPrompt<public>: logic = external {}
  }

  reboot_progress_decay_behavior<public> := enum<open> {
    # Use Battle Royale's decay rate.
    BattleRoyale

    # Set a custom multiplier on the decay rate.
    CustomDecay

    # Instantly reset progress to zero.
    InstantReset
  }

  # Allow players to bring eliminated teammates back into the game.
  reboot_van_device<public> := class<final><concrete>(creative_device_base, reboot_van_interface) {
    # Disable the device.
    DisableReboot<override>(): void = external {}

    # Enable the device.
    EnableReboot<override>(): void = external {}

    # Succeeds if the device is enabled, fails if it's disabled.
    IsEnabledReboot<override>()<transacts><decides>: void = external {}

    # Triggers when a player purchases a Reboot Card.
    #  * `agent` is the player that purchased the Reboot Card.
    RebootCardPurchaseEvent<override>: listenable(agent) = external {}

    # Triggers when Reboot Van has finished rebooting a set of players.
    #  * `agent`is the player that started the reboot.
    RebootEvent<override>: listenable(agent) = external {}

    # Triggers when Reboot Van has finished recharging.
    #  * `agent` is the last interacting player.
    RechargeCompleteEvent<override>: listenable(?agent) = external {}

    # Determines if players can purchase an eliminated player's reboot card.
    var CanPurchaseRebootCard<override>: logic = external {}

    # Multiplier on the decay rate of reboot progress. Clamped between `0.1`
    # and `2.0`.
    #  * Only used if `RebootProgressDecay` is set to `Custom Decay`.
    var DecayRateMultiplier<override>: ?float = external {}

    # Purchase reboot card options.
    #  * Only used if `CanPurchaseRebootCard` is `true`.
    var PurchaseRebootCardOptions<override>: ?reboot_card_purchase_options = external {}

    # How quickly reboot progress decays when nobody is interacting with the
    # Reboot Van. Custom Decay - Set a custom multiplier on the decay rate.
    # Instant Reset - Instantly reset progress to zero. Battle Royale - Use
    # Battle Royale's decay rate.
    var RebootProgressDecay<override>: reboot_progress_decay_behavior = external {}

    # The remaining time (in seconds) on the recharge timer. Clamped between
    # `0.0` and `3600.0`.
    #  * If there is no active timer, getting returns `0.0`.
    #  * If there is no active timer, setting does nothing.
    var RechargeTimer<override>: float = external {}

    # The length of the recharge timer in seconds, regardless of the timer's
    # current state. Clamped between `0.0` and `3600.0`.
    var RechargeTimerLength<override>: float = external {}
  }

  reboot_van_interface<public> := interface<epic_internal> {
    # Disable the device.
    DisableReboot<public>(): void

    # Enable the device.
    EnableReboot<public>(): void

    # Succeeds if the device is enabled, fails if it's disabled.
    IsEnabledReboot<public>()<transacts><decides>: void

    # Triggers when a player purchases a Reboot Card.
    #  * `agent` is the player that purchased the Reboot Card.
    RebootCardPurchaseEvent<public>: listenable(agent)

    # Triggers when Reboot Van has finished rebooting a set of players.
    #  * `agent`is the player that started the reboot.
    RebootEvent<public>: listenable(agent)

    # Triggers when Reboot Van has finished recharging.
    #  * `agent` is the last interacting player.
    RechargeCompleteEvent<public>: listenable(?agent)

    # Determines if players can purchase an eliminated player's reboot card.
    var CanPurchaseRebootCard<public>: logic

    # Multiplier on the decay rate of reboot progress. Clamped between `0.1`
    # and `2.0`.
    #  * Only used if `RebootProgressDecay` is set to `Custom Decay`.
    var DecayRateMultiplier<public>: ?float

    # Purchase reboot card options.
    #  * Only used if `CanPurchaseRebootCard` is `true`.
    var PurchaseRebootCardOptions<public>: ?reboot_card_purchase_options

    # How quickly reboot progress decays when nobody is interacting with the
    # Reboot Van. Custom Decay - Set a custom multiplier on the decay rate.
    # Instant Reset - Instantly reset progress to zero. Battle Royale - Use
    # Battle Royale's decay rate.
    var RebootProgressDecay<public>: reboot_progress_decay_behavior

    # The remaining time (in seconds) on the recharge timer. Clamped between
    # `0.0` and `3600.0`.
    #  * If there is no active timer, getting returns `0.0`.
    #  * If there is no active timer, setting does nothing.
    var RechargeTimer<public>: float

    # The length of the recharge timer in seconds, regardless of the timer's
    # current state. Clamped between `0.0` and `3600.0`.
    var RechargeTimerLength<public>: float
  }

  # The Rift Point volume is used to interface with and manage the Rift Point
  # item, and provides an area that enables players to plant the item to create
  # search and destroy style gameplay.
  rift_point_volume_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Sends an event when defusing the Rift Point is canceled, passing in the
    # defusing `agent`.
    DefuseCancelEvent<public>: listenable(agent) = external {}

    # Sends an event when the Rift Point is defused, passing in the
    # defusing `agent`.
    DefuseEvent<public>: listenable(agent) = external {}

    # Sends an event when defusing the Rift Point is started, passing in the
    # defusing `agent`.
    DefuseStartEvent<public>: listenable(agent) = external {}

    # Sends an event when the Rift Point detonates, passing in the
    # planting `agent`.
    DetonateEvent<public>: listenable(agent) = external {}

    # Disables the device, preventing the Rift Point from being planted.
    Disable<override>(): void = external {}

    # Enables the device, allowing the Rift Point to be planted.
    Enable<override>(): void = external {}

    # Returns an array of agents that are currently occupying the volume.
    GetAgentsInVolume<public>()<reads>: []agent = external {}

    # Succeeds if the component is enabled, fails if it’s disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Is true when `Agent` is in the volume.
    IsInVolume<public>(Agent: agent)<transacts><decides>: void = external {}

    # Sends an event when an `agent` enters the volume.
    OnAgentEntered<public>: listenable(agent) = external {}

    # Sends an event when an `agent` exits the volume.
    OnAgentExited<public>: listenable(agent) = external {}

    # Sends an event when planting the Rift Point is canceled, passing in the
    # planting `agent`.
    PlantCancelEvent<public>: listenable(agent) = external {}

    # Sends an event when the Rift Point is planted, passing in the
    # planting `agent`.
    PlantEvent<public>: listenable(agent) = external {}

    # Sends an event when planting the Rift Point is started, passing in the
    # planting `agent`.
    PlantStartEvent<public>: listenable(agent) = external {}
  }

  # Used to generate random numbers between a minimum and maximum value. Events
  # are signaled when numbers are generated.
  #  * *Value Limit 1* is the minimum value for generation.
  #  * *Value Limit 2* is the maximum value for generation.
  rng_device<public> := class<final><concrete>(creative_device_base) {
    # Randomly roll a number within the configured min + max value range.
    #  * If the number is >= *Winning Value* then `WinEvent` is fired.
    #  * If the number is < *Winning Value* then `LoseEvent` is fired.
    #  * If the number = minimum then `RolledMinEvent` is fired.
    #  * If the number = maximum then `RolledMaxEvent` is fired.
    Activate<public>(): void = external {}

    # Randomly generate a number between *Value Limit 1* and *Value Limit 2*.
    #  * If the number is >= *Winning Value* then `WinEvent` is fired.
    #  * If the number is < *Winning Value* then `LoseEvent` is fired.
    #  * If the number = minimum then `RolledMinEvent` is fired.
    #  * If the number = maximum then `RolledMaxEvent` is fired.
    #  * `Agent` is used as the Instigator of the roll event.
    Activate<public>(Agent: agent): void = external {}

    # Cancels the active number generation.
    Cancel<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when the generated number < *Winning Value*.
    LoseEvent<public>: listenable(tuple()) = external {}

    # Signaled when the generated number = maximum.
    RolledMaxEvent<public>: listenable(tuple()) = external {}

    # Signaled when the generated number = minimum.
    RolledMinEvent<public>: listenable(tuple()) = external {}

    # Signaled when the generated number >= *Winning Value*.
    WinEvent<public>: listenable(tuple()) = external {}
  }

  # Roly Poly spawned from the 'roly_poly_spawner_device'
  roly_poly<public> := class<final><concrete>(positional, healthful, healable, damageable) {
    # Damage the Roly Poly anonymously by 'Amount'. Setting 'Amount' to less
    # than 0 will cause no damage.
    # Use 'Damage(:damage_args):void' when damage is being applied from a known
    # instigator and source.
    # Damage caused by events will not cause players to be bucked from the
    # Roly Poly.
    Damage<override>(Amount: float): void = external {}

    # Damage the Roly Poly by 'Args.Amount'. Setting 'Amount' to less than 0
    # will cause no damage.
    # Damage caused by events will not cause players to be bucked from the
    # Roly Poly.
    Damage<override>(Args: damage_args): void = external {}

    # Signaled when damage is applied to the Roly Poly.
    DamagedEvent<override>(): listenable(damage_result) = external {}

    # Returns the health state of the Roly Poly. This value will be between 0.0
    # and 'GetMaxHealth'
    GetHealth<override>()<transacts>: float = external {}

    # Returns the maximum health of the Roly Poly. This value will be between
    # 1.0 and 9999.0.
    GetMaxHealth<override>()<transacts>: float = external {}

    # Returns the transform of the Roly Poly
    GetTransform<override>()<transacts>: (/UnrealEngine.com/Temporary/SpatialMath:)transform = external {}

    # Heal the Roly Poly anonymously by 'Amount'. Setting 'Amount' to less than
    # 0 will cause no healing.
    # Use 'Heal(:healing_args):void' when healing is being applied from a known
    # instigator and source.
    Heal<override>(Amount: float): void = external {}

    # Heal the Roly Poly by 'Args.Amount'. Setting 'Amount' to less than 0 will
    # cause no healing.
    Heal<override>(Args: healing_args): void = external {}

    # Signaled when healing is applied to the Roly Poly.
    HealedEvent<override>(): listenable(healing_result) = external {}

    # Set the Frightened status of the Roly Poly.
    #  * Setting to true will frighten the Roly Poly.
    #  * Setting to false will soothe the Roly Poly.
    #  * An 'agent' can be provided and will be passed back as the signaled
    #    events 'agent'.
    #  * Depending on the state the Roly Poly is in, it may take a few seconds
    #    for the FrightenedEvent to be signaled. Ex. When a player is in the
    #    Roly Poly, it will buck the player and enter the frightened state when
    #    it lands on solid ground.
    SetFrightened<public>(Frightened: logic, Agent: ?agent): void = external {}

    # Sets the health state of the Roly Poly to 'Health'.
    #  * Health state will be clamped between 1.0 and 'GetMaxHealth'.
    #  * Health state cannot be directly set to 0.0. To eliminate the Roly Poly,
    #    use the 'Dismiss' function on the spawner instead.
    SetHealth<override>(Health: float)<transacts>: void = external {}

    # Sets the maximum health state of the Roly Poly.
    #  * MaxHealth will be clamped between 1.0 and 9999.0.
    #  * Current health state will be scaled up or down based on the scale
    #    difference between the old and new MaxHealth state.
    SetMaxHealth<override>(MaxHealth: float)<transacts>: void = external {}

    # Set/Get the Energy level of the spawned Roly Poly.
    # Energy will be clamped to 0 - 100.
    var Energy<public>: float = external {}
  }

  # Device for spawning a Roly Poly
  roly_poly_spawner_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Disable the spawner: dismiss the active Roly Poly (if 'DismissOnDisabled'
    # is true) and prevent any further spawns.
    # Any pending respawn timers are cancelled.
    Disable<override>(): void = external {}

    # Dismiss the active Roly Poly if present.
    # If 'AutomaticRespawn' is true, a respawn timer for 'RespawnDelay' seconds
    # will be created.
    Dismiss<public>(): void = external {}

    # Signaled when an 'agent' exits a spawned Roly Poly.
    # Sends the 'agent' that exited the Roly Poly.
    DismountEvent<public>: listenable(agent) = external {}

    # Enable the spawner. While enabled, the spawner maintains at most one
    # active Roly Poly.
    Enable<override>(): void = external {}

    # Signaled when a spawned Roly Poly flees.
    FleeEvent<public>: listenable(tuple()) = external {}

    # Signaled when an 'agent' causes the spawned Roly Poly to curl up and hide.
    FrightenEvent<public>: listenable(?agent) = external {}

    GetActiveRolyPoly<public>()<transacts><decides>: ?roly_poly = external {}

    # Succeeds if the Spawner is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Attempt to set 'agent' as the spawned Roly Poly's rider.
    Ride<public>(Agent: agent): void = external {}

    # Signaled when an 'agent' enters a spawned Roly Poly.
    # Sends the 'agent' that entered the Roly Poly.
    RideEvent<public>: listenable(agent) = external {}

    # Signaled when an 'agent' causes the spawned Roly Poly to open up after
    # being scared.
    SootheEvent<public>: listenable(?agent) = external {}

    # Spawn a Roly Poly now. If one is active, dismiss it first, then spawn.
    # If the spawner is disabled, this call does nothing.
    Spawn<public>(): void = external {}

    # Signaled when a Roly Poly is spawned or respawned by this device.
    SpawnEvent<public>: listenable(tuple()) = external {}

    # If true, when a Roly Poly flees while the spawner is enabled, a new one
    # will spawn after RespawnDelay.
    var AutomaticRespawn<public>: logic = external {}

    # Determines if the Roly Poly will remove the player when it takes damage.
    var BuckPlayerWhenDamaged<public>: logic = external {}

    # Determines if the Roly Poly will curl up and hide when attacked.
    var CanBeFrightened<public>: logic = external {}

    # If true, disabling the spawner immediately dismisses the active roly poly.
    var DismissOnDisabled<public>: logic = external {}

    # Determines if Roly Poly will take damage when hit.
    var Invulnerable<public>: logic = external {}

    # Determines how much damage the Roly Poly will take before fleeing.
    var MaxHealth<public>: float = external {}

    # Seconds to wait before respawning after a flee when AutomaticRespawn
    # is true.
    var RespawnDelay<public>: float = external {}

    # Determines if frightened Roly Poly will open up on its own.
    var SelfSootheEnabled<public>: logic = external {}

    # Determines the time in seconds that the Roly Poly will stay curled up and
    # hide before opening up on its own.
    var SelfSootheTime<public>: float = external {}

    # Determines the time in seconds that the player needs to soothe the Roly
    # Poly before it opens up.
    var SootheTime<public>: float = external {}

    # If not Never, enabling the spawner immediately spawns a Roly Poly, IfNone
    # will only spawn there is no active Roly Poly.
    var SpawnOnEnabled<public>: spawn_on_enable_behavior = external {}

    # Determines if the Roly Poly will spawn in curled up.
    var StartFrightened<public>: logic = external {}

    # Determines the amount of energy the Roly Poly will spawn with.
    var StartingEnergy<public>: float = external {}

    # Determines if the Roly Poly will get tired and leave after rolling around.
    var UnlimitedEnergy<public>: logic = external {}
  }

  # Used to customize gameplay for any round-based game. It generally defines
  # what happens to the`agent`'s inventory and rewards in each round.
  round_settings_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Disables all end-round conditions. The round must be ended through calling
    # `EndRound` or a creative event after this is called.
    DisableEndRoundConditions<public>(): void = external {}

    # Disables the ability for players to Matchmake into the Island. Only
    # applies to published games that have matchmaking turned on in the
    # Island settings
    DisableMatchmaking<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Enables the ability for players to Matchmake into the Island. Only applies
    # to published games that have matchmaking turned on in the Island settings
    EnableMatchmaking<public>(): void = external {}

    # Ends the round immediately with `Agent`'s team set as the winner of
    # the round.
    EndRound<public>(Agent: agent): void = external {}

    # Signaled when a game round starts.
    RoundBeginEvent<public>: listenable(tuple()) = external {}

    # Toggles between `EnableMatchmaking` and `DisableMatchmaking`.
    ToggleMatchmaking<public>(): void = external {}

    # The current round number.
    var<internal> RoundNumber<public>: int = external {}
  }

  # Used to manipulate scores using in-experience triggers. If *Activating Team*
  # is set to a specific team, then you should use the `agent` overloads of each
  # function. The `agent`'s team will be used to determine if that `agent` is
  # allowed to affect the state of the device.
  score_manager_device<public> := class<final><concrete>(creative_device_base) {
    # Grants points.
    Activate<public>(): void = external {}

    # Grant points to `Agent`.
    Activate<public>(Agent: agent): void = external {}

    # Decrements the score quantity to be awarded by the next activation by `1`.
    Decrement<public>(): void = external {}

    # Decrements the score quantity to be awarded by the next activation by `1`.
    Decrement<public>(Agent: agent): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Disables this device.
    Disable<public>(Agent: agent): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Enables this device.
    Enable<public>(Agent: agent): void = external {}

    # Returns the current score for `Agent`.
    GetCurrentScore<public>(Agent: agent)<transacts>: int = external {}

    # Returns the score to be awarded by the next activation.
    GetScoreAward<public>()<transacts>: int = external {}

    # Increments the score quantity to be awarded by the next activation by `1`.
    Increment<public>(): void = external {}

    # Increments the score quantity to be awarded by the next activation by `1`.
    Increment<public>(Agent: agent): void = external {}

    # Signaled when the this device reaches its maximum number of triggers as
    # defined by *Times Can Trigger*.
    # Sends the `agent` who last triggered the device.
    MaxTriggersEvent<public>: listenable(agent) = external {}

    # Resets this device to its original state.
    (/Fortnite.com/Devices/score_manager_device:)Reset<public>(): void = external {}

    # Resets this device to its original state.
    (/Fortnite.com/Devices/score_manager_device:)Reset<public>(Agent: agent): void = external {}

    # Signaled when the this device awards points to an `agent`.
    # Sends the `agent` who received the points.
    ScoreOutputEvent<public>: listenable(agent) = external {}

    # Sets the score to be awarded by the next activation to `Value`.
    SetScoreAward<public>(Value: int): void = external {}

    # Sets the score to be awarded by the next activation to `Agent`'s
    # current score.
    SetToAgentScore<public>(Agent: agent): void = external {}
  }

  # A boss-like environmental encounter that will attack players with
  # different abilities
  scout_spire_device<public> := class<final><concrete>(creative_device_base, has_spire_functionality) {
    # Triggers when the Spire becomes activated from players entering
    # the `Activation Distance`
    ActivateEvent<override>: listenable(?agent) = external {}

    # Triggers when the Spire begins its laser attack
    BeginChargeLaserEvent<public>: listenable(tuple()) = external {}

    # Triggers when the Spire becomes deactivated, either from players leaving
    # the `Activation Distance`
    DeactivateEvent<override>: listenable(tuple()) = external {}

    # Hides the spire immediately without playing any vfx
    #  * Does nothing if the Spire is already destroyed or despawned.
    Despawn<public>(): void = external {}

    # Sets the Spire's health to zero, destroying it.
    #  *  Does nothing if the Spire has not spawned or is already destroyed.
    Destroy<override>(): void = external {}

    # Triggers when the Spire is destroyed from damage or events
    #  * Includes the `agent` that destroyed it, if any.
    DestroyEvent<override>: listenable(?agent) = external {}

    # Disable the device which causes the Spire to become deactivated, stopping
    # the behaviors and attacks, as well as preventing activation when players
    # are within the `Activation Distance`.
    #  * Does nothing if the Spire is destroyed or already disabled.
    Disable<override>(): void = external {}

    # Enable the device, causing the Spire to become activated when players are
    # within the `Activation Distance`.
    #  * Does nothing if the Spire is destroyed or already enabled.
    Enable<override>(): void = external {}

    # Triggers when the Spire shoots its laser attack. Triggers once, even if it
    # shoots at multiple targets
    EndChargeAndFireLaserEvent<public>: listenable(tuple()) = external {}

    # If this Spire is currently activated.
    #  * Succeeds if activated. Fails if deactivated
    #  * An activated Spire will react to enemies and take damage * Becomes
    #    activated from being enabled and players entering
    #    the `Activation Distance`
    IsActivated<override>()<transacts><decides>: void = external {}

    # Succeeds if this Spire's health has reached 0. Fails otherwise.
    IsDestroyed<override>()<transacts><decides>: void = external {}

    # Succeeds if the Spire is enabled and fails if it is disabled.
    #  * While disabled, the Spire is inactive: it will not react to players or
    #    take damage.
    #  * If the Spire is currently despawned, this function instead reports the
    #    enabled state the Spire will have the next time it is spawned.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Succeeds if this Spire is in a spawned state. Fails if the Spire is
    # destroyed or has not spawned.
    IsSpawned<override>()<transacts><decides>: void = external {}

    # Resets the Spire to its initial state.
    (/Fortnite.com/Devices/has_spire_functionality:)Reset<override>(): void = external {}

    # Spawns the Spire, causing it to become visible and enabling collision
    #  *  Does nothing if the Spire is already spawned or destroyed.
    Spawn<override>(): void = external {}

    # Determines the distance where approaching players activate the Spire.
    #  * Values are clamped between `500.0` and `10000.0` cm
    var ActivationDistance<override>: float = external {}

    # The Spire's current health. Clamped between 0 and `MaxHealth`.
    #  * Setting this value does nothing if the Spire is destroyed.
    var Health<override>: float = external {}

    # If the invulnerable shield for this Spire is active. While active, the
    # Spire cannot take damage.
    #  * Setting this value does nothing if the Spire is destroyed.
    var IsShieldActive<public>: logic = external {}

    # Determines the additive vertical force of the impulse applied to targets
    # of the laser attack.
    #  * Values are clamped between `0.0` and `10000.0`
    var LaserAdditionalVerticalImpulseForce<public>: float = external {}

    # Determines how much total damage the laser attack does to buildings.
    #  * Values are clamped between `0.0` and `10000.0`
    var LaserAttackDamageToBuildings<public>: float = external {}

    # Determines how much total damage the laser attack does to creatures.
    #  * Values are clamped between `0.0` and `10000.0`
    var LaserAttackDamageToCreatures<public>: float = external {}

    # Determines how much total damage the laser attack does to guards.
    #  * Values are clamped between `0.0` and `10000.0`
    var LaserAttackDamageToGuards<public>: float = external {}

    # Determines how much total damage the laser attack does to players.
    #  * Values are clamped between `0.0` and `10000.0`
    var LaserAttackDamageToPlayers<public>: float = external {}

    # Determines how much total damage the laser attack does to vehicles.
    #  * Values are clamped between `0.0` and `10000.0`
    var LaserAttackDamageToVehicles<public>: float = external {}

    # Determines how much total damage the laser attack does to wildlife.
    #  * Values are clamped between `0.0` and `10000.0`
    var LaserAttackDamageToWildlife<public>: float = external {}

    # Determines the time it takes for the Spire to charge up its laser attack.
    #  * Values are clamped between `0.5` and `60.0`
    var LaserChargeTime<public>: float = external {}

    # Determines the amount of time that the Spire must wait to use the laser
    # attack after previously using it.
    #  * Values are clamped between `0.5` and `60.0`
    var LaserCooldownTime<public>: float = external {}

    # Determines the radius of the blast from where the laser hits.
    #  * Values are clamped between `100.0` and `1000.0`
    var LaserEffectRadius<public>: float = external {}

    # Determines the multiplicative horizontal force of the impulse applied to
    # targets of the laser attack based on distance.
    #  * Values are clamped between `0.0` and `10000.0`
    var LaserHorizontalImpulseForce<public>: float = external {}

    # Determines the multiplicative vertical force of the impulse applied to
    # targets of the laser attack based on distance.
    #  * Values are clamped between `0.0` and `10000.0`
    var LaserVerticalImpulseForce<public>: float = external {}

    # Determines the number of targets the Spire can shoot lasers at per
    # charged attack.
    #  * Values are clamped between `1` and `50`
    var LasersPerCharge<public>: int = external {}

    # The maximum health of this Spire.
    var MaxHealth<override>: float = external {}

    # Determines if a Spire-specific icon should be displayed on the map while
    # the Spire is spawned.
    var ShowMapIcon<override>: logic = external {}
  }

  # Generates an AI bot that spawns in a location and usually attacks players
  # when they come in range.
  sentry_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when the sentry is alerted to an `agent`.
    # Sends the `agent` who alerted the sentry.
    AlertedEvent<public>: listenable(agent) = external {}

    # Signaled when a sentry attacks an `agent`.
    # Sends the `agent` who is being attacked.
    AttackingEvent<public>: listenable(agent) = external {}

    # Destroys the current sentry.
    DestroySentry<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Signaled when a sentry is eliminated.
    # Sends the `agent` that eliminated the sentry. If the sentry was eliminated
    # by a non-agent then `false` is returned.
    EliminatedEvent<public>: listenable(?agent) = external {}

    # Signaled when the sentry eliminates a creature.
    EliminatingACreatureEvent<public>: listenable(tuple()) = external {}

    # Signaled when a sentry eliminates an `agent`.
    # Sends the `agent` who was eliminated by the sentry.
    EliminatingAgentEvent<public>: listenable(agent) = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Puts the sentry into the alert state.
    EnableAlert<public>(): void = external {}

    # Signaled when the sentry enters the alert state.
    EntersAlertCooldownEvent<public>: listenable(tuple()) = external {}

    # Signaled when the sentry exists the alert state.
    ExitsAlertEvent<public>: listenable(tuple()) = external {}

    # Sets the sentry to the same team `Agent` is on.
    JoinTeam<public>(Agent: agent): void = external {}

    # Puts the sentry into the pacify state, preventing from entering the alert
    # (attacking) state.
    Pacify<public>(): void = external {}

    # Resets the alert state.
    ResetAlertCooldown<public>(): void = external {}

    # Resets the sentry to the original team designated in the device options.
    ResetTeam<public>(): void = external {}

    # Spawns the sentry.
    Spawn<public>(): void = external {}

    # Sets the sentry to target `Agent`. The sentry will not target agents on
    # the same team as the sentry.
    Target<public>(Agent: agent): void = external {}
  }

  using { /Fortnite.com/Vehicles }
  # Verse path: /Fortnite.com/Devices
  # A one stop automated refueling and repairing station for your vehicles.
  service_station_device<public> := class<final><concrete>(creative_device_base, healthful, damageable, enableable) {
    # Damage the `damageable` object anonymously by `Amount`. Setting `Amount`
    # to less than 0 will cause no damage.
    # Use `Damage(:damage_args):void` when damage is being applied from a known
    # instigator and source.
    Damage<override>(Amount: float): void = external {}

    # Damage the `damageable` object by `Args.Amount`. Setting `Amount` to less
    # than 0 will cause no damage.
    Damage<override>(Args: damage_args): void = external {}

    # Signaled when damage is applied to the `damageable` object.
    DamagedEvent<override>(): listenable(damage_result) = external {}

    # Disable this object.
    Disable<override>(): void = external {}

    # Enable this object.
    Enable<override>(): void = external {}

    # Returns the health state of the object. This value will between 0.0
    # and `GetMaxHealth`
    GetHealth<override>()<transacts>: float = external {}

    # Returns the maximum health of the object. This value will be between 1.0
    # and Inf.
    GetMaxHealth<override>()<transacts>: float = external {}

    # Check if any vehicle is inside the service station.
    IsAnyVehicleInside<public>()<transacts><decides>: void = external {}

    # Succeeds if the object is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Sets the health state of the object to `Health`.
    #  * Health state will be clamped between 1.0 and `GetMaxHealth`.
    #  * Health state cannot be directly set to 0.0. To eliminate `healthful`
    #    objects use the `damageable.Damage` functions instead.
    SetHealth<override>(Health: float)<transacts>: void = external {}

    # Sets the maximum health state of the object.
    #  * MaxHealth will be clamped between 1.0 and Inf.
    #  * Current health state will be scaled up or down based on the scale
    #    difference between the old and new MaxHealth state.
    SetMaxHealth<override>(MaxHealth: float)<transacts>: void = external {}

    # Fires when a vehicle enters the service station, returns the vehicle
    # that entered.
    VehicleEnteredEvent<public>: listenable(fort_vehicle) = external {}

    # Fires when a vehicle leaves the service station, returns the vehicle
    # that exited.
    VehicleExitedEvent<public>: listenable(fort_vehicle) = external {}

    # Fires on the first tick of a vehicle refueling, returns the
    # refueled vehicle.
    VehicleFuelingBeginEvent<public>: listenable(fort_vehicle) = external {}

    # Fires when a vehicle is at full fuel, returns the refueled vehicle.
    VehicleFuelingEndEvent<public>: listenable(fort_vehicle) = external {}

    # Fires when a vehicle starts repairing, returns the repaired vehicle.
    VehicleRepairBeginEvent<public>: listenable(fort_vehicle) = external {}

    # Fires when a vehicle is at full health, returns the repaired vehicle.
    VehicleRepairEndEvent<public>: listenable(fort_vehicle) = external {}
  }

  # A single customizable pop up target that can be hit by `agent`s to trigger
  # various events.
  shooting_range_target_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when the target is hit in the bullseye area.
    BullseyeHitEvent<public>: listenable(tuple()) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when the target is hit by an `agent`.
    HitEvent<public>: listenable(tuple()) = external {}

    # Moves an active (standing upright) target down slightly, in an effort to
    # make it harder to hit.
    HopDown<public>(): void = external {}

    # Signaled when the target moves down slightly, making it harder to hit.
    HopDownEvent<public>: listenable(tuple()) = external {}

    # Moves an active (standing upright) target up slightly, in an effort to
    # make it harder to hit.
    HopUp<public>(): void = external {}

    # Signaled when the target moves up slightly, making it harder to hit.
    HopUpEvent<public>: listenable(tuple()) = external {}

    # Signaled when the target takes enough damage to get knocked down.
    KnockdownEvent<public>: listenable(tuple()) = external {}

    # Causes a target to transition from standing upright (active) to lying
    # flat (inactive).
    PopDown<public>(): void = external {}

    # Signaled when the target moves from standing upright to laying flat.
    PopDownEvent<public>: listenable(tuple()) = external {}

    # Causes a target to transition from lying flat (inactive) to standing
    # upright (active).
    PopUp<public>(): void = external {}

    # Signaled when the target moves from laying flat to standing upright.
    PopUpEvent<public>: listenable(tuple()) = external {}

    # Resets the target to its initial settings.
    (/Fortnite.com/Devices/shooting_range_target_device:)Reset<public>(): void = external {}
  }

  # A set of customizable pop up targets that can be hit by players to trigger
  # various events.
  shooting_range_target_track_device<public> := class<final><concrete>(creative_device_base) {
    # Activates the movement track.
    ActivateTrack<public>(): void = external {}

    # Signaled when target is hit in the bullseye area.
    BullseyeHitEvent<public>: listenable(tuple()) = external {}

    # Deactivates the movement track.
    DeactivateTrack<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Disables movement on the track. This prevents any movement from occurring,
    # until track movement is enabled again.
    DisableTrackMovement<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Enables movement on the track. This does not start the target moving, it
    # only enables movement.
    EnableTrackMovement<public>(): void = external {}

    # Signaled when the target is hit by a player.
    HitEvent<public>: listenable(tuple()) = external {}

    # Moves an active (standing upright) target attached to the track down
    # slightly, in an effort to make it harder to hit
    HopDown<public>(): void = external {}

    # Signaled when the target moves down slightly, making it harder to hit.
    HopDownEvent<public>: listenable(tuple()) = external {}

    # Moves an active (standing upright) target attached to the track up
    # slightly, in an effort to make it harder to hit
    HopUp<public>(): void = external {}

    # Signaled when the target moves up slightly, making it harder to hit.
    HopUpEvent<public>: listenable(tuple()) = external {}

    # Signaled when the target is hit by a player.
    KnockdownEvent<public>: listenable(tuple()) = external {}

    # Starts the target moving toward the end of the track.
    MoveToEnd<public>(): void = external {}

    # Starts the target moving toward the start of the track.
    MoveToStart<public>(): void = external {}

    # Causes the target attached to the track to transition from standing
    # upright (active) to lying flat (inactive)
    PopDown<public>(): void = external {}

    # Signaled when the target moves from standing upright to laying flat.
    PopDownEvent<public>: listenable(tuple()) = external {}

    # Causes the target attached to the track to transition from lying flat
    # (inactive) to standing upright (active)
    PopUp<public>(): void = external {}

    # Signaled when the target moves from laying flat to standing upright.
    PopUpEvent<public>: listenable(tuple()) = external {}

    # Resets the target to its initial settings.
    (/Fortnite.com/Devices/shooting_range_target_track_device:)Reset<public>(): void = external {}
  }

  # Used to trigger a custom response to a *Primary* or *Secondary* signal, sent
  # by a *Signal Remote* item.
  signal_remote_manager_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when a player has triggered the *Primary* signal using a *Signal
    # Remote* item.
    # Sends the `agent` that triggered the signal.
    PrimarySignalEvent<public>: listenable(agent) = external {}

    # Signaled when a player has triggered the *Secondary* signal using a
    # *Signal Remote* item.
    # Sends the `agent` that triggered the signal.
    SecondarySignalEvent<public>: listenable(agent) = external {}
  }

  # Used to create a minigame which expects specific input timing from
  # the player.
  # Visuals may vary, but always feature a scrubber that moves from 0.0 to 1.0.
  # Good and perfect zones are defined on the device, describing at what point
  # the player must provide input to succeed.
  skilled_interaction_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Signaled when the `agent` moves from the queue into interacting.
    #  An agent enters the queue if BeginInteract is called for them but there
    #  is no room for them to begin an interaction given the
    #  current configuration.
    #  This event will fire when an agent who is waiting in that queue advances
    #  from it and begins an interaction, removing it from the queue
    AdvanceAgentFromQueueEvent<public>: listenable(agent) = external {}

    # Signaled when the `agent` provides a bad input.
    # Bad input occurs when input is provided while the scrubber is outside the
    # *Good Zone*.
    # Sends the `agent` that provided the input.
    # Sends the `float` position of the meter scrubber from `0.0` to `1.0`.
    BadInputTriggeredEvent<public>: listenable(tuple(agent, float)) = external {}

    # Begins the interaction for the provided `agent`.
    # Will cancel any other interactions already in progress for the `agent` if
    # a queue is not being utilized.
    # If a queue is being utilized and duplicate player entries are not allowed
    # then any duplicate player entries in the queue will not be added.
    # If the number of agents requesting interact fits into the current
    # interaction configuration, then those agents will begin interact
    # immediately and skip the queue entirely.
    BeginInteraction<public>(Agent: agent)<transacts><decides>: void = external {}

    # Begins the interaction for the provided `agent`(s).
    # Will cancel any other interactions already in progress for the `agent` if
    # a queue is not being utilized.
    # If a queue is being utilized and duplicate player entries are not allowed
    # then any duplicate player entries in the queue will not be added.
    # If the number of agents requesting interact fits into the current
    # interaction configuration, then those agents will begin interact
    # immediately and skip the queue entirely.
    BeginInteraction<public>(Agents: []agent)<transacts><decides>: void = external {}

    # Clears the queue of all `agent`(s).
    #  Returns an array of all the players that were still in the queue.
    ClearQueue<public>(): []agent = external {}

    # Disable this device.
    Disable<override>(): void = external {}

    # Fired when the queue empties of all queued agents.
    #  The queue has to have at least one agent in it for this to fire.
    #  If BeginInteraction is called and a queue is not created, then this event
    #  will not be triggered.
    EmptyQueueEvent<public>: listenable(tuple()) = external {}

    # Enable this device.
    Enable<override>(): void = external {}

    # Cancels the interaction, if in progress, for the provided `agent`.
    # Does not clear the queue of any agent awaiting interaction
    EndInteraction<public>(Agent: agent)<transacts><decides>: void = external {}

    # Cancels the interaction, if in progress, for the provided `agent`(s).
    # Does not clear the queue of any agent awaiting interaction
    EndInteraction<public>(Agents: []agent)<transacts><decides>: void = external {}

    # Gets the `agent`(s) who are currently interacting
    GetInteractingAgents<public>(): []agent = external {}

    # Gets the queue of `agent`(s) who are awaiting interaction.
    GetQueue<public>(): []agent = external {}

    # Signaled when the `agent` provides a good input.
    # Good input occurs when input is provided while the scrubber is within the
    # *Good Zone* (excluding the *Perfect Zone*).
    # Sends the `agent` that provided the input.
    # Sends the `float` position of the meter scrubber from `0.0` to `1.0`.
    GoodInputTriggeredEvent<public>: listenable(tuple(agent, float)) = external {}

    # Signaled when the interaction is interrupted.
    # The interaction can be interrupted in several ways.
    # * If the participating `agent` is eliminated or enters a downed state.
    # * If *Deactivate* is called while the interaction is in progress.* If
    #   *Disable* is called while the interaction is in progress.
    InteractionCanceledEvent<public>: listenable(agent) = external {}

    # Signaled when the `agent` fails the interaction.
    # The interaction can be failed in several ways
    # * If the number of bad inputs reaches the *Failure Limit*.
    # * If the interaction has an *Interaction Time Limit* that expires.
    InteractionFailedEvent<public>: listenable(agent) = external {}

    # Signaled when the `agent` starts an interaction.
    # Input is the `agent` which started interacting with the device.
    InteractionStartedEvent<public>: listenable(agent) = external {}

    # Signaled when the `agent` succeeds at the interaction.
    # The interaction is completed depending on the device's configuration.
    # * Once the device's *Success Target* is reached.
    # * Upon a perfect input if using *Instant Success Perfect Behavior*.
    InteractionSucceededEvent<public>: listenable(agent) = external {}

    # Succeeds if the object is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Signaled when the `agent` provides a perfect input.
    # Perfect input occurs when input is provided while the scrubber is within
    # the device's *Perfect Zone*.
    # Sends the `agent` that provided the input.
    # Sends the `float` position of the meter scrubber from `0.0` to `1.0`.
    PerfectInputTriggeredEvent<public>: listenable(tuple(agent, float)) = external {}

    # Signaled when the `agent` is put into the queue but has not started
    # an interaction.
    # If an agent skips the queue and is put directly into interacting, this
    # event is skipped.
    QueueAgentEvent<public>: listenable(agent) = external {}

    # Signaled when the `agent` has been removed from the queue.
    # This can happen in a few ways
    # * An agent is removed without advancing into an interaction.
    # * If `Disable` is called while an agent is in the queue.
    # * The queue size is shrunk, causing agents to be removed.
    RemoveAgentFromQueueEvent<public>: listenable(agent) = external {}

    # Remove `agent`(s) from the queue, has the option to remove all entries
    # that exist for that agent or not
    #  This does not end the interaction for any agents.
    #  Returns the number of agents that were removed.
    RemoveFromQueue<public>(Agents: []agent, AllEntries: logic): int = external {}

    # Maps to the user option 'Allow duplicate Player Entries'
    # If this is toggled while a queue exists then the queue will not be
    # affected, but any new additions to the queue will use the new behavior.
    # ie; if duplicate entries exist and this is set to true, the duplicate
    # entries will not be removed but any new duplicates will be rejected.
    var AllowDuplicatePlayerEntries<public>: logic = external {}

    # Maps to the 'Failure Limit' user option.
    # Determines how many times a bad input can be provided before failing
    # the minigame.
    # Value is clamped between 0 and 5.
    # Any modifications to this event will take effect the next time an
    # interaction is started.
    var FailureLimit<public>: int = external {}

    # Maps to the 'Good Zone Size' user option.
    # Sets the good zone's size as a ratio of the total meter.
    # Value is clamped between 0 and 1.
    # Any modifications to this event will take effect the next time an
    # interaction is started.
    var GoodZoneSize<public>: float = external {}

    # Maps to the 'Interact Time Limit' user option.
    # Sets how long the player has to complete the interaction. Taking too long
    # will result in failure.
    # Value is clamped between 0 and 120 seconds.
    # Any modifications to this event will take effect the next time an
    # interaction is started.
    var InteractTimeLimit<public>: float = external {}

    # Maps to the 'Lock Out on Fail Time' user option.
    # If a bad input is provided, the interact will lock for the amount of time
    # set. Set to 0 to disable this function.
    # Value must be greater than or equal to 0
    # Any modifications to this event will take effect the next time an
    # interaction is started.
    var LockOutOnFailTime<public>: float = external {}

    # Maps to the user option 'Maximum Queued players'.
    # If queue size is changed while players are already queued, then entries
    # will be removed from the list.
    # ie; if you have a queue of 10 agents and then adjust the size to 6, then 4
    # agents will be removed from the queue.
    # each of those agents will receive a AgentRemoveFromQueueEvent
    # Can only be set to values greater than or equal to 0
    var MaximumQueuedPlayers<public>: int = external {}

    # Maps to the 'Movement Speed' user option.
    # Determines how fast the meter moves across the interaction in percent
    # per second.
    # Value is clamped between 1 and 400.
    # Any modifications to this event will take effect the next time an
    # interaction is started.
    var MeterSpeed<public>: float = external {}

    # Maps to the user option for 'Next In Queue execution Delay'
    # Determines how much time to wait (0 being instant), before triggering the
    # next interaction in the queue.
    # When modified will take effect after the current interaction is completed.
    # Can only be set to values greater than or equal to 0
    var NextInQueueExecutionDelay<public>: float = external {}

    # Maps to the 'Perfect Zone Size' user option.
    # Determines the perfect zone's size as a ratio of the good zone.
    # Value is clamped between 0 and 1.
    # Any modifications to this event will take effect the next time an
    # interaction is started.
    var PerfectZoneSize<public>: float = external {}

    # Maps to the 'Success Target' user option.
    # Sets how many successful inputs are required for the minigame to complete.
    # Value is clamped between 0 and 5.
    # Any modifications to this event will take effect the next time an
    # interaction is started.
    var SuccessTarget<public>: int = external {}

    # Maps to the user option for 'Synchronous Player Limit'.
    # If the queue is configured to be synchronous, this is the number of
    # players that will interact at the same time before moving onto the next
    # batch of agents in the queue.
    # When modified, it will take effect on the next Interaction, and does not
    # affect any active interaction.
    # Can only be set to values greater than or equal to 0
    var SynchronousPlayerLimit<public>: int = external {}
  }

  # Used to create a zone where players are put into a skydive state. Can
  # customize the amount of force used to push the player, and how fast players
  # are launched into the air. The direction of the push is in relation to the
  # device, so you can rotate and overlap several devices, then use variable
  # speeds to create pneumatic tubes that propel players in different
  # directions. You can even create unique traversal (traveling) options, where
  # players can use these zones to reach places on your island they couldn't
  # reach any other way.
  skydive_volume_device<public> := class<final><concrete>(effect_volume_device) {
    # Signaled when an `agent` enters the volume.
    # Sends the `agent` that entered the volume.
    AgentEntersEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` exits the volume.
    # Sends the `agent` that exited the volume.
    AgentExitsEvent<public>: listenable(agent) = external {}

    # Disables volume locking which prevents users from leaving the volume once
    # they've entered.
    DisableVolumeLocking<public>(): void = external {}

    # Enables volume locking which prevents users from leaving the volume once
    # they've entered.
    EnableVolumeLocking<public>(): void = external {}

    # Returns an array of agents that are currently occupying the volume.
    GetAgentsInVolume<public>()<reads>: []agent = external {}

    # Is true when `Agent` is in the volume.
    IsInVolume<public>(Agent: agent)<transacts><decides>: void = external {}

    # Signaled when the zone changes from occupied to empty.
    # Sends the `agent` that last left the volume.
    ZoneEmptiedEvent<public>: listenable(agent) = external {}

    # Signaled when the zone changes from empty to occupied.
    # Sends the `agent` that entered the volume.
    ZoneOccupiedEvent<public>: listenable(agent) = external {}
  }

  @deprecated { Message := "This type is deprecated." }
  # Controls how the sky looks, as well as giving you options for changing the
  # sun, clouds, stars or other objects in the sky above your island. You can
  # control the sun and moon, and add other atmospheric elements like stars, fog
  # and clouds. You can change the color of your light source, and blend
  # different colors for your island's sky to create the perfect atmosphere for
  # your game.
  skydome_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}
  }

  # Enum for determining if a spawner should spawn when it becomes enabled
  spawn_on_enable_behavior<public> := enum<open> {
    Always

    IfNone

    Never
  }

  # Results for `SpawnProp`.
  spawn_prop_result<public><native> := enum {
    # The asset is not a valid `creative_prop`.
    InvalidAsset

    # The spawn point contains NaN or Inf.
    InvalidSpawnPoint

    # Success.
    Ok

    # The spawn point is outside the island's boundaries.
    SpawnPointOutOfBounds

    # More props have been spawned than are permitted by the island's rules
    # (currently 100 per script device and 200 total per island).
    TooManyProps

    # An unknown error occurred. If this happens frequently, contact
    # Epic support.
    UnknownError
  }

  # A Destroyable environment prop that when destroyed, drops loot. When players
  # approach the Spire Spike, they start a countdown to a knockback ability.
  # When players are knocked back, they do not receive damage from the knockback
  # ability or take fall damage. They can destroy structures near the knockback
  # location. Damaging the spike can also start the countdown to the knockback
  # or restart the countdown if it is already started.
  spire_spike_device<public> := class<final><concrete>(creative_device_base) {
    # Force begins the knockback charge timer. Will restart the charge timer if
    # already active.
    ChargeKnockback<public>(): void = external {}

    # Despawns the Spire Spike. It will not drop loot.
    Despawn<public>(): void = external {}

    # Destroy the Spire Spike. Will cause the Spire Spike to drop its loot.
    Destroy<public>(Instigator: ?agent): void = external {}

    # Triggers when the Spire Spike is destroyed.
    # Includes the `agent` that destroyed it, if any.
    DestroyEvent<public>: listenable(?agent) = external {}

    # Returns if Spire Spike is currently spawned.
    IsSpawned<public>()<transacts><decides>: void = external {}

    # Force the Spire Spike to trigger its knockback ability immediately.
    Knockback<public>(): void = external {}

    # Triggers when the Spire Spike does its knockback ability.
    KnockbackEvent<public>: listenable(tuple()) = external {}

    # Spawn the Spire Spike. Resets CurrentHealth back to max health. Resets any
    # timers currently active.
    Spawn<public>(): void = external {}

    # Additive vertical force on the knockback ability. Clamped between `0.0`
    # and `100.0`.
    var AdditionalVerticalKnockback<public>: float = external {}

    # Determine if the Spire Spike should drop loot when destroyed or not.
    var CanGrantItems<public>: logic = external {}

    # The current health of the Spire Spike. Setting to `0.0` or negative will
    # destroy the Spire Spike. Clamps to the maximum of MaxHealth.
    var CurrentHealth<public>: float = external {}

    # Horizontal force on the knockback ability. Clamped between `0.0`
    # and `100.0`.
    var HorizontalKnockbackMultiplier<public>: float = external {}

    # Determines if the Spire Spike can take any damage.
    var IsInvulnerable<public>: logic = external {}

    # The remaining time (in seconds) on the knockback charge timer. Clamped
    # between `0.0` and `60.0`.
    #  * When setting, this also sets the length of this Spire Spike's future
    #    knockback charge timers.
    #  * If there is no active timer, getting returns `0.0`.
    var KnockbackChargeTimer<public>: float = external {}

    # The length of the knockback charge timer in seconds, regardless of the
    # timer's current state. Clamped between `0.0` and `60.0`.
    var KnockbackChargeTimerLength<public>: float = external {}

    # The range (in meters) a player needs to be within to trigger the proximity
    # countdown. This is also the range of the knockback abilities affected
    # targets. Clamped between `2.0` and `10.0`.
    var KnockbackTriggerRange<public>: float = external {}

    # The max health of the Spire Spike. Must be greater than or equal to `1.0`.
    # Current health will be scaled up or down based on the scale difference
    # between the old and new MaxHealth.
    var MaxHealth<public>: float = external {}

    # Determines if the knockback ability should charge once a player has
    # entered the trigger range.
    var ShouldChargeKnockbackOnPlayerProximity<public>: logic = external {}

    # Determines if taking damage should start the knockback charge timer. If
    # the timer was already active and this is true, taking damage will restart
    # the timer.
    var ShouldKnockbackChargeFromTakingDamage<public>: logic = external {}

    # Determines if structures should be destroyed if a player is knocked back
    # into them.
    var ShouldKnockbackDestroyStructures<public>: logic = external {}

    # Vertical force on the knockback ability. Clamped between `0.0`
    # and `100.0`.
    var VerticalKnockbackMultiplier<public>: float = external {}
  }

  # A device that generates a scoreboard stat that can be used by the game to
  # determine Game End and Round End conditions.
  # The stat can apply to individual players, teams, or everyone in the match.
  # It can also generate a Level that will increment by 1 each time Value
  # reaches *Max Value*, resetting Value to 0 when Level increments.
  stat_creator_device<public> := class<final><concrete>(creative_device_base) {
    # Returns stat Level for `Agent`.
    # Succeeds if *Number of Levels* is set to greater than 0, *Scope* is set to
    # *Player* and `Agent` passes the requirement checks on the device.
    GetLevel<public>(Agent: agent)<transacts><decides>: int = external {}

    # Returns stat Level for `Team`.
    # Succeeds if *Number of Levels* is set to greater than 0, *Scope* is set to
    # *Team* and the `Team` passes the requirement checks on the device.
    GetLevel<public>(Team: team)<transacts><decides>: int = external {}

    # Returns stat Level for the match.
    # Succeeds if *Number of Levels* is set to greater than 0 and *Scope* is set
    # to *Match*.
    GetLevelForMatch<public>()<transacts><decides>: int = external {}

    # Returns the name for the stat that is generated by this Stat Creator.
    GetName<public>(): string = external {}

    # Returns stat Value for `Agent`.
    # Succeeds if *Scope* is set to *Player* and `Agent` passes the requirement
    # checks on the device.
    GetValue<public>(Agent: agent)<transacts><decides>: int = external {}

    # Returns stat Value for `Team`.
    # Succeeds if *Scope* is set to *Team* and `Team` passes the requirement
    # checks on the device.
    GetValue<public>(Team: team)<transacts><decides>: int = external {}

    # Returns stat Value for the match.
    # Succeeds if *Scope* is set to *Match*.
    GetValueForMatch<public>()<transacts><decides>: int = external {}

    # Signaled when the stat changes Level.
    # Sends a tuple of the instigating `agent` (or `false` if none) and the
    # new Level.
    LevelChangedEvent<public>: listenable(tuple(?agent, int)) = external {}

    # Signaled when an `agent` reaches the maximum stat value. This occurs when
    # the stat reaches *Max Value* if the device has no levels, or *Max Level*
    # if that option is set.
    # Sends the `agent` that caused the stat event that changed the level and
    # the new level as an `int` .
    MaximumReachedEvent<public>: listenable(tuple(?agent, int)) = external {}

    # Updates stat Level for `Agent`.
    # Succeeds if *Number of Levels* is set to greater than 0 and *Scope* is set
    # to *Agent*.
    # Altering stat Level will set `Agent`'s stat Value to 0.
    SetLevel<public>(Agent: agent, Level: int)<transacts><decides>: void = external {}

    # Updates stat Level for `Team`.
    # Succeeds if *Number of Levels* is set to greater than 0 and *Scope* is set
    # to *Team*.
    # Altering stat Level will set `Team`'s stat Value to 0.
    SetLevel<public>(Team: team, Level: int)<transacts><decides>: void = external {}

    # Updates stat Level for the match.
    # Succeeds if *Number of Levels* is set to greater than 0 and *Scope* is set
    # to *Match* .
    # Altering stat Level will set the Match's stat Value to 0.
    SetLevelForMatch<public>(Level: int)<transacts><decides>: void = external {}

    # Updates stat Value for `Agent`.
    # Succeeds if *Scope* is set to *Agent* and `Agent` passes the requirement
    # checks on the device.
    # If the stat does not have levels, `Value` is clamped between 0 and
    # *Max Value*.
    # If the stat does have levels, the Value is not clamped and setting a value
    # below 0 or above *Max Value* will decrement or increment the level
    # appropriately. e.g. if *Number of Levels* is 10, *Max Value is 100* and
    # you are currently level 0, a `Value` of 550 will set you to Level 5 and
    # Value 50.
    SetValue<public>(Agent: agent, Value: int)<transacts><decides>: void = external {}

    # Updates stat Value for `Team`.
    # Succeeds if *Scope* is set to *Team* and `Team` passes the requirement
    # checks on the device.
    # If the stat does not have levels, `Value` is clamped between 0 and
    # *Max Value*.
    # If the stat does have levels, the Value is not clamped and setting a value
    # below 0 or above *Max Value* will decrement or increment the level
    # appropriately. e.g. if *Number of Levels* is 10, *Max Value is 100* and
    # you are currently level 0, a `Value` of 550 will set you to Level 5 and
    # Value 50.
    SetValue<public>(Team: team, Value: int)<transacts><decides>: void = external {}

    # Updates stat Value for the match.
    # Succeeds if *Scope* is set to *Match*.
    # If the stat does not have levels, `Value` is clamped between 0 and
    # *Max Value*.
    # If the stat does have levels, the Value is not clamped and setting a value
    # below 0 or above *Max Value* will decrement or increment the level
    # appropriately. e.g. if *Number of Levels* is 10, *Max Value is 100* and
    # you are currently level 0, a `Value` of 550 will set you to Level 5 and
    # Value 50.
    SetValueForMatch<public>(Value: int)<transacts><decides>: void = external {}

    # Signaled when the stat changes Value.
    # Sends a tuple of the instigating `agent` (or `false` if none) and the new
    # Value. Value increases to a maximum of *Max Value*. If the stat has not
    # yet reached *Max Level* then Value will reset to 0 and Level will
    # increment by 1.
    ValueChangedEvent<public>: listenable(tuple(?agent, int)) = external {}
  }

  # Used to increase or decrease a stat for an `agent`.
  stat_powerup_device<public> := class<final><concrete>(powerup_device) {
    # Returns the current *Magnitude* for the powerup.
    # For the Stat Powerup, this is the value of the stat that the powerup will
    # add or remove to a player that picks up the powerup.
    GetMagnitude<public>()<transacts>: float = external {}

    # Sets the *Magnitude* for this powerup, clamped to the Min and Max defined
    # in the device.
    # Will not apply to any currently applied effects.
    # For the Stat Powerup, this is the value of the stat that the powerup will
    # add or remove to a player that picks up the powerup.
    SetMagnitude<public>(Magnitude: float): void = external {}
  }

  # Base class for various specialized storm devices. See
  # also: * `basic_storm_controller_device` * `advanced_storm_controller_device`
  storm_controller_device<public> := class<epic_internal><abstract>(creative_device_base) {
    # Destroys the storm.
    DestroyStorm<public>(): void = external {}

    # Generates the storm. *Generate Storm On Game Start* must be set to *No* if
    # you choose to use `GenerateStorm`.
    GenerateStorm<public>(): void = external {}

    # Moves the `storm_controller_device` to the specified `Position` and
    # `Rotation` over the specified time, in seconds.
    # Existing storms will not target the new location, but newly generated
    # storms will.
    MoveTo<override>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation,
      OverTime: float
    )<suspends>: move_to_result = external {}

    # Moves the `storm_controller_device` to the specified `Transform` over the
    # specified time, in seconds.
    # Existing storms will not target the new location, but newly generated
    # storms will.
    MoveTo<override>(
      Transform: (/UnrealEngine.com/Temporary/SpatialMath:)transform,
      OverTime: float
    )<suspends>: move_to_result = external {}

    # Signaled when storm resizing ends. Use this with the *On Finish Behavior*
    # option for better controls.
    PhaseEndedEvent<public>: listenable(tuple()) = external {}

    # Teleports the `storm_controller_device` to the specified `Position`
    # and `Rotation`.
    # Existing storms will not target the new location, but newly generated
    # storms will.
    TeleportTo<override>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation
    )<transacts><decides>: void = external {}

    # Teleports the `storm_controller_device` to the specified location defined
    # by `Transform`, also applies rotation and scale accordingly.
    # Existing storms will not target the new location, but newly generated
    # storms will.
    TeleportTo<override>(
      Transform: (/UnrealEngine.com/Temporary/SpatialMath:)transform
    )<transacts><decides>: void = external {}
  }

  # Used to spawn and configure an aerial supply drop that can provide players
  # with customized weapons/supplies.
  supply_drop_spawner_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when the balloon on the supply crate is popped.
    # Sends the `?agent` that popped the balloon. If no `agent` popped the
    # balloon returns `false`.
    BalloonPoppedEvent<public>: listenable(?agent) = external {}

    # Destroys the balloon and causes the supply crate to freefall.
    DestroyBalloon<public>(): void = external {}

    # Signaled when the supply crate is destroyed.
    # Sends the destroying `agent`. If no `agent` destroyed the crate then
    # `false` is returned.
    DestroyCrateEvent<public>: listenable(?agent) = external {}

    # Destroys supply drops spawned by this device.
    DestroySpawnedDrops<public>(): void = external {}

    # Signaled when the supply crate lands for the first time.
    LandingEvent<public>: listenable(tuple()) = external {}

    # Locks the supply crate so `agent`s cannot open it.
    Lock<public>(): void = external {}

    # Opens the supply crate, ignoring the locked or unlocked state. `Agent`
    # acts as the instigator of the open action.
    Open<public>(Agent: agent): void = external {}

    # Signaled when the supply crate is opened.
    # Sends the `agent` that opened the crate.
    OpenedEvent<public>: listenable(agent) = external {}

    # Spawns a supply drop provided one hasn't already spawned.
    Spawn<public>(): void = external {}

    # Spawns a supply drop provided one hasn't already spawned. *Owning Team* is
    # set to `Agent`'s team.
    Spawn<public>(Agent: agent): void = external {}

    # Unlocks the supply crate so `agent`s can open it.
    Unlock<public>(): void = external {}
  }

  # DEPRECATED This device is no longer supported.Used to inform players of
  # other content made by a creator using a Support-A-Creator code. When players
  # activate the device, it will bring up the same Support-A-Creator dialog box
  # they would see in the Creative hub. The Support-A-Creator information shows
  # when the dialog box opens for the player.
  support_a_creator_device<public> := class<final><concrete>(creative_device_base) {}

  # Used to allow agents to turn other linked devices on/off or other custom
  # state changes.
  switch_device<public> := class<final><concrete>(creative_device_base) {
    # Checks the device state with `Agent` acting as the instigator of
    # the action.
    CheckState<public>(Agent: agent): void = external {}

    # Clears persistence data for all `agent`s.
    ClearAllPersistenceData<public>(): void = external {}

    # Signaled when the persistent data is cleared by the specified `agent`.
    # Sends the `agent` that cleared persistent data on the device.
    ClearEvent<public>: listenable(agent) = external {}

    # Clears persistence data for `Agent`.
    ClearPersistenceData<public>(Agent: agent): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Returns the time, in seconds, before the switch will reset itself
    # to default.
    #  Returns -1.0 if *Store State Per Player* is *Yes* or if  there is no
    #  active reset timer.
    GetCurrentResetTime<public>(): float = external {}

    # Returns the time, in seconds, before the switch will reset itself to
    # default for *Agent*.
    #  Returns -1.0 if there is no active reset timer.
    GetCurrentResetTime<public>(Agent: agent): float = external {}

    # Succeeds if the current state of this switch is on, fails otherwise. Use
    # this overload  of `GetCurrentState` when this device has *Store State Per
    # Player* set to *No*.
    GetCurrentState<public>()<transacts><decides>: void = external {}

    # Succeeds if the current state of this switch is on, fails otherwise. Use
    # this overload  of `GetCurrentState` when this device has *Store State Per
    # Player* set to *Yes*.
    GetCurrentState<public>(Agent: agent)<transacts><decides>: void = external {}

    # Returns the *Interaction Time* required to activate this device
    # (in seconds).
    GetInteractionTime<public>()<transacts>: float = external {}

    # Returns the value of *State Reset Time*, in seconds, for the device.
    # Returns -1.0 if *State Reset Time* is not used.
    GetStateResetTime<public>()<transacts>: float = external {}

    # Returns the value of *State Reset Time*, in seconds, for the device, for a
    # specific player. Returns -1.0 if *State Reset Time* is not used.
    GetStateResetTime<public>(Agent: agent)<transacts>: float = external {}

    # Signaled if the switch is off when the state is checked.
    IfOffWhenCheckedEvent<public>: listenable(tuple()) = external {}

    # Signaled if the switch is on when the state is checked.
    IfOnWhenCheckedEvent<public>: listenable(tuple()) = external {}

    # Query whether this device has a single global on/off state, or has a
    # personalized on/off state for each individual agent.
    IsStatePerAgent<public>()<transacts><decides>: void = external {}

    # Loads the device state with `Agent` acting as the instigator of
    # the action.
    LoadState<public>(Agent: agent): void = external {}

    # Loads the device state for all players.
    LoadStateForAll<public>(): void = external {}

    # Saves the device state with `Agent` acting as the instigator of
    # the action.
    SaveState<public>(Agent: agent): void = external {}

    # Saves the device state for all players
    SaveStateForAll<public>(): void = external {}

    # Sets the *Interaction Time* required to activate this device (in seconds).
    SetInteractionTime<public>(Time: float): void = external {}

    # Sets the state of the switch to a specific value for a specific `Agent`.
    #  Use when the device has *Store State Per Player* set to *Yes*.
    SetState<public>(Agent: agent, State: logic): void = external {}

    # Sets the state of the switch to a specific value.
    #  Use when the device has *Store State Per Player* set to *No*.
    SetState<public>(State: logic): void = external {}

    # Updates the *State Reset Time* for the device, in seconds,for a specific
    # player (if *Store State Per Player* is *Yes*), clamped to the Min and Max
    # defined in the device.
    #  This will not apply to any state reset timers currently in effect.
    #  Set to 0.0 to disable the State Reset Time. Set to less than 0.0 to reset
    #  to default.
    SetStateResetTime<public>(Agent: agent, Time: float): void = external {}

    # Updates the *State Reset Time* for the device, in seconds, clamped to the
    # Min and Max defined in the device.
    #  This will not apply to any state reset timers currently in effect.
    #  Set to 0.0 to disable the State Reset Time. Set to less than 0.0 to reset
    #  to default.
    SetStateResetTime<public>(Time: float): void = external {}

    # Sets the *Turn Off Text* to be displayed to a user when the switch is
    # currently on, and offers an interaction to switch it off. Clamped to
    # 150 characters.
    SetTurnOffInteractionText<public>(Text: message): void = external {}

    # Sets the *Turn On Text* to be displayed to a user when the switch is
    # currently off, and offers an interaction to switch it on. Clamped to
    # 150 characters.
    SetTurnOnInteractionText<public>(Text: message): void = external {}

    # Signaled when the switch state changes.
    StateChangesEvent<public>: listenable(tuple()) = external {}

    # Signaled when the switch state is loaded by the specified `agent`.
    # Sends the `agent` that loaded the state on the device.
    StateLoadEvent<public>: listenable(agent) = external {}

    # Signaled when the switch state is saved.
    StateSaveEvent<public>: listenable(tuple()) = external {}

    # Toggles between `TurnOn` and `TurnOff` with `Agent` acting as the
    # instigator of the action.
    ToggleState<public>(Agent: agent): void = external {}

    # Turns off the device with `Agent` acting as the instigator of the action.
    TurnOff<public>(Agent: agent): void = external {}

    # Turns on this device with `Agent` acting as the instigator of the action.
    TurnOn<public>(Agent: agent): void = external {}

    # Signaled when the switch is turned off by the specified `agent`.
    # Sends the `agent` that turned off the device.
    TurnedOffEvent<public>: listenable(agent) = external {}

    # Signaled when the switch is turned on by the specified `agent`.
    # Sends the `agent` that turned on the device.
    TurnedOnEvent<public>: listenable(agent) = external {}
  }

  # Used to place the Infinity Blade on your island. When placed, the Infinity
  # Blade becomes available to any player regardless of team affiliation.
  sword_in_the_stone_device<public> := class<final><concrete>(creative_device_base) {}

  # Provides team and inventory configurations that go beyond the choices the My
  # Island settings provide.
  # Can also be used to customize individual devices and create variations in
  # team setup.
  team_settings_and_inventory_device<public> := class<final><concrete>(creative_device_base) {
    # Ends the round and *Team* wins the round.
    EndRound<public>(): void = external {}

    # Signaled when an enemy of *Team* is eliminated by a team member.
    # Sends the `agent` team member who eliminated the enemy.
    EnemyEliminatedEvent<public>: listenable(agent) = external {}

    # Returns an array of agents that are currently of the team defined by
    # this device.
    GetTeamMembers<public>()<reads>: []agent = external {}

    # Is true if `Agent` is on *Team*.
    IsOnTeam<public>(Agent: agent)<transacts><decides>: void = external {}

    # Removes the `agent` from its Temporary Team.
    # Decides based on whether the `agent` was on a Temporary Team.
    # This will return them to the team they were on before they joined a
    # Temporary Team
    RemoveTemporaryMemberFromTeam<public>(Agent: agent): void = external {}

    # Returns all temporary team members for this Device's Team Setting Value
    # back to their original Teams.
    # If the device is configured to All, then this function will remove all
    # Temporary Team members from any Temporary Team they are on, returning them
    # to their original team.
    RemoveTemporaryMembersFromTeam<public>(): void = external {}

    # Spawn `Player` from the most appropriate `player_spawner_device` available
    # (team match, highest priority, enemy proximity, etc).
    # Uses the device's `Should Respawn Alive Players` setting to control
    # behavior when called on an alive player.
    # If no valid spawner is found, the player will respawn from skydive.
    RespawnAtPlayerSpawner<public>(Player: player): void = external {}

    # Spawn `Player` from the most appropriate `player_spawner_device`, selected
    # from the provided `SpawnerGroup` array.
    # Uses the device's `Should Respawn Alive Players` setting to control
    # behavior when called on an alive player.
    # If no valid spawner is found, the player will respawn from skydive.
    RespawnAtPlayerSpawner<public>(Player: player, SpawnerGroup: []player_spawner_device): void = external {}

    # Signaled when a member of *Team* is eliminated.
    # Sends the `agent` that was eliminated.
    TeamMemberEliminatedEvent<public>: listenable(agent) = external {}

    # Signaled when a member of *Team* is spawned.Sends the `agent` that
    # has spawned.
    TeamMemberSpawnedEvent<public>: listenable(agent) = external {}

    # Signaled when *Team* runs out of respawns.
    TeamOutOfRespawnsEvent<public>: listenable(tuple()) = external {}

    # This variable maps to the 'Dynamic Team Emotes' user option.
    # Modifying this value does not affect the state of any existing Temporary
    # Team member.
    # If a player is currently on a Temporary Team, they will maintain access to
    # the leave team emote regardless of this value.
    # Available values:
    # * If this option is unset, use the global setting configured in
    #   Island Settings
    # * If this is set to TRUE, it allows members of this team to Emote and
    #   invite other players to their team.
    # * If this is set to FALSE, it prevents members of this team from using an
    #   Emote to invite other players to this team.
    var AllowTemporaryTeamMemberInvitations<public>: ?logic = external {}
  }

  # Customizable rift that allows `agent`s and `creative_props` to move
  # instantly between locations. You can use this to move players around your
  # island, or create multi-island experiences with teleporters that take
  # players from one island to another.
  teleporter_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Teleport `Agent` to the target group using this device.
    Activate<public>(Agent: agent): void = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    # Teleport `Prop` to the target group using this device.
    Activate<public>(Prop: creative_prop): void = external {}

    # When a link is activated, the current destination teleporter will be able
    # to bring the `agent` back to this origin teleporter. Both origin and
    # destination teleporters need to have this activated to work as expected.
    ActivateLinkToTarget<public>(): void = external {}

    # Deactivates any currently active Link. The current destination teleporter
    # will no longer be able to return the agent to this origin teleporter.
    DeactivateLinkToTarget<public>(): void = external {}

    Disable<override>(): void = external {}

    Enable<override>(): void = external {}

    # Signaled when an `agent` enters this device.
    # Sends the `agent` that entered this device.
    EnterEvent<public>: listenable(agent) = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    # Signaled when a 'creative_prop' enters this device.
    # Sends the 'creative_prop' that entered this device.
    EnterPropEvent<public>: listenable(creative_prop) = external {}

    IsEnabled<override>()<transacts><decides>: void = external {}

    # Resets the currently selected destination teleporter, and selects an
    # eligible destination. If the target is a *Teleporter Group*, this may be
    # another randomly chosen `teleporter_device` from that group.
    ResetLinkToTarget<public>(): void = external {}

    # Teleport `Agent` to this device.
    Teleport<public>(Agent: agent): void = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    # Teleport `Prop` to this device.
    Teleport<public>(Prop: creative_prop): void = external {}

    @available { MinUploadedAtFNVersion := 4300 }
    # Signaled when a `creative_prop` emerges from this device.
    # Sends the `creative_prop` that emerged from this device.
    TeleportPropEvent<public>: listenable(creative_prop) = external {}

    # Signaled when an `agent` emerges from this device.
    # Sends the `agent` that emerged from this device.
    TeleportedEvent<public>: listenable(agent) = external {}
  }

  # Configures game modes where players can start or stop timers to advance
  # gameplay objectives, such as Attack/Defend Bomb objectives.
  timed_objective_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when the objective begins.
    # Sends the `agent` that started the timer.
    BeganEvent<public>: listenable(agent) = external {}

    # Starts the objective with `Agent` acting as the user the interacted
    # this device.
    Begin<public>(Agent: agent): void = external {}

    # Completes the objective with `Agent` acting as the user the interacted
    # this device.
    Complete<public>(Agent: agent): void = external {}

    # Signaled when the objective is completed.
    # Sends the `agent` that started the timer or completed the timer by
    # calling `Complete`.
    CompletedEvent<public>: listenable(agent) = external {}

    # Disables the objective for `Agent`.
    Disable<public>(Agent: agent): void = external {}

    # Enables the objective for `Agent`.
    Enable<public>(Agent: agent): void = external {}

    # Ends the objective with `Agent` acting as the user the interacted
    # this device.
    End<public>(Agent: agent): void = external {}

    # Signaled when the objective ends.
    # Sends the `agent` that stopped the timer.
    EndedEvent<public>: listenable(agent) = external {}

    # Makes this device invisible.
    Hide<public>(): void = external {}

    # Pauses the objective with `Agent` acting as the user the interacted
    # this device.
    Pause<public>(Agent: agent): void = external {}

    # Signaled when the objective is paused.
    # Sends the `agent` that paused the timer.
    PausedEvent<public>: listenable(agent) = external {}

    # Restarts the objective with `Agent` acting as the user the interacted
    # this device.
    Restart<public>(Agent: agent): void = external {}

    # Signaled when the objective is restarted.
    # Sends the `agent` that restarted the timer.
    RestartedEvent<public>: listenable(agent) = external {}

    # Resumes the objective with `Agent` acting as the user the interacted
    # this device.
    Resume<public>(Agent: agent): void = external {}

    # Signaled when the objective is resumed.
    # Sends the `agent` that resumed the timer.
    ResumedEvent<public>: listenable(agent) = external {}

    # Makes this device visible.
    Show<public>(): void = external {}
  }

  # Provides a way to keep track of the time something has taken, either for
  # scoreboard purposes, or to trigger actions. It can be configured in several
  # ways, either acting as a countdown to an event that is triggered at the end,
  # or as a stopwatch for an action that needs to be completed before a set time
  # runs out.
  timer_device<public> := class<final><concrete>(creative_device_base) {
    # Clears this device's saved data for `Agent`.
    ClearPersistenceData<public>(Agent: agent): void = external {}

    # Clears this device's saved data for all `agent`s.
    ClearPersistenceDataForAll<public>(): void = external {}

    # Clears this device's saved data for all `agent`s.
    ClearPersistenceDataForAll<public>(Agent: agent): void = external {}

    # Completes the timer.
    Complete<public>(): void = external {}

    # Completes the timer for `Agent`.
    Complete<public>(Agent: agent): void = external {}

    # Completes the timer for all `agent`s.
    CompleteForAll<public>(): void = external {}

    # Completes the timer for all `agent`s.
    CompleteForAll<public>(Agent: agent): void = external {}

    # Disables this device. While disabled this device will not receive signals.
    Disable<public>(): void = external {}

    # Disables this device for `Agent`. While disabled this device will not
    # receive signals.
    Disable<public>(Agent: agent): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Enables this device for `Agent`.
    Enable<public>(Agent: agent): void = external {}

    # Signaled when the timer completes or ends with failure.
    # Sends the `agent` that activated the timer, if any.
    FailureEvent<public>: listenable(?agent) = external {}

    # Returns the remaining time (in seconds) on the timer if it is set to
    # be global.
    GetActiveDuration<public>()<transacts>: float = external {}

    # Returns the remaining time (in seconds) on the timer for `Agent`.
    GetActiveDuration<public>(Agent: agent)<transacts>: float = external {}

    # Returns the maximum duration of the timer (in seconds).
    GetMaxDuration<public>()<transacts>: float = external {}

    # Succeeds if this device is tracking timer state for each individual
    # `agent` independently. Fails if state is being tracked globally for
    # all `agent`'s.
    IsStatePerAgent<public>()<transacts><decides>: void = external {}

    # Loads this device's saved data for `Agent`.
    Load<public>(Agent: agent): void = external {}

    # Pauses the timer.
    Pause<public>(): void = external {}

    # Pauses the timer for `Agent`.
    Pause<public>(Agent: agent): void = external {}

    # Pauses the timer for all `agent`s.
    PauseForAll<public>(): void = external {}

    # Pauses the timer for all `agent`s.
    PauseForAll<public>(Agent: agent): void = external {}

    # Resets the timer back to its base time and stops it.
    (/Fortnite.com/Devices/timer_device:)Reset<public>(): void = external {}

    # Resets the timer back to its base time and stops it for `Agent`.
    (/Fortnite.com/Devices/timer_device:)Reset<public>(Agent: agent): void = external {}

    # Resets the timer back to its base time and stops it for all `agent`s.
    ResetForAll<public>(): void = external {}

    # Resets the timer back to its base time and stops it for all `agent`s.
    ResetForAll<public>(Agent: agent): void = external {}

    # Resumes the timer.
    Resume<public>(): void = external {}

    # Resumes the timer for `Agent`.
    Resume<public>(Agent: agent): void = external {}

    # Resumes the timer for all `agent`s.
    ResumeForAll<public>(): void = external {}

    # Resumes the timer for all `agent`s.
    ResumeForAll<public>(Agent: agent): void = external {}

    # Saves this device's data for `Agent`.
    Save<public>(Agent: agent): void = external {}

    # Sets the remaining time (in seconds) on the timer, if active. Use this
    # function if the timer is set to use the same time for all `agent`'s.
    SetActiveDuration<public>(Time: float): void = external {}

    # Sets the remaining time (in seconds) on the timer, if active, on `Agent`.
    SetActiveDuration<public>(Time: float, Agent: agent): void = external {}

    # Sets the lap time indicator for `Agent`.
    SetLapTime<public>(Agent: agent): void = external {}

    # Sets the lap time indicator for all `agent`s.
    SetLapTimeForAll<public>(): void = external {}

    # Sets the lap time indicator for all `agent`s.
    SetLapTimeForAll<public>(Agent: agent): void = external {}

    # Sets the maximum duration of the timer (in seconds).
    SetMaxDuration<public>(Time: float): void = external {}

    # Starts the timer.
    Start<public>(): void = external {}

    # Starts the timer for `Agent`.
    Start<public>(Agent: agent): void = external {}

    # Starts the timer for all `agent`s.
    StartForAll<public>(): void = external {}

    # Starts the timer for all `agent`s.
    StartForAll<public>(Agent: agent): void = external {}

    # Signaled when the timer enters *Urgency Mode*.
    # Sends the `agent` that activated the timer, if any.
    StartUrgencyModeEvent<public>: listenable(?agent) = external {}

    # Signaled when the timer completes or ends with success.
    # Sends the `agent` that activated the timer, if any.
    SuccessEvent<public>: listenable(?agent) = external {}
  }

  # Allows creation and HUD tracking of custom objectives for `agent`s
  # to complete.
  tracker_device<public> := class<final><concrete>(creative_device_base) {
    # Assigns the device to `Agent` (and any `agent`s sharing progress).
    Assign<public>(Agent: agent): void = external {}

    # Assigns this device to all valid `agent`s.
    AssignToAll<public>(): void = external {}

    # Clears tracked progress for `Agent`. Only valid if *Use Persistence* is
    # set to *Use*.
    ClearPersistence<public>(Agent: agent): void = external {}

    # The objective immediately completes.
    Complete<public>(Agent: agent): void = external {}

    # Signaled when the tracked value reaches `GetTarget` for an `agent`.
    # Sends the `agent` that reached `GetTarget` for their tracked value.
    CompleteEvent<public>: listenable(agent) = external {}

    # Decreases the target value for `Agent` by 1.
    DecreaseTargetValue<public>(Agent: agent): void = external {}

    # Decrease the tracked value by *Amount to Change on Received Signal*
    # for `Agent`.
    Decrement<public>(Agent: agent): void = external {}

    # Returns an array of agents that currently have this tracker active.
    GetActiveAgents<public>()<reads>: []agent = external {}

    # Returns the target value that must be achieved in order for
    # `CompleteEvent` to trigger.
    # Clamped to `0 <= GetTarget <= 10000`.
    GetTarget<public>()<transacts>: int = external {}

    # Returns the current total tracked value for all players.
    GetValue<public>()<transacts>: int = external {}

    # Returns the current tracked value for `Agent`.
    GetValue<public>(Agent: agent)<transacts>: int = external {}

    # Returns the current total tracked value for the team at `TeamIndex`.
    GetValue<public>(TeamIndex: int)<transacts>: int = external {}

    # Is true if `Agent` has reached the *TargetValue* for the tracker.
    HasReachedTarget<public>(Agent: agent)<transacts><decides>: void = external {}

    # Increases the target value for `Agent` by 1.
    IncreaseTargetValue<public>(Agent: agent): void = external {}

    # Increases the tracked value by *Amount to Change on Received Signal*
    # for `Agent`.
    Increment<public>(Agent: agent): void = external {}

    # Is true if `Agent` currently has the tracker active.
    IsActive<public>(Agent: agent)<transacts><decides>: void = external {}

    # Loads tracked progress for `Agent`. Only valid if *Use Persistence* is set
    # to *Use*.
    Load<public>(Agent: agent): void = external {}

    # Loads tracked progress for all valid `agent`s. Only valid if *Use
    # Persistence* is set to *Use*.
    LoadForAll<public>(): void = external {}

    # Removes this device from `Agent` (and any `agent`s sharing progress).
    Remove<public>(Agent: agent): void = external {}

    # Removes this device from all valid `agent`s.
    RemoveFromAll<public>(): void = external {}

    # Resets the progress for `Agent` (and any `agent`s sharing progress).
    (/Fortnite.com/Devices/tracker_device:)Reset<public>(Agent: agent): void = external {}

    # Saves tracked progress for `Agent`. Only valid if *Use Persistence* is set
    # to *Use*.
    Save<public>(Agent: agent): void = external {}

    # Sets a description for the `tracker_device`, which is displayed if *Show
    # on HUD* is enabled.
    # `Text` has a 64 character limit.
    SetDescriptionText<public>(Text: message): void = external {}

    # Sets the target value that must be achieved in order for `CompleteEvent`
    # to trigger.
    # Clamped to `0 <= TargetValue <= 10000`.
    SetTarget<public>(TargetValue: int): void = external {}

    # Sets the title for the `tracker_device`, which is displayed if *Show on
    # HUD* is enabled.
    # `Text` has a 32 character limit.
    SetTitleText<public>(Text: message): void = external {}

    # Sets the current tracked value for the device for a specific 'Agent'.
    # If *Sharing* is set to *Team*, this will set the value for their team.
    # If *Sharing* is set to *All*, this will set the value for everyone.
    SetValue<public>(Agent: agent, Value: int): void = external {}

    # Sets the current tracked value for the device for the Team at
    # the `TeamIndex`.
    # If *Sharing* is set to *Individual*, this will set the value for all
    # team members.
    # If *Sharing* is set to *All*, this will set the value for all players.
    SetValue<public>(TeamIndex: int, Value: int): void = external {}

    # Sets the current tracked value for the device for all active players.
    SetValue<public>(Value: int): void = external {}
  }

  # A trap device that destroys the tile it's placed on when activated.
  trick_tile_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when the tile this device is attached to is removed. This may
    # occur later than `TriggeredEvent` if *Activation Delay* is set on
    # the device.
    # Sends the `agent` that activated this device.
    ActivatedEvent<public>: listenable(agent) = external {}

    # Disables this device. While disabled this device will not react to
    # incoming events.
    Disable<public>(): void = external {}

    # Disables this device from triggering when an `agent` makes contact with
    # the device.
    DisableAgentContactTrigger<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Enables this device to trigger when an `agent` makes contact with
    # the device.
    EnableAgentContactTrigger<public>(): void = external {}

    # Moves the `trick_tile_device` to the specified `Position` and `Rotation`
    # over the specified time, in seconds.
    # Only the trigger will move, the target buildings will not change.
    MoveTo<override>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation,
      OverTime: float
    )<suspends>: move_to_result = external {}

    # Moves the `trick_tile_device` to the specified `Transform` over the
    # specified time, in seconds.
    # Only the trigger will move, the target buildings will not change.
    MoveTo<override>(
      Transform: (/UnrealEngine.com/Temporary/SpatialMath:)transform,
      OverTime: float
    )<suspends>: move_to_result = external {}

    # Restores the tile removed when this device was triggered.
    (/Fortnite.com/Devices/trick_tile_device:)Reset<public>(): void = external {}

    # Teleports the `trick_tile_device` to the specified `Position`
    # and `Rotation`.
    # Only the trigger will teleport, the target buildings will not change.
    TeleportTo<override>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation
    )<transacts><decides>: void = external {}

    # Teleports the `trick_tile_device` to the specified location defined by
    # `Transform`, also applies rotation and scale accordingly.
    # Only the trigger will teleport, the target buildings will not change.
    TeleportTo<override>(
      Transform: (/UnrealEngine.com/Temporary/SpatialMath:)transform
    )<transacts><decides>: void = external {}

    # Flips the device between `EnableAgentContactTrigger`
    # and `DisableAgentContactTrigger.
    ToggleAgentContactTrigger<public>(): void = external {}

    # Flips the device between `Enabled` and `Disable`.
    ToggleEnabled<public>(): void = external {}

    # Triggers the device, removing the associated tile.
    Trigger<public>(): void = external {}

    # Signaled when this device is triggered.
    # Sends the `agent` that triggered this device.
    TriggeredEvent<public>: listenable(agent) = external {}
  }

  # Base class for various specialized trigger devices. See
  # also: * `trigger_device` * `perception_trigger_device`
  # * `attribute_evaluator_device`
  trigger_base_device<public> := class<epic_internal><abstract>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Gets the maximum amount of times this device can trigger.
    #  * `0` indicates no limit on trigger count.
    GetMaxTriggerCount<public>()<transacts>: int = external {}

    # Gets the time (in seconds) before the device can be triggered again (if
    # `MaxTrigger` count allows).
    GetResetDelay<public>()<transacts>: float = external {}

    # Gets the time (in seconds) which must pass after triggering, before this
    # device informs other external devices that it has been triggered.
    GetTransmitDelay<public>()<transacts>: float = external {}

    # Returns the number of times that this device can still be triggered before
    # hitting `GetMaxTriggerCount`.
    # Returns `0` if `GetMaxTriggerCount` is unlimited.
    GetTriggerCountRemaining<public>()<transacts>: int = external {}

    # Resets the number of times this device has been activated. This will set
    # `GetTriggerCountRemaining` back to `0`
    (/Fortnite.com/Devices/trigger_base_device:)Reset<public>(): void = external {}

    # Sets the maximum amount of times this device can trigger.
    #  * `0` can be used to indicate no limit on trigger count.
    #  * `MaxCount` is clamped between [0,20].
    SetMaxTriggerCount<public>(MaxCount: int): void = external {}

    # Sets the time (in seconds) after triggering, before the device can be
    # triggered again (if `MaxTrigger` count allows).
    SetResetDelay<public>(Time: float): void = external {}

    # Sets the time (in seconds) which must pass after triggering, before this
    # device informs other external devices that it has been triggered.
    SetTransmitDelay<public>(Time: float): void = external {}
  }

  # Used to relay events to other linked devices.
  trigger_device<public> := class<final><concrete>(trigger_base_device) {
    # Triggers this device, causing it to activate its `TriggeredEvent` event.
    Trigger<public>(): void = external {}

    # Triggers this device with `Agent` being passed as the `agent` that
    # triggered the action. Use an `agent` reference when this device is setup
    # to require one (for instance, you want to trigger the device only with a
    # particular `agent`.
    Trigger<public>(Agent: agent): void = external {}

    # Signaled when an `agent` triggers this device.
    # Sends the `agent` that used this device. Returns `false` if no `agent`
    # triggered the action (ex: it was triggered through code).
    TriggeredEvent<public>: listenable(?agent) = external {}
  }

  # Settings for vehicle mod boxes, used with vehicle_mod_box_spawner_device.
  vehicle_mod_box_settings<public> := class<public><final> {
    # Reset visual settings and make the associated mod box use its default
    # non-customized visuals.
    #  * Fails if this is a custom list entry set to `Empty Slot`.
    ApplyDefaultVisuals<public>()<transacts><decides>: void = external {}

    # A custom icon on the mod box. Attempting to return this value will fail
    # unless it's your own texture.
    #  * If the associated mod box uses default visuals, it becomes a blank box
    #    with that icon.
    #  * Setting this value to `false` removes any custom icon.
    var Icon<public>: ?texture = external {}

    # The custom color of the icon on the mod box. This value has no effect if
    # this entry's icon is not set.
    #  * Setting this value to `false` removes any custom icon color.
    var IconColor<public>: ?color = external {}

    # The scale multiplier of the icon on the mod box, clamped between `0.1` and
    # `2.0`. This value has no effect if this entry's icon is not set.
    #  * This value defaults to `1.0`.
    var IconScale<public>: float = external {}

    # A custom paint color on the mod box.
    #  * If the associated mod box uses default visuals, it becomes a blank box
    #    with that paint color.
    #  * Setting this value to `false` removes any custom paint color.
    var PaintColor<public>: ?color = external {}
  }

  # Used to spawn customizable boxes containing vehicle mods. Hit a box with a
  # vehicle to apply the mod.
  vehicle_mod_box_spawner_device<public> := class<final><concrete>(creative_device_base, enableable) {
    # Triggers whenever the mod box is destroyed regardless of whether a mod
    # was applied.
    # Returns tuple:
    #  * 0: The `agent` that triggered this event, if applicable.
    #  * 1: The index `int` of the chosen mod in the device's list, starting
    #       with `0` for Custom List Mod 1.
    # If *Possible Mods* is not set to `Custom List`, `int` will be `-1`.
    BoxDestroyedEvent<public>: listenable(tuple(?agent, int)) = external {}

    # Triggers whenever the mod box spawns.
    #  * Returns the index `int` of the chosen mod in the device's list,
    #    starting with `0` for Custom List Mod 1.
    # If *Possible Mods* is not set to `Custom List`, `int` will be `-1`.
    BoxSpawnedEvent<public>: listenable(int) = external {}

    # If the mod box is spawned, respawn it as the next valid entry in the list
    # without triggering `BoxDestroyEvent`.
    #  * If the mod box is not spawned, that will be the next mod box.
    #  * The list wraps, which means the first index is considered directly
    #    after the last index.
    #  * Does nothing if this device is disabled or *Possible Mods* is not set
    #    to `Custom List`.
    CycleToNextValidIndex<public>(): void = external {}

    # If the mod box is spawned, respawn it as the previous valid entry in the
    # list without triggering `BoxDestroyEvent`.
    #  * If the mod box is not spawned, that will be the next mod box.
    #  * The list wraps, which means the last index is considered directly
    #    before the first index.
    #  * Does nothing if this device is disabled or *Possible Mods* is not set
    #    to `Custom List`.
    CycleToPreviousValidIndex<public>(): void = external {}

    # Despawn the box and clear the spawn timer without triggering
    # `BoxDestroyEvent`. The respawn hologram will be visible, but will not
    # progress without `StartSpawnTimer`. The device must be enabled.
    DespawnBox<public>(): void = external {}

    # Disable the device and clear any active spawn timer. While disabled, it
    # will be hidden and vehicle mod boxes will not spawn.
    Disable<override>(): void = external {}

    # Enable the device and start the spawn timer. While enabled, it can spawn
    # vehicle mod boxes, and those boxes can be interacted with.
    Enable<override>(): void = external {}

    # Returns the remaining time (in seconds) of the device's active
    # spawn timer.
    #  * If there is no active timer, return `0.0`.
    GetActiveTimerRemaining<public>()<transacts>: float = external {}

    # Returns the current index `int` in the device's list of mod boxes. This
    # value is set whenever the device spawns a new mod box.
    #  * The device's list starts with `0` for Custom List Mod 1.
    #  * If *Possible Mods* is not set to `Custom List` or the device has never
    #    spawned a mod box, `int` will be `-1`.
    GetCurrentIndex<public>()<transacts>: int = external {}

    # Returns the total length of the initial spawn timer in seconds, regardless
    # of the timer's current state.
    GetInitialSpawnTimerLength<public>()<transacts>: float = external {}

    # Returns the total length of the respawn timer in seconds, regardless of
    # the timer's current state.
    GetRespawnTimerLength<public>()<transacts>: float = external {}

    # Returns the number of times the device has spawned a mod box.
    GetSpawnCount<public>()<transacts>: int = external {}

    # Succeeds if the object is enabled, fails if it's disabled.
    IsEnabled<override>()<transacts><decides>: void = external {}

    # Check if this device currently has a spawned mod box.
    IsSpawned<public>()<transacts><decides>: void = external {}

    # Succeeds if `Index` is a valid entry in the device's list. Fails if
    # `Index` is an invalid entry or *Possible Mods* is not set
    # to `Custom List`.
    IsValidIndex<public>(Index: int)<transacts><decides>: void = external {}

    # Triggers whenever the mod is applied to a vehicle.
    # Returns tuple:
    #  * 0: The `agent` driving the vehicle, if applicable.
    #  * 1: The `fort_vehicle` the mod applied to.
    #  * 2: The index `int` of the chosen mod in the device's list, starting
    #       with `0` for Custom List Mod 1.
    # If *Possible Mods* is not set to `Custom List`, `int` will be `-1`.
    ModAppliedEvent<public>: listenable(tuple(?agent, fort_vehicle, int)) = external {}

    # Triggers whenever the mod fails to apply to a vehicle.
    # Returns tuple:
    #  * 0: The `agent` driving the vehicle, if applicable.
    #  * 1: The `fort_vehicle` the mod failed to apply to.
    #  * 2: The index `int` of the chosen mod in the device's list, starting
    #       with `0` for Custom List Mod 1.
    # If *Possible Mods* is not set to `Custom List`, `int` will be `-1`.
    ModApplyFailedEvent<public>: listenable(tuple(?agent, fort_vehicle, int)) = external {}

    # If ModAppliedEvent is overridden (see `SetOverrideModApplyEvent`),
    # breaking a mod box triggers this instead of `ModAppliedEvent`,
    # `ModApplyFailEvent`, or `NoModEvent`.
    # Returns tuple:
    #  * 0: The `agent` driving the vehicle, if applicable.
    #  * 1: The `fort_vehicle` the mod would attempt to apply to.
    #  * 2: The index `int` of the chosen mod in the device's list, starting
    #       with `0` for Custom List Mod 1.
    # If *Possible Mods* is not set to `Custom List`, `int` will be `-1`.
    ModApplyOverriddenEvent<public>: listenable(tuple(?agent, fort_vehicle, int)) = external {}

    # Triggers whenever a `No Mod` entry from a custom list tries to apply to
    # a vehicle.
    # Returns tuple:
    #  * 0: The `agent` driving the vehicle, if applicable.
    #  * 1: The `fort_vehicle` that broke the box.
    #  * 2: The index `int` of the specific `No Mod` entry in the device's list,
    #       starting with `0` for Custom List Mod 1.
    NoModEvent<public>: listenable(tuple(?agent, fort_vehicle, int)) = external {}

    # Reset the names of this device's mod boxes, if the name has
    # been customized.
    ResetModBoxName<public>(): void = external {}

    # Reset the text of the tooltip that appears when a player gets close to the
    # mod box without a vehicle, if it's been customized.
    ResetPlayerTooltip<public>(): void = external {}

    # Set this device's mod boxes to use the name `Name`
    #  * The displayed name will not exceed 50 characters.
    #  * The following characters are disallowed: {, }, <, >, \, /, and |.
    SetCustomModBoxName<public>(Name: message): void = external {}

    # Set the `Text` of the tooltip that appears when a player gets close to the
    # mod box without a vehicle.
    #  * The displayed text will not exceed 50 characters.
    #  * The following characters are disallowed: {, }, <, >, \, /, and |.
    SetCustomPlayerTooltipText<public>(Text: message): void = external {}

    # Set the remaining time (in seconds) on the initial spawn timer (clamped to
    # a minimum of `0.0`). The device must be enabled.
    #  * Even if the initial spawn timer is not currently active, this sets
    #    its length.
    SetInitialSpawnTimer<public>(Time: float): void = external {}

    # Set the next mod box to spawn to be the one at `Index` in the
    # device's list.
    #  * The first index in the list is `0` for Custom List Mod 1.
    #  * Does nothing if this device is disabled, *Possible Mods* is not set to
    #    `Custom List`, or `Index` is invalid.
    SetNextModIndex<public>(Index: int): void = external {}

    # If `Override` is `true`, destroying the mod box with a vehicle will
    # trigger `ModApplyOverriddenEvent` and a mod will not be applied.
    #  * In this case, destroying the mod box will not trigger
    #    `ModAppliedEvent`, `ModApplyFailEvent`, or `NoModEvent`.
    #  * The values returned by `ModApplyOverriddenEvent` can be used for
    #    `TryApplyModByAgent` and `TryApplyModByVehicle`, so the event can be
    #    handled manually.
    #  * See `ModApplyOverriddenEvent` for more information.
    SetOverrideModApplyEvent<public>(Override: logic): void = external {}

    # Set the remaining time (in seconds) on the respawn timer (clamped to a
    # minimum of `0.0`). The device must be enabled.
    #  * This also sets the length of this device's future respawn timers.
    SetRespawnTimer<public>(Time: float): void = external {}

    # Spawn a mod box if the device is enabled. If one is already spawned, spawn
    # a new one without triggering `BoxDestroyEvent`.
    SpawnBox<public>(): void = external {}

    # Spawn the same mod box this device spawned before the current one. If a
    # mod box is already spawned, despawn that first without
    # triggering `BoxDestroyEvent`.
    #  * Does nothing if this device is disabled or has not spawned more than
    #    one mod box.
    SpawnLastChosenMod<public>(): void = external {}

    # Spawn the mod box at `Index` in the device's list. If a mod box is already
    # spawned, despawn that first without triggering `BoxDestroyEvent`.
    #  * The first index in the list is `0` for Custom List Mod 1.
    #  * Does nothing if this device is disabled, *Possible Mods* is not set to
    #    `Custom List`, or `Index` is invalid.
    SpawnModBoxByIndex<public>(Index: int): void = external {}

    # Despawn the box if necessary without triggering `BoxDestroyEvent`, then
    # start the spawn timer. The device must be enabled.
    StartSpawnTimer<public>(): void = external {}

    # Apply the mod at `Index` in the device's list to the vehicle that `Agent`
    # is riding.
    #  * The first index in the list is `0` for Custom List Mod 1.
    #  * Triggers `ModAppliedEvent`, `ModApplyFailEvent`, and `NoModEvent` as
    #    appropriate, regardless of `SetOverrideModApplyEvent`.
    #  * Fails if this device is disabled, *Possible Mods* is not set to
    #    `Custom List`, `Index` or `Agent` is invalid, or `Agent` is not riding
    #    a vehicle.
    TryApplyModByAgent<public>(Index: int, Agent: agent)<transacts><decides>: void = external {}

    # Apply the mod at `Index` in the device's list to `Vehicle`.
    #  * The first index in the list is `0` for Custom List Mod 1.
    #  * Triggers `ModAppliedEvent`, `ModApplyFailEvent`, and `NoModEvent` as
    #    appropriate, regardless of `SetOverrideModApplyEvent`.
    #  * Fails if this device is disabled, *Possible Mods* is not set to
    #    `Custom List`, or `Index` or `Vehicle` is invalid.
    #  * `Vehicle` must be an actual `fort_vehicle`. A vehicle spawner device
    #    will not be valid.
    #  * `ModApplyOverriddenEvent`, `ModAppliedEvent`, `ModApplyFailEvent`, and
    #    `NoModEvent` are a few ways to get a `fort_vehicle` value.
    TryApplyModByVehicle<public>(Index: int, Vehicle: fort_vehicle)<transacts><decides>: void = external {}

    # An array containing the custom settings for each entry in the device's
    # custom list.
    #  * Index `0` applies to Custom List Mod 1, index `1` applies to Custom
    #    List Mod 2, and so on.
    #  * The contents of each entry in the array can be individually set
    #    and returned.
    #  * If *Possible Mods* is not set to `Custom List`, this array will
    #    be empty.
    var<private> ModBoxCustomListSettings<public>: []vehicle_mod_box_settings = external {}

    # Contains the custom settings for *Overall Visual Style*, which can be
    # individually set and returned.
    var<private> ModBoxOverallSettings<public>: vehicle_mod_box_settings = external {}
  }

  # Specialized `vehicle_spawner_device` that allows an Armored Assault Tank to
  # be configured and spawned.
  vehicle_spawner_armored_assault_tank_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows an armored battle bus to be
  # configured and spawned.
  vehicle_spawner_armored_battle_bus_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows an armored transport to be
  # configured and spawned.
  vehicle_spawner_armored_transport_device<public> := class<final><concrete>(vehicle_spawner_device) {
    var<private> Vault<public>: bank_vault_interface = external {}
  }

  # Specialized `vehicle_spawner_device` that allows an ATK (all terrain kart)
  # to be configured and spawned.
  vehicle_spawner_atk_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a Baller vehicle to be
  # configured and spawned.
  vehicle_spawner_baller_device<public> := class<final><concrete>(vehicle_spawner_device) {
    # Signaled when the vehicle runs out of energy.
    OutOfEnergyEvent<public>: listenable(tuple()) = external {}

    # Refills the vehicle's energy.
    RefillEnergy<public>(): void = external {}
  }

  # Specialized `vehicle_spawner_device` that allows a Mudflap semi truck to be
  # configured and spawned.
  vehicle_spawner_big_rig_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a Stormwing biplane to be
  # configured and spawned.
  vehicle_spawner_biplane_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a boat to be configured
  # and spawned.
  vehicle_spawner_boat_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a cannon to be configured
  # and spawned.
  vehicle_spawner_cannon_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Base class for various specialized vehicle spawners which allow specific
  # vehicle types to be spawned and configured with specialized options.
  vehicle_spawner_device<public> := class<epic_internal><abstract>(creative_device_base) {
    # Signaled when an `agent` enters the vehicle.
    # Sends the `agent` that entered the vehicle.
    AgentEntersVehicleEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` exits the vehicle.
    # Sends the `agent` that exited the vehicle.
    AgentExitsVehicleEvent<public>: listenable(agent) = external {}

    # Sets `agent` as the vehicle's driver.
    AssignDriver<public>(Agent: agent): void = external {}

    # Destroys the vehicle if it exists.
    DestroyVehicle<public>(): void = external {}

    # Signaled when a vehicle is destroyed.
    DestroyedEvent<public>: listenable(tuple()) = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Spawns a new vehicle. The previous vehicle will be destroyed before a new
    # vehicle spawns.
    RespawnVehicle<public>(): void = external {}

    # Signaled when a vehicle is spawned or respawned by this device.
    # Sends the fort_vehicle who was spawned.
    SpawnedEvent<public>: listenable(fort_vehicle) = external {}

    # Signaled when a vehicle is destroyed.
    # Deprecated, use DestroyedEvent instead.
    VehicleDestroyedEvent<public>: listenable(tuple()) = external {}

    # Signaled when a vehicle is spawned or respawned by this device.
    # Deprecated, use SpawnedEvent instead.
    VehicleSpawnedEvent<public>: listenable(tuple()) = external {}

    # The `fort_vehicle` currently associated with this spawner, if one exists.
    var<private> Vehicle<public>: ?fort_vehicle = external {}
  }

  # Specialized `vehicle_spawner_device` that allows a DF.9 turret to be
  # configured and spawned.
  vehicle_spawner_df9_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a dirtbike to be configured
  # and spawned.
  vehicle_spawner_dirtbike_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a Driftboard to be
  # configured and spawned.
  vehicle_spawner_driftboard_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  vehicle_spawner_drivable_reboot_van_device<public> := class<final><concrete>(
    vehicle_spawner_device,
    reboot_van_interface
  ) {
    # Disable the device.
    DisableReboot<override>(): void = external {}

    # Disable the revival seat.
    DisableRevive<public>(): void = external {}

    # Enable the device.
    EnableReboot<override>(): void = external {}

    # Enable the revival seat.
    EnableRevive<public>(): void = external {}

    # Succeeds if the device is enabled, fails if it's disabled.
    IsEnabledReboot<override>()<transacts><decides>: void = external {}

    # Succeeds if the revival seat is enabled, fails if it's disabled.
    IsEnabledRevive<public>()<transacts><decides>: void = external {}

    # Triggers when a player purchases a Reboot Card.
    #  * `agent` is the player that purchased the Reboot Card.
    RebootCardPurchaseEvent<override>: listenable(agent) = external {}

    # Triggers when Reboot Van has finished rebooting a set of players.
    #  * `agent`is the player that started the reboot.
    RebootEvent<override>: listenable(agent) = external {}

    # Triggers when Reboot Van has finished recharging.
    #  * `agent` is the last interacting player.
    RechargeCompleteEvent<override>: listenable(?agent) = external {}

    # Triggers when Reboot Van has finished reviving a player from DBNO.
    #  * `agent` is the player that was just revived.
    ReviveCompleteEvent<public>: listenable(agent) = external {}

    # Determines if players can purchase an eliminated player's reboot card.
    var CanPurchaseRebootCard<override>: logic = external {}

    # Multiplier on the decay rate of reboot progress. Clamped between `0.1`
    # and `2.0`.
    #  * Only used if `RebootProgressDecay` is set to `Custom Decay`.
    var DecayRateMultiplier<override>: ?float = external {}

    # Purchase reboot card options.
    #  * Only used if `CanPurchaseRebootCard` is `true`.
    var PurchaseRebootCardOptions<override>: ?reboot_card_purchase_options = external {}

    # How quickly reboot progress decays when nobody is interacting with the
    # Reboot Van. Custom Decay - Set a custom multiplier on the decay rate.
    # Instant Reset - Instantly reset progress to zero. Battle Royale - Use
    # Battle Royale's decay rate.
    var RebootProgressDecay<override>: reboot_progress_decay_behavior = external {}

    # The remaining time (in seconds) on the recharge timer. Clamped between
    # `0.0` and `3600.0`.
    #  * If there is no active timer, getting returns `0.0`.
    #  * If there is no active timer, setting does nothing.
    var RechargeTimer<override>: float = external {}

    # The length of the recharge timer in seconds, regardless of the timer's
    # current state. Clamped between `0.0` and `3600.0`.
    var RechargeTimerLength<override>: float = external {}
  }

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a GetAway Car to be
  # configured and spawned.
  vehicle_spawner_getaway_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a Hammerhead Choppa to be
  # configured and spawned.
  vehicle_spawner_hammerhead_choppa_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows an anti-vehicle turret to
  # be configured and spawned.
  vehicle_spawner_heavy_turret_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a helicopter to be
  # configured and spawned.
  vehicle_spawner_helicopter_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows an N-1 Starfighter to be
  # configured and spawned.
  vehicle_spawner_n1_starfighter_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a Nitro Drifter sedan to be
  # configured and spawned.
  vehicle_spawner_nitro_drifter_sedan_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Spawns a lightweight vehicle made for defying gravity with its rocket
  # boosting, jumping, and aerial maneuverability capabilities.
  vehicle_spawner_octane_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a pickup truck to be
  # configured and spawned.
  vehicle_spawner_pickup_truck_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a Quadcrasher to be
  # configured and spawned.
  vehicle_spawner_quadcrasher_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a Rocket Racing Vehicle to
  # be configured and spawned.
  vehicle_spawner_rocketracing_device<public> := class<final><concrete>(vehicle_spawner_device) {
    # Whether players can manually exit the vehicle. If `false`, the normal exit
    # input will not remove a player from the vehicle. `true` by default.
    var AllowVehicleExitInput<public>: logic = external {}
  }

  # Specialized `vehicle_spawner_device` that allows a Prevalent sedan to be
  # configured and spawned.
  vehicle_spawner_sedan_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a shopping cart to be
  # configured and spawned.
  vehicle_spawner_shopping_cart_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a siege cannon to be
  # configured and spawned.
  vehicle_spawner_siege_cannon_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a sportbike to be
  # configured and spawned.
  vehicle_spawner_sportbike_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a Whiplash sports car to be
  # configured and spawned.
  vehicle_spawner_sports_car_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a surfboard to be
  # configured and spawned.
  vehicle_spawner_surfboard_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a tank to be configured
  # and spawned.
  vehicle_spawner_tank_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a taxi to be configured
  # and spawned.
  vehicle_spawner_taxi_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a TIE Fighter to be
  # configured and spawned.
  vehicle_spawner_tie_fighter_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Specialized `vehicle_spawner_device` that allows a Turbolaser turret to be
  # configured and spawned.
  vehicle_spawner_turbolaser_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a UFO to be configured
  # and spawned.
  vehicle_spawner_ufo_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a valet SUV to be
  # configured and spawned.
  vehicle_spawner_valet_suv_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows a war bus to be configured
  # and spawned.
  vehicle_spawner_war_bus_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Verse path: /Fortnite.com/Devices
  # Specialized `vehicle_spawner_device` that allows an X-wing to be configured
  # and spawned.
  vehicle_spawner_xwing_device<public> := class<final><concrete>(vehicle_spawner_device) {}

  # Holds and spawns items, with an optional cost for each item. Can hold up to
  # three items, and `agent`s can cycle between these by hitting the machine
  # with their pickaxe.
  vending_machine_device<public> := class<final><concrete>(creative_device_base) {
    # Cycles the screen to show the next item.
    CycleToNextItem<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when an item is spawned from this device.
    # Sends the `agent` that used this device.
    ItemSpawnedEvent<public>: listenable(agent) = external {}

    # Spawns an item.
    SpawnItem<public>(): void = external {}
  }

  # Used to create and customize your own visual effects. This is more flexible
  # than the `vfx_spawner_device`, which gives you a selection of pre-made
  # visual effects to choose from but limits how much you can customize or
  # change those effects.
  vfx_creator_device<public> := class<final><concrete>(creative_device_base) {
    # Starts playing the effect.
    Begin<public>(): void = external {}

    # Starts the effect at `Agent`'s location. This option is only valid if
    # *Stick to Player* is enabled.
    Begin<public>(Agent: agent): void = external {}

    # Starts the effect at every `agent`'s location. This option is only valid
    # if *Stick to Player* is enabled.
    BeginForAll<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Ends playing the effect.
    End<public>(): void = external {}

    # Ends the effect at `Agent`'s location. This option is only valid if *Stick
    # to Player* is enabled.
    End<public>(Agent: agent): void = external {}

    # Ends the effect at every `agent`'s locations. This option is only valid if
    # *Stick to Player* is enabled.
    EndForAll<public>(): void = external {}

    # Removes the effect from `Agent` and continues playing at the device
    # location. This option is only valid if *Stick to Player* is enabled.
    Remove<public>(Agent: agent): void = external {}

    # Removes the effect for every `agent` and continues playing at the device
    # location. This option is only valid if *Stick to Player* is enabled.
    RemoveFromAll<public>(): void = external {}

    # Spawns the effect at `Agent`'s location. This option is only valid if
    # *Stick to Player* is enabled.
    SpawnAt<public>(Agent: agent): void = external {}

    # Toggles between `Begin` and `End`.
    Toggle<public>(): void = external {}

    # Toggles between `Begin` and `End`.
    Toggle<public>(Agent: agent): void = external {}

    # Toggles between `Enable` and `Disable`.
    ToggleEnabled<public>(): void = external {}

    # Toggles between `BeginForAll` and `EndForAll`.
    ToggleForAll<public>(): void = external {}

    # Pauses the effect if the effect is running. If the effect is paused,
    # unpauses the effect. Pausing an effect causes the effect to freeze
    # in place.
    TogglePause<public>(): void = external {}

    # Pauses the effect at `Agent`'s locations if it is playing, or resumes the
    # effect if it is paused.
    # When paused the effect freezes in place.
    TogglePause<public>(Agent: agent): void = external {}

    # Pauses the effect at every `agent`'s locations if it is playing, or
    # resumes the effect if it is paused.
    # When paused the effect freezes in place.
    TogglePauseForAll<public>(): void = external {}
  }

  # Verse path: /Fortnite.com/Devices
  # Used to place visual effects around your island. You can use these effects
  # to enhance the overall theme and experience of your game.
  vfx_spawner_device<public><native> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Signaled when the effect is disabled.
    EffectDisabledEvent<public>: listenable(tuple()) = external {}

    # Signaled when the effect is enabled.
    EffectEnabledEvent<public>: listenable(tuple()) = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Restarts the VFX. Triggers the VFX if it's Burst VFX.
    Restart<public><native>(): void
  }

  # Used to display curated videos onto in-game screens or player HUDs.
  video_player_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device.
    Disable<public>(): void = external {}

    # Disables collision checks on this device.
    DisableCollision<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Enables collision checks on this device.
    EnableCollision<public>(): void = external {}

    # Turns off all streaming devices of this type on the island.
    EndForAll<public>(): void = external {}

    # Transitions to fullscreen for `Agent`.
    EnterFullScreen<public>(Agent: agent): void = external {}

    # Transitions to fullscreen for `Agent`.
    ExitFullScreen<public>(Agent: agent): void = external {}

    # Hides the picture-in-picture video from `Agent`.
    HidePIP<public>(Agent: agent): void = external {}

    # Transitions the picture-in-picture video to the default size for `Agent`.
    MakePIPDefaultSize<public>(Agent: agent): void = external {}

    # Transitions the picture-in-picture video to full screen for `Agent`.
    MakePIPFullScreen<public>(Agent: agent): void = external {}

    # If any streaming device has forced control of the stream, this will
    # release it and play the highest priority stream in line.
    ReleaseControl<public>(): void = external {}

    # Restart the stream from the beginning.
    Restart<public>(): void = external {}

    # Seeks to the *Triggered Seek Time*. Caution: The stream will pause while
    # the video buffers when seeking.
    Seek<public>(): void = external {}

    # Signaled when this device becomes the controlling streaming device for
    # the `agent`.
    StreamStartedEvent<public>: listenable(agent) = external {}

    # Stops the currently playing stream and starts the custom stream with the
    # audio only playing from this device. *Stream Priority* will not work until
    # control is released.
    TakeControl<public>(): void = external {}
  }

  # Used to create a customizable vine version of the Grind Rails.
  vine_rail_device<public> := class<final><concrete>(creative_device_base) {
    # Disables this device, preventing players from grinding on the vines.
    Disable<public>(): void = external {}

    # Enables this device, letting players grind on the vines.
    Enable<public>(): void = external {}

    # Signaled when an `agent` starts grinding on this `vine_rail_device`.
    EndedGrindingEvent<public>: listenable(agent) = external {}

    # Hides the track. Players can still grind on the track if it is enabled.
    Hide<public>(): void = external {}

    # Make this track visible.
    Show<public>(): void = external {}

    # Signaled when an `agent` starts grinding on this `vine_rail_device`.
    StartedGrindingEvent<public>: listenable(agent) = external {}
  }

  # Used to trigger a visual effect (a glow or an outline) when `agent`s pick
  # it up.
  visual_effect_powerup_device<public> := class<final><concrete>(powerup_device) {}

  # Used to track when agents enter and exit a volume.
  volume_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when an `agent` enters the device volume.
    AgentEntersEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` exits the device volume.
    AgentExitsEvent<public>: listenable(agent) = external {}

    # Returns an array of agents that are currently occupying the volume.
    GetAgentsInVolume<public>()<reads>: []agent = external {}

    # Succeeds when `Agent` is in the volume.
    IsInVolume<public>(Agent: agent)<transacts><decides>: void = external {}

    # Signaled when an `creative_prop` entered the device volume.
    PropEnterEvent<public>: listenable(creative_prop) = external {}

    # Signaled when an `creative_prop` exited the device volume.
    PropExitEvent<public>: listenable(creative_prop) = external {}
  }

  #  Represents a poll.
  # For example, in a poll “What to have for lunch?” the group represents the
  # question and contains the possible answers.
  # Owns the overall state of the poll and keeps track of available options.
  # A group can have multiple options, connected via an internal ID.
  vote_group_device<public> := class<final><concrete>(creative_device_base) {
    # Allows votes to be cast for this group’s options, and starts a timer
    # if applicable.
    BeginVote<public><final>(): void = external {}

    # Triggered when voting begins.
    BeginVoteEvent<public><final>: listenable(tuple()) = external {}

    # Prevents any more votes from being cast and picks a winner based on
    # vote count.
    EndVote<public><final>(): void = external {}

    # Triggered when voting has completed.
    EndVoteEvent<public><final>: listenable(tuple()) = external {}

    # The total number of times each player can vote in this poll.
    #  If zero or less, players cannot vote.
    GetMaxVotesPerPlayer<public><final>(): int = external {}

    # The display text for this poll.
    #  For example the string “What to have for lunch?”
    GetPollQuestion<public><final>(): message = external {}

    # The amount of time this poll is available before ending, in seconds.
    #  If set to zero, the poll will not be ended by a time limit.
    GetTimeLimit<public><final>(): float = external {}

    # Get the list of options currently in this voting group.
    GetVotingOptions<public><final>(): []vote_option_interface = external {}

    # Triggered when voting ends and at least two options are tied for
    # first place.
    VoteTiedEvent<public><final>: listenable(tuple()) = external {}
  }

  vote_option_device<public> := class(vote_option_interface, creative_device_base) {
    CastVote<override>(Agent: agent)<transacts><decides>: void = external {}

    CastVoteEvent<override>: listenable(agent) = external {}

    GetOptionDescription<override>(): message = external {}

    GetVoteCount<override>(): int = external {}

    GetVoteGroup<override>(): ?vote_group_device = external {}

    HasAgentVoted<override>(Agent: agent)<transacts><decides>: void = external {}

    WinVoteEvent<override>: listenable(?agent) = external {}
  }

  # Represents an individual choice in a poll.
  #  For example, in a poll “What to have for lunch?” an option might be “Tacos”
  #  Tracks how many times each agent has voted for this option.
  #  An option is associated with only one group device (or “poll”) via an
  #  internal ID.
  vote_option_interface<public> := interface {
    # Attempts to cast a vote for ‘Agent’
    #  If the voting agent has votes remaining and the voting group has started
    #  a vote, the vote will be cast successfully.
    #  Fails if Agent does not have votes remaining or voting group has
    #  not started.
    CastVote<public>(Agent: agent)<transacts><decides>: void

    # Triggered when a vote is cast by ‘agent’
    CastVoteEvent<public>: listenable(agent)

    # The string to display to the user when choosing which option to select.
    GetOptionDescription<public>(): message

    # Returns the total votes cast for this option.
    GetVoteCount<public>(): int

    # Returns the group device this option corresponds to, if any.
    #  Fails if the option is not in a group, or there is no corresponding group
    #  device with the same ID.
    GetVoteGroup<public>(): ?vote_group_device

    # Succeeds if `Agent` has voted for this option, fails if not.
    HasAgentVoted<public>(Agent: agent)<transacts><decides>: void

    # Triggered if this option wins the vote.
    WinVoteEvent<public>: listenable(?agent)
  }

  # Used to create and manipulate volumes of water where players can swim, fish,
  # or drive boats.
  water_device<public> := class<final><concrete>(creative_device_base) {
    # Signaled when an `agent` enters the water.
    # Sends `agent` that entered the water.
    AgentEntersWaterEvent<public>: listenable(agent) = external {}

    # Signaled when an `agent` exits the water.
    # Sends `agent` that exited the water.
    AgentExitsWaterEvent<public>: listenable(agent) = external {}

    # Starts vertically emptying the water in the volume.
    BeginVerticalEmptying<public>(): void = external {}

    # Starts vertically filling the water in the volume.
    BeginVerticalFilling<public>(): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Resets the water level in the volume to the value set in the *Default
    # Vertical Water Percentage* option.
    (/Fortnite.com/Devices/water_device:)Reset<public>(): void = external {}

    # Resumes either filling or emptying the volume.
    ResumeVerticalMovement<public>(): void = external {}

    # Stops filling or emptying the volume.
    StopVerticalMovement<public>(): void = external {}

    # Signals when the water volume is completely empty.
    VerticalEmptyingCompletedEvent<public>: listenable(tuple()) = external {}

    # Signals when the volume is filled to the water level set in the *Default
    # Vertical Water Percentage* option.
    VerticalFillingCompletedEvent<public>: listenable(tuple()) = external {}
  }

  # Used to customize the properties of NPCs spawned by this device.
  # Changing properties will only affect newly spawned wildlife creatures.
  wildlife_spawner_device<public> := class<final><concrete>(creative_device_base) {
    # Consumes energy from wildlife belonging to `Agent` by *Energy
    # Consume Amount*.
    ConsumeEnergy<public>(Agent: agent): void = external {}

    # Consumes energy from wildlife by *Energy Consume Amount*.
    ConsumeEnergyForAll<public>(): void = external {}

    # Signaled when wildlife is damaged.
    # `Source` is the `agent` that damaged the wildlife. If the wildlife was
    # damaged by a non-agent then `false` is returned.
    # `Target` is the wildlife that was damaged.
    DamagedEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Despawns wildlife. `Agent` is marked as the one who eliminated
    # the wildlife.
    Despawn<public>(Agent: agent): void = external {}

    # Destroys this device, marking `Agent` as the destroyer of the device.
    DestroySpawner<public>(Agent: agent): void = external {}

    # Disables this device.
    Disable<public>(): void = external {}

    # Dismounts `Agent` from wildlife.
    Dismount<public>(Agent: agent): void = external {}

    # Dismounts all `agent`s from wildlife.
    DismountAll<public>(): void = external {}

    # Signaled when an `agent` dismounts wildlife.
    # `Source` is the `agent` that dismounted the wildlife.
    # `Target` is the wildlife that was dismounted.
    DismountedEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Signaled when wildlife is eliminated.
    # `Source` is the `agent` that eliminated the wildlife. If the wildlife was
    # eliminated by a non-agent, or because the oldest wildlife was eliminated
    # as Spawn function was called after spawn count was exceeded, then `Source`
    # is 'false'.
    # `Target` is the wildlife that was eliminated.
    EliminatedEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Signaled when a wildlife eliminates an agent.
    # `Source` is the wildlife that eliminated the agent.
    # `Target` is the agent that was eliminated.
    EliminatingEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Enables this device.
    Enable<public>(): void = external {}

    # Signaled when wildlife is force-spawned and causes the oldest wildlife to
    # be eliminated.
    # Sends the `agent` wildlife that was spawned.
    ForceSpawnedEvent<public>: listenable(agent) = external {}

    # Get all agents created by this device.
    GetAgents<public>()<transacts>: []agent = external {}

    # Returns the spawn limit of the device.
    GetSpawnLimit<public>()<transacts>: int = external {}

    # Resets the count on the *Total Spawn Count* option.
    (/Fortnite.com/Devices/wildlife_spawner_device:)Reset<public>(): void = external {}

    # Restores energy to wildlife belonging to `Agent` by *Energy
    # Restore Amount*.
    RestoreEnergy<public>(Agent: agent): void = external {}

    # Restores energy to wildlife by *Energy Restore Amount*.
    RestoreEnergyForAll<public>(): void = external {}

    # Signaled when an `agent` rides wildlife.
    # `Source` is the `agent` that started riding the wildlife.
    # `Target` is the wildlife that was ridden.
    RiddenEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Teleports `Agent` to the nearest wildlife, then `Agent` mounts
    # that wildlife.
    Ride<public>(Agent: agent): void = external {}

    # Signaled when wildlife eats a pickup such as a Shroom or Meat.
    #  Sends the wildlife that ate something.
    SomethingIsEatenEvent<public>: listenable(agent) = external {}

    # Spawns wildlife from this device. If spawn count is exceeded the oldest
    # wildlife will be eliminated.
    Spawn<public>(): void = external {}

    # Spawn a creature at the given position. When Rotation is not provided, it
    # will default to the Device`s rotation.
    # Returns the agent spawned or false if the device has reached its maximum
    # spawn count.
    # This function is `<suspends>` because it takes time to load the NPC before
    # it can be returned.
    SpawnAt<public>(
      Position: (/Verse.org/SpatialMath:)vector3,
      ?Rotation: ?(/Verse.org/SpatialMath:)rotation = external {}
    )<suspends>: ?agent = external {}

    # Signaled when this device spawns wildlife.
    # Sends the `agent` wildlife that was spawned.
    SpawnedEvent<public>: listenable(agent) = external {}

    # Tames wildlife, making them AI partners of `Agent`.
    Tame<public>(Agent: agent): void = external {}

    # Signaled when wildlife is tamed.
    # `Source` is the `agent` that tamed the wildlife.
    # `Target` is the wildlife that was tamed.
    TamedEvent<public>: listenable(device_ai_interaction_result) = external {}

    # Untames any tamed wildlife that belong to `Agent`.
    Untame<public>(Agent: agent): void = external {}

    # Untames all wildlife.
    UntameAll<public>(): void = external {}

    # Signaled when wildlife is untamed.
    # `Source` is the `agent` that tamed the wildlife.
    # `Target` is the wildlife that was untamed.
    UntamedEvent<public>: listenable(device_ai_interaction_result) = external {}

    # If true, agents can ride the wildlife creature.
    var CanRide<public>: logic = external {}

    # If true and the wildlife creature supports being tamed, agents can tame
    # the NPC.
    var CanTame<public>: logic = external {}

    # If a value is given, the `Damage` value of the wildlife creature
    # is overridden.
    # If an override is not specified, the default `Damage` of the wildlife
    # creature is used.
    # This value is clamped between 1.0 and 500.0.
    var Damage<public>: ?float = external {}

    # If a value is given, the `Damage` value of the wildlife creature is
    # overridden when damaging the environment.
    # If an override is not specified, the default `Damage` of the wildlife
    # creature is used.
    # This value is clamped between 1.0 and 500.0.
    var DamageToEnvironment<public>: ?float = external {}

    # If a value is given, the `Damage` value of the wildlife creature is
    # overridden when damaging players.
    # If an override is not specified, the default `Damage` of the wildlife
    # creature is used.
    # This value is clamped between 1.0 and 500.0.
    var DamageToPlayer<public>: ?float = external {}

    # The amount of riding energy that is consumed when the `ConsumeEnergy`
    # function is called.
    # This value is clamped between 0 and 100.
    var EnergyConsumptionAmount<public>: int = external {}

    # The amount of riding energy that is restored when the `RestoreEnergy`
    # function is called.
    # This value is clamped between 0 and 100.
    var EnergyRestorationAmount<public>: int = external {}

    # The amount of riding energy the wildlife creature spawns with.
    # This value is clamped between 0 and 100.
    var InitialEnergy<public>: int = external {}

    # Whether the NPC can receive damage.
    var Invincible<public>: logic = external {}

    # The maximum riding energy the wildlife creature spawns with.
    # This value is clamped between 0 and 100.
    var MaxEnergy<public>: int = external {}

    # If a value is given, the `MaxHealth` value of the wildlife creature
    # is overridden.
    # If an override is not specified, the default Health of the wildlife
    # creature is used.
    # This value is clamped between 1.0 and 10000.0.
    var MaxHealth<public>: ?float = external {}

    # If true, agents cannot manually use the interact action to dismount from
    # the wildlife creature.
    var PreventDismount<public>: logic = external {}

    # If a value is given, the `SpeedMultiplier` value is applied to the default
    # speed of the wildlife creature.
    # If an override is not specified, the wildlife creature moves at its
    # default speed.
    # This value is clamped between 0.1 and 2.0.
    var SpeedMultiplier<public>: float = external {}

    # Distance in meters from the player who tamed it that the wildlife creature
    # will try to stay within.
    # If a value is given, the `TamedFollowDistance` value of the wildlife
    # creature is overridden.
    # If an override is not specified, the default `TamedFollowDistance` of the
    # wildlife creature is used.
    # This value is clamped between 2.0 and 30.0.
    var TamedFollowDistance<public>: ?float = external {}

    # Distance in meters from its spawn position from which the wildlife
    # creature will peacefully roam.
    # If a value is given, the `WanderRange` value of the wildlife creature
    # is overridden.
    # If an override is not specified, the default `WanderRange` of the wildlife
    # creature is used.
    # This value is clamped between 10.0 and 100.0.
    var WanderRange<public>: ?float = external {}
  }

  # Used to create plants with explosive pods that players can detonate
  # and launch.
  wilds_plant_device<public> := class<final><concrete>(creative_device_base) {
    # Disables the device to prevent interaction and growth.
    Disable<public>(): void = external {}

    # Enables the device to allow interaction and let it grow.
    Enable<public>(): void = external {}

    # Detonates the plant if the device is enabled.
    Explode<public>(): void = external {}

    # Triggers whenever the plant or launched projectile explodes.
    #  * Sends the `agent` that initially launched the projectile or triggered
    #    an immediate explosion.
    #  * Sends `false` if no `agent` is found.
    ExplodeEvent<public>: listenable(?agent) = external {}

    # Grows the plant if the device is enabled. If *Infinite Regrowths* is
    # `false`, this is limited by *Maximum Regrowths*.
    Grow<public>(): void = external {}

    # Triggers whenever the plant grows.
    GrowEvent<public>: listenable(tuple()) = external {}

    # Triggers whenever the plant launches a projectile.
    #  * Sends the `agent` that triggered this event.
    #  * Sends `false` if no `agent` is found.
    LaunchEvent<public>: listenable(?agent) = external {}

    # Sets whether the plant can always regrow after launching a projectile or
    # being destroyed.
    SetInfiniteRegrowths<public>(InfiniteRegrowths: logic): void = external {}

    # Sets how many times the plant can regrow after launching a projectile or
    # being destroyed.
    #  * This applies across the device’s entire lifetime and is unaffected by
    #    *Enable* and *Disable*.
    #  * This value is clamped.
    SetMaximumRegrowths<public>(MaximumRegrowths: int): void = external {}
  }
}

# Verse path: /Fortnite.com
# Module import path: /Fortnite.com/FortHealthPipeline
FortHealthPipeline<public> := module {
  @available { MinUploadedAtFNVersion := 4300 }
  # The Fortnite Health health pool; identity is fixed to fort_health_tag.
  fort_health<public><native> := class<final><concrete>(health_pool_entry) {
    Tag<override>: health_pool_tag = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Identity tag for the Fortnite Health health pool.
  fort_health_tag<public><native> := class<final>(health_pool_tag) {}

  @available { MinUploadedAtFNVersion := 4300 }
  # The Fortnite Overshield health pool; identity is fixed
  # to fort_overshield_tag.
  fort_overshield<public><native> := class<final><concrete>(health_pool_entry) {
    Tag<override>: health_pool_tag = external {}
  }

  using { /UnrealEngine.com/HealthPipeline }
  using { /Verse.org/Native }
  @available { MinUploadedAtFNVersion := 4300 }
  # Identity tag for the Fortnite Overshield health pool.
  fort_overshield_tag<public><native> := class<final>(health_pool_tag) {}

  @available { MinUploadedAtFNVersion := 4300 }
  # The Fortnite Shield health pool; identity is fixed to fort_shield_tag.
  fort_shield<public><native> := class<final><concrete>(health_pool_entry) {
    Tag<override>: health_pool_tag = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Identity tag for the Fortnite Shield health pool.
  fort_shield_tag<public><native> := class<final>(health_pool_tag) {}
}

# Module import path: /Fortnite.com/FortPlayerUtilities
FortPlayerUtilities<public> := module {
  # Returns the agent a spectator is currently spectating, fails if the
  # spectator isn't spectating or isn't spectating an agent.
  (InAgent: agent).GetSpectatedAgent<public><native>()<decides><reads>: agent

  # Returns an `[]agent`s currently spectating `InAgent`.
  (InAgent: agent).GetSpectators<public><native>()<transacts>: []agent

  # Succeeds if `InAgent` is spectating the experience. Fails otherwise.
  (InAgent: agent).IsSpectator<public><native>()<transacts><decides>: void

  # Respawns the character for `InAgent` at the provided `RespawnPosition` and
  # applies the yaw of `RespawnRotation`.
  (InAgent: agent).Respawn<public><native>(
    RespawnPosition: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
    RespawnRotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation
  )<transacts>: void

  @available { MinUploadedAtFNVersion := 4400 }
  # Respawns the character for `InAgent` at the translation of
  # `RespawnTransform` and applies the yaw of its rotation.
  (InAgent: agent).Respawn<public><native>(RespawnTransform: (/Verse.org/SpatialMath:)transform)<transacts>: void

  # Returns an `[]player`s currently spectating `InPlayer`.
  (InPlayer: player).GetPlayersSpectating<public><native>()<transacts>: []player

  using { /UnrealEngine.com/Temporary/SpatialMath }
  using { /Verse.org/Native }
  using { /Verse.org/Simulation }
  using { /Verse.org/SpatialMath }
  # Sends `InPlayer` back to the main game lobby.
  (InPlayer: player).SendToLobby<public><native>()<transacts>: void
}

# Module import path: /Fortnite.com/Game
Game<public> := module {
  # Returns the round manager from the simulation entity.
  (InEntity: entity).GetFortRoundManager<public>()<transacts><decides>: fort_round_manager = external {}

  # Parameters for common damage functions on Fortnite objects.
  damage_args<public><native> := struct {
    # Amount of damage to apply to the object.
    Amount<public><native>: float

    # Player, agent, etc. that instigated the damage to the object.
    Instigator<public><native>: ?game_action_instigator = external {}

    # Player, weapon, vehicle, etc. that damaged the object.
    Source<public><native>: ?game_action_causer = external {}
  }

  # Results for damage events on Fortnite objects.
  damage_result<public><native> := struct<epic_internal> {
    # Amount of damage applied to `Target`.
    Amount<public><native>: float

    # Player, agent, etc. that instigated the damage to `Target`. Can be false
    # when damage is instigated by code, the environment, etc.
    Instigator<public><native>: ?game_action_instigator = external {}

    # `true` if the damage hit a weakpoint, `false` otherwise.
    IsWeakpointDamage<public><native>: logic = external {}

    # Player, weapon, vehicle, etc. that damaged `Target`. Can be false when
    # damage is caused by code, the environment, etc.
    Source<public><native>: ?game_action_causer = external {}

    # Object that was damaged.
    Target<public><native>: damageable
  }

  # Implemented by Fortnite objects that can be damaged.
  damageable<public><native> := interface<epic_internal> {
    # Damage the `damageable` object anonymously by `Amount`. Setting `Amount`
    # to less than 0 will cause no damage.
    # Use `Damage(:damage_args):void` when damage is being applied from a known
    # instigator and source.
    Damage<public>(Amount: float): void

    # Damage the `damageable` object by `Args.Amount`. Setting `Amount` to less
    # than 0 will cause no damage.
    Damage<public>(Args: damage_args): void

    # Signaled when damage is applied to the `damageable` object.
    DamagedEvent<public>(): listenable(damage_result)
  }

  using { /Fortnite.com/Characters }
  using { /UnrealEngine.com/Temporary/SpatialMath }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/SpatialMath }
  # Result data for `fort_character` elimination events.
  elimination_result<public><native> := struct<epic_internal> {
    # The `fort_character` eliminated from the match by `EliminatingCharacter`.
    EliminatedCharacter<public><native>: fort_character

    # `fort_character` that eliminated `EliminatedCharacter` from the match.
    # `EliminatingCharacter` will be false when `EliminatedCharacter` was
    # eliminated through non-character actions, such as environmental damage.
    EliminatingCharacter<public><native>: ?fort_character
  }

  # This interface is implemented by the round manager living on the
  # simulation entity.
  fort_round_manager<public><native> := interface<epic_internal> {
    # Subscribed callbacks will be invoked when a Fortnite round ends
    SubscribeRoundEnded<public>(Callback: type { _(): void }): cancelable

    # Subscribed callbacks will be invoked in two scenarios:
    #  - When a new Fortnite round starts
    #  - If a round is ongoing, your callback will be invoked immediately
    # Upon the round ending, all callbacks will be canceled
    SubscribeRoundStarted<public>(Callback: type { _()<suspends>: void }): cancelable

    # The current round number.
    #  - Starts at 0 before the first round begins.
    #   - Increments by 1 when a round starts, the value is already updated
    #  when SubscribeRoundStarted callbacks are invoked.
    #   - Retains its value between rounds - it is not reset when a round ends.
    #  - Resets to 0 when the game ends (after the final RoundEndEvent fires
    #   and before the EndGameEvent fires).
    var RoundNumber<public>: int
  }

  # Implemented by Fortnite objects that can be passed through game action
  # events, such as damage and heal.
  # For example: player, vehicle, or weapon.
  #
  # Event Listeners often use `game_action_causer` to pass along additional
  # information about what weapon caused the damage.
  # Systems will then use that information for completing quests or processing
  # game specific event logic.
  game_action_causer<public><native> := interface {}

  # Implemented by Fortnite objects that initiate game actions, such as damage
  # and heal. For example, player or agents.
  # Event listeners often use `game_action_instigators` to calculate player
  # damage scores.
  game_action_instigator<public><native> := interface<epic_internal> {}

  # Implemented by Fortnite objects that can be healed.
  healable<public><native> := interface<epic_internal> {
    # Heal the `healable` object anonymously by `Amount`. Setting `Amount` to
    # less than 0 will cause no healing.
    # Use `Heal(:healing_args):void` when healing is being applied from a known
    # instigator and source.
    Heal<public>(Amount: float): void

    # Cause `Args.Amount` damage to the `damageable` object. Setting `Amount` to
    # less than 0 will cause no damage.
    Heal<public>(Args: healing_args): void

    # Signaled when healing is applied to the `healable` object.
    HealedEvent<public>(): listenable(healing_result)
  }

  # Parameters for common healing functions on Fortnite objects.
  healing_args<public><native> := struct {
    # Amount of healing to apply to the object.
    Amount<public><native>: float

    # Player, agents, etc. that instigated the healing of the object.
    Instigator<public><native>: ?game_action_instigator = external {}

    # Player, weapon, vehicle, etc. that healed the object.
    Source<public><native>: ?game_action_causer = external {}
  }

  # Results for healing events on Fortnite objects.
  healing_result<public><native> := struct<epic_internal> {
    # Amount of healing applied to `Target`.
    Amount<public><native>: float

    # Player, agent, etc. that instigated healing of the `Target`. Can be false
    # when damage is instigated by code, the environment, etc.
    Instigator<public><native>: ?game_action_instigator = external {}

    # Player, weapon, vehicle, etc. that healed `Target`. Can be false when
    # damage is caused by code, the environment, etc.
    Source<public><native>: ?game_action_causer = external {}

    # Object that was healed.
    Target<public><native>: healable
  }

  # Implemented by Fortnite objects that have health state and can
  # be eliminated.
  healthful<public><native> := interface<epic_internal> {
    # Returns the health state of the object. This value will be between 0.0
    # and `GetMaxHealth`
    GetHealth<public>()<transacts>: float

    # Returns the maximum health of the object. This value will be between 1.0
    # and Inf.
    GetMaxHealth<public>()<transacts>: float

    # Sets the health state of the object to `Health`.
    #  * Health state will be clamped between 1.0 and `GetMaxHealth`.
    #  * Health state cannot be directly set to 0.0. To eliminate `healthful`
    #    objects use the `damageable.Damage` functions instead.
    SetHealth<public>(Health: float)<transacts>: void

    # Sets the maximum health state of the object.
    #  * MaxHealth will be clamped between 1.0 and Inf.
    #  * Current health state will be scaled up or down based on the scale
    #    difference between the old and new MaxHealth state.
    SetMaxHealth<public>(MaxHealth: float)<transacts>: void
  }

  # Implemented by objects to allow reading position information.
  positional<public><native> := interface<epic_internal> {
    # Returns the transform of the object.
    GetGlobalTransform<public>()<transacts>: (/Verse.org/SpatialMath:)transform = external {}

    # Returns the transform of the object.
    GetTransform<public>()<transacts>: (/UnrealEngine.com/Temporary/SpatialMath:)transform
  }

  # Implemented by Fortnite objects that have shields. A shield is a method of
  # protection that can take incoming damage while leaving the health
  # state unchanged.
  shieldable<public><native> := interface<epic_internal> {
    # Signaled when the shield is damaged.
    DamagedShieldEvent<public>(): listenable(damage_result)

    # Returns the maximum shield state of the object. This value will be between
    # 0.0 and Inf.
    GetMaxShield<public>()<transacts>: float

    # Returns the shield state of the object. This value will be between 0.0
    # and `MaxShield`
    GetShield<public>()<transacts>: float

    # Signaled when the shield is healed.
    HealedShieldEvent<public>(): listenable(healing_result)

    # Sets the maximum shield state of the object.
    #  * MaxShield will be clamped between 0.0 and Inf.
    #  * Current shield state will be scaled up or down based on the scale
    #    difference between the old and new MaxShield state.
    SetMaxShield<public>(MaxShield: float)<transacts>: void

    # Sets the shield state of the object.
    #  * Shield state will be clamped between 0.0 and `MaxShield`.
    SetShield<public>(Shield: float)<transacts>: void
  }
}

using { /Verse.org/Native }
# Verse path: /Fortnite.com
@available { MinUploadedAtFNVersion := 3720 }
# Module import path: /Fortnite.com/Input
(/Fortnite.com:)Input<public> := module {
  using { /Verse.org/Native }
  @available { MinUploadedAtFNVersion := 3720 }
  # Module import path: /Fortnite.com/Input/Character
  Character<public> := module {
    @available { MinUploadedAtFNVersion := 3720 }
    Crouch<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    Interact<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    InteractMapping<public>: input_mapping = external {}

    @available { MinUploadedAtFNVersion := 3720 }
    Jump<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 4210 }
    Move<public>: input_action((/Verse.org/SpatialMath:)vector3) = external {}

    using { /Verse.org/Assets }
    using { /Verse.org/Native }
    using { /Verse.org/SpatialMath }
    @available { MinUploadedAtFNVersion := 3720 }
    RangedWeaponMapping<public>: input_mapping = external {}

    @available { MinUploadedAtFNVersion := 3720 }
    Reload<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 3720 }
    Sprint<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 3720 }
    TraversalMapping<public>: input_mapping = external {}

    @available { MinUploadedAtFNVersion := 3720 }
    WeaponPrimary<public>: input_action(logic) = external {}

    @available { MinUploadedAtFNVersion := 3720 }
    WeaponSecondary<public>: input_action(logic) = external {}
  }
}

Itemization<public> := module {
  # Module import path: /Fortnite.com/Itemization/FortniteItemCategories
  FortniteItemCategories<public> := module {
    Ammo<public>: item_category = external {}

    Currency<public>: item_category = external {}

    Resource<public>: item_category = external {}

    Trap<public>: item_category = external {}

    WeaponMelee<public>: item_category = external {}

    WeaponRanged<public>: item_category = external {}

    using { /UnrealEngine.com/Itemization }
    WorldItem<public>: item_category = external {}
  }

  @available { MinUploadedAtFNVersion := 4000 }
  # Module import path: /Fortnite.com/Itemization/FortniteRarities
  FortniteRarities<public> := module {
    using { /Verse.org/SceneGraph }
    Common<public>: rarity = external {}

    Epic<public>: rarity = external {}

    Exotic<public>: rarity = external {}

    Legendary<public>: rarity = external {}

    Mythic<public>: rarity = external {}

    Rare<public>: rarity = external {}

    Uncommon<public>: rarity = external {}
  }

  # Owner poses let an item affect their owner's default animation stance.
  #  For example, to make a character hold an item like a torch, or a
  #  2-handed weapon.
  fort_character_pose_modifier<public><native> := class<epic_internal><abstract> {}

  fort_character_pose_modifier_consumable_large<public> := class<final><concrete>(fort_character_pose_modifier) {}

  fort_character_pose_modifier_consumable_small<public> := class<final><concrete>(fort_character_pose_modifier) {}

  fort_character_pose_modifier_fire_torch<public> := class<final><concrete>(fort_character_pose_modifier) {}

  fort_character_pose_modifier_flashlight<public> := class<final><concrete>(fort_character_pose_modifier) {}

  fort_character_pose_modifier_map<public> := class<final><concrete>(fort_character_pose_modifier) {}

  # `fort_inventory_ammo_component` is the inventory for Fortnite ammo.
  fort_inventory_ammo_component<public><native> := class<final>(fort_inventory_component) {}

  # `fort_inventory_build_hotbar_component` is the UEFN inventory for Fortnite
  # build tools.
  fort_inventory_build_hotbar_component<public><native> := class<final>(fort_inventory_component) {}

  using { /UnrealEngine.com/Itemization }
  using { /Verse.org/Native }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  # Verse path: /Fortnite.com/Itemization
  # `fort_inventory_component` is a shared class for all Fortnite inventories,
  # with appropriate default UI and behavior. The HUD when using the BR Style
  # Inventory Configuration will only be shown when using the default
  # configuration. If new inventories are added you will need to create your own
  # custom HUD using Verse UI.
  fort_inventory_component<public><native> := class<epic_internal>(inventory_component) {
    # Returns the total number of slots in this inventory.
    GetMaxSlots<public><native>()<decides><reads>: int
  }

  # `fort_inventory_currencies_component` is the inventory for
  # Fortnite currencies.
  fort_inventory_currencies_component<public><native> := class<final>(fort_inventory_component) {}

  # `fort_inventory_harvest_tool_component` is the UEFN inventory for the
  # Fortnite harvest tool.
  fort_inventory_harvest_tool_component<public><native> := class<final>(fort_inventory_component) {}

  # `fort_inventory_resources_component` is the inventory for
  # Fortnite resources.
  fort_inventory_resources_component<public><native> := class<final>(fort_inventory_component) {}

  # `fort_inventory_trap_component` is the UEFN inventory for the Fortnite
  # trap slot.
  fort_inventory_trap_component<public><native> := class<final>(fort_inventory_component) {}

  # `fort_inventory_weapon_hotbar_component` is the UEFN inventory for Fortnite
  # weapons and gadgets. N.B. This inventory has the lowest priority and Items
  # that do not have the WorldItem category will only be added to it if there is
  # no space in any other valid inventory.
  fort_inventory_weapon_hotbar_component<public><native> := class<final>(fort_inventory_component) {
    # Sets the total number of slots.
    SetMaxSlots<public><native>(InNumSlots: int): void
  }

  fort_item_owner_pose_modifier_component<public><native> := class<epic_internal><final>(
    item_owner_pose_modifier_component
  ) {
    OnAddedToScene<native><override>(): void

    OnRemovingFromScene<native><override>(): void

    SetEquippedPose<public><native>(InPose: ?fort_character_pose_modifier): void

    @editable
    # Animation layer to apply when this item is equipped. This can be unset if
    # the item doesn't need custom animation logic for its owner.
    var<private> EquippedPose<public><native>: ?fort_character_pose_modifier = external {}
  }

  @available { MinUploadedAtFNVersion := 4040 }
  # Place this component onto an entity to allow it to be added to an agent
  # inventory on interaction. The owning entity should have an item_component
  # and a mesh_component. This component expects the interacting agent to have a
  # subentity with an inventory_component.
  fort_item_pickup_interactable_component<public><native> := class(basic_interactable_component) {
    CanInteract<native><override>(Agent: agent)<decides><reads>: void

    Disable<override>(): void = external {}

    DisableItemInteraction<protected>(): void = external {}

    Enable<override>(): void = external {}

    EnableItemInteraction<protected>(): void = external {}

    GetInteractorInventory<public>(Agent: agent)<transacts><decides>: inventory_component = external {}

    OnAddedToScene<override>(): void = external {}

    OnInteractionSucceeded<protected>(Agent: agent): void = external {}

    OnRemovingFromScene<override>(): void = external {}
  }
}

@available { MinUploadedAtFNVersion := 4000 }
# Module import path: /Fortnite.com/Items
Items<public> := module {
  Acorn_Creative_V1_Common<public> := class<concrete>(entity) {}

  ActivePowercell_Creative_V1_Epic<public> := class<concrete>(entity) {}

  AdhesiveResin_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  AirStrike_BR_CH1S9_Legendary<public> := class<concrete>(entity) {}

  AlienNanites_BR_CH2S7_Common<public> := class<concrete>(entity) {}

  AmmoArrows_BR_CH2S6_Common<public> := class<concrete>(entity) {}

  AmmoHeavyBullets_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  AmmoLightBullets_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  AmmoMediumBullets_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  AmmoRockets_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  AmmoShells_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  AnimalBones_BR_CH2S6_Common<public> := class<concrete>(entity) {}

  Apple_BR_CH1S4_Common<public> := class<concrete>(entity) {}

  ArmoredWall_BR_CH2S8_Uncommon<public> := class<concrete>(entity) {}

  AuthorityKeycard_BR_CH2S3_Legendary<public> := class<concrete>(entity) {}

  Bacon_Creative_V1_Common<public> := class<concrete>(entity) {}

  Balloons_BR_CH1S6_Rare<public> := class<concrete>(entity) {}

  BananaOfTheGods_BR_CH5S2_Legendary<public> := class<concrete>(entity) {}

  Banana_BR_CH1S8_Common<public> := class<concrete>(entity) {}

  BandageBazooka_BR_CH2S1_Epic<public> := class<concrete>(entity) {}

  Bandage_BR_CH5S1_Common<public> := class<concrete>(entity) {}

  # LegacyBandage_BR_PreSeason_Common
  Bandage_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  Batteries_Creative_V1_Common<public> := class<concrete>(entity) {}

  BigBushBomb_BR_CH4S1_Rare<public> := class<concrete>(entity) {}

  BirthdayPresents_BR_CH1S9_Legendary<public> := class<concrete>(entity) {}

  BlastPowder_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  BlizzardGrenade_BR_CH6S1_Rare<public> := class<concrete>(entity) {}

  BlueFleckedDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  BlueMushroom_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  BlueShimmeringDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  BlueSpeckledDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  BoarHair_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  BoogieBomb_BR_CH1S2_Rare<public> := class<concrete>(entity) {}

  BoomBox_BR_CH1S7_Epic<public> := class<concrete>(entity) {}

  BottleRockets_BR_CH1S7_Uncommon<public> := class<concrete>(entity) {}

  Bouncer_BR_CH1S4_Rare<public> := class<concrete>(entity) {}

  BrickABunker_BR_CH7S2_Common<public> := class<concrete>(entity) {}

  BrightcoreOre_Creative_V1_Epic<public> := class<concrete>(entity) {}

  BrownDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  BrownSpeckledDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  BubbleShield_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  Bush_BR_CH1S1_Legendary<public> := class<concrete>(entity) {}

  BusinessTurret_BR_CH4S4_Epic<public> := class<concrete>(entity) {}

  Butter_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  Cabbage_BR_CH2S3_Common<public> := class<concrete>(entity) {}

  CandyCorn_BR_CH2S4_Common<public> := class<concrete>(entity) {}

  CarvedTwine_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  CattyCornerKeycard_BR_CH2S3_Legendary<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use CeilingZapper_OG_CH1S1_Rare instead." }
  # Deprecated. Please use CeilingZapper_OG_CH1S1_Rare instead.
  CeilingZapper_BR_CH1S1_Rare<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use CeilingZapper_OG_CH1S1_Rare instead." }
  # Deprecated. Please use CeilingZapper_OG_CH1S1_Rare instead.
  CeilingZapper_BR_CH4MS1_Rare<public> := class<concrete>(entity) {}

  CeilingZapper_OG_CH1S1_Rare<public> := class<concrete>(entity) {}

  CharBlackMineralPowder_Creative_V1_Common<public> := class<concrete>(entity) {}

  ChiliChugSplash_BR_CH2S8_Exotic<public> := class<concrete>(entity) {}

  ChillerGrenade_BR_CH1S7_Common<public> := class<concrete>(entity) {}

  Chiller_BR_CH1S6_Common<public> := class<concrete>(entity) {}

  ChugCannon_BR_CH2S5_Exotic<public> := class<concrete>(entity) {}

  # LegacyChugJug_BR_CH1S2_Legendary
  ChugJug_BR_CH1S2_Legendary<public> := class<concrete>(entity) {}

  ChugJug_BR_CH6S2_Legendary<public> := class<concrete>(entity) {}

  ChugSplash_BR_CH1S9_Rare<public> := class<concrete>(entity) {}

  Clinger_BR_CH1S3_Uncommon<public> := class<concrete>(entity) {}

  CloakGauntlets_BR_CH4S3_Epic<public> := class<concrete>(entity) {}

  ClusterClinger_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  Coal_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  Coconut_BR_CH1S8_Common<public> := class<concrete>(entity) {}

  CommandCavernKeycard_BR_CH3S2_Legendary<public> := class<concrete>(entity) {}

  CopperOre_Creative_V1_Epic<public> := class<concrete>(entity) {}

  Corn_BR_CH2S3_Common<public> := class<concrete>(entity) {}

  CozyCampfire_BR_CH1S2_Rare<public> := class<concrete>(entity) {}

  CrashPadJr_BR_CH4S4_Uncommon<public> := class<concrete>(entity) {}

  CrashPad_BR_CH2S2_Rare<public> := class<concrete>(entity) {}

  CreativeFishingRod_Creative_V1_Common<public> := class<concrete>(entity) {}

  CreativeProFishingRod_Creative_V1_Rare<public> := class<concrete>(entity) {}

  CreepinCardboard_BR_CH2S2_Uncommon<public> := class<concrete>(entity) {}

  CuddleFish_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  DamageTrap_BR_CH1S2_Uncommon<public> := class<concrete>(entity) {}

  Decoy_BR_CH2S2_Rare<public> := class<concrete>(entity) {}

  DialADrop_BR_CH3S4_Epic<public> := class<concrete>(entity) {}

  Diamond_Creative_V1_Epic<public> := class<concrete>(entity) {}

  DuctTape_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  Dynamite_BR_CH1S6_Uncommon<public> := class<concrete>(entity) {}

  EfficientMechanicalParts_Creative_V1_Rare<public> := class<concrete>(entity) {}

  EnhancedHarpoonGun_BR_CH7S2_Mythic<public> := class<concrete>(entity) {}

  EstateVaultKeycard_BR_CH4S4_Legendary<public> := class<concrete>(entity) {}

  ExoticSlapBerryFizz_BR_CH6S4_Exotic<public> := class<concrete>(entity) {}

  FalconScout_BR_CH4S1_Epic<public> := class<concrete>(entity) {}

  FibrousHerbs_Creative_V1_Common<public> := class<concrete>(entity) {}

  FineGrainMineralPowder_Creative_V1_Common<public> := class<concrete>(entity) {}

  FireGrenade_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  FireTrap_BR_CH2S4_Uncommon<public> := class<concrete>(entity) {}

  FireflyJar_BR_CH2S3_Rare<public> := class<concrete>(entity) {}

  Flag_Creative_V1_Rare<public> := class<concrete>(entity) {}

  Flashbang_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  Flashlight_Creative_V1_Rare<public> := class<concrete>(entity) {}

  Flopper_BR_CH2S1_Uncommon<public> := class<concrete>(entity) {}

  FlowBerryFizz_BR_CH5S1_Rare<public> := class<concrete>(entity) {}

  FlowBerryMistGrenade_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  FlowBerry_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  FlowerPetals_Creative_V1_Common<public> := class<concrete>(entity) {}

  FortillaKeycard_BR_CH2S3_Legendary<public> := class<concrete>(entity) {}

  FragGrenade_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  FriendZoneBubble_BR_CH7S3_Exotic<public> := class<concrete>(entity) {}

  FrozenIcecreamCone_BR_CH3S3_Common<public> := class<concrete>(entity) {}

  GasCan_BR_CH2S3_Common<public> := class<concrete>(entity) {}

  Gliders_BR_CH1S7_Rare<public> := class<concrete>(entity) {}

  GoldSplash_BR_CH6S2_Rare<public> := class<concrete>(entity) {}

  Gold_BR_CH2S1_Common<public> := class<concrete>(entity) {}

  GrappleGlider_BR_CH3S4_Epic<public> := class<concrete>(entity) {}

  GrappleGlove_BR_CH3S3_Epic<public> := class<concrete>(entity) {}

  Grappler_BR_CH1S5_Epic<public> := class<concrete>(entity) {}

  GrayEruptionDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  GreenDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  GreenFleckedDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  GreenMarbledDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use Grenade_OG_CH1S1_Common instead." }
  # Deprecated. Please use Grenade_OG_CH1S1_Common instead.
  Grenade_BR_CH4MS1_Common<public> := class<concrete>(entity) {}

  Grenade_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  Grenade_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  Grenade_OG_CH1S1_Common<public> := class<concrete>(entity) {}

  GrottoKeycard_BR_CH2S2_Legendary<public> := class<concrete>(entity) {}

  Grub_Creative_V1_Common<public> := class<concrete>(entity) {}

  GuardianShield_BR_CH4S1_Rare<public> := class<concrete>(entity) {}

  GuzzleJuice_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  GuzzlingIcecreamCone_BR_CH3S3_Uncommon<public> := class<concrete>(entity) {}

  HarpoonGun_BR_CH2S1_Rare<public> := class<concrete>(entity) {}

  HealEgg_BR_CH4S2_Uncommon<public> := class<concrete>(entity) {}

  Herb_Creative_V1_Common<public> := class<concrete>(entity) {}

  HolidayPresents_BR_CH2S5_Legendary<public> := class<concrete>(entity) {}

  Honey_Creative_V1_Rare<public> := class<concrete>(entity) {}

  HopDrop_BR_CH2S4_Common<public> := class<concrete>(entity) {}

  HopEgg_BR_CH4S2_Rare<public> := class<concrete>(entity) {}

  HopFlopper_BR_CH2S4_Epic<public> := class<concrete>(entity) {}

  IcecreamCone_BR_CH3S3_Common<public> := class<concrete>(entity) {}

  IcyGrappler_BR_CH2S8_Exotic<public> := class<concrete>(entity) {}

  ImpulseGrenade_BR_CH1S2_Rare<public> := class<concrete>(entity) {}

  ImpulseGrenade_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  InflateABull_BR_CH2S7_Rare<public> := class<concrete>(entity) {}

  JellyBean_BR_CH2S4_Common<public> := class<concrete>(entity) {}

  Jellyfish_BR_CH2S4_Rare<public> := class<concrete>(entity) {}

  Jetpack_BR_CH1S4_Legendary<public> := class<concrete>(entity) {}

  Jewel_Creative_V1_Rare<public> := class<concrete>(entity) {}

  JulesGliderGun_BR_CH2S3_Mythic<public> := class<concrete>(entity) {}

  JunkRift_BR_CH1SX_Epic<public> := class<concrete>(entity) {}

  Key_BR_CH3S4_Rare<public> := class<concrete>(entity) {}

  LaunchPad_BR_CH3S4_Rare<public> := class<concrete>(entity) {}

  LawlessRiftLauncher_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  LawlessSlapCannon_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  LawlessSlapJug_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  LemonLime_Creative_V1_Common<public> := class<concrete>(entity) {}

  LightridersSurfCube_BR_CH6S3_Mythic<public> := class<concrete>(entity) {}

  LilWhipsSpecialServe_BR_CH3S3_Legendary<public> := class<concrete>(entity) {}

  LimitlessSevenSliders_BR_CH7S3_Mythic<public> := class<concrete>(entity) {}

  LumpOfCoal_BR_CH2S1_Common<public> := class<concrete>(entity) {}

  MalachiteOre_Creative_V1_Epic<public> := class<concrete>(entity) {}

  MapleSyrup_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  Meat_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  MechanicalParts_BR_CH2S6_Common<public> := class<concrete>(entity) {}

  MedKit_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  # LegacyMedKit_BR_PreSeason_Uncommon
  MedKit_BR_PreSeason_Uncommon<public> := class<concrete>(entity) {}

  MedMistSmokeGrenade_BR_CH6S2_Rare<public> := class<concrete>(entity) {}

  MedMist_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  Metal_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  MidasFlopper_BR_CH2S4_Legendary<public> := class<concrete>(entity) {}

  Milk_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  MonsterParts_BR_CH2S8_Common<public> := class<concrete>(entity) {}

  MystForm_BR_CH6S3_Epic<public> := class<concrete>(entity) {}

  MythicGoldfish_BR_CH2S1_Mythic<public> := class<concrete>(entity) {}

  NightRosesVoidOniMask_BR_CH6S1_Mythic<public> := class<concrete>(entity) {}

  NitroSplash_BR_CH5S3_Rare<public> := class<concrete>(entity) {}

  ObsidianOre_Creative_V1_Epic<public> := class<concrete>(entity) {}

  OceansBottomlessChugJug_BR_CH2S3_Mythic<public> := class<concrete>(entity) {}

  OrangePaintGrenade_BR_CH2S2_Rare<public> := class<concrete>(entity) {}

  OverdriveGrenade_BR_CH7S2_Rare<public> := class<concrete>(entity) {}

  Overdrive_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  OxidizedMineralPowder_Creative_V1_Common<public> := class<concrete>(entity) {}

  PatchworkTool_Creative_V1_Rare<public> := class<concrete>(entity) {}

  PeakyTwine_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  PepperMint_BR_CH2S4_Common<public> := class<concrete>(entity) {}

  Pepper_BR_CH1S8_Common<public> := class<concrete>(entity) {}

  PinkMarbledDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  PinkMushroom_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  PizzaParty_BR_CH3S1_Epic<public> := class<concrete>(entity) {}

  PizzaSlice_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  Planks_Creative_V1_Common<public> := class<concrete>(entity) {}

  PoisonDartTrap_BR_CH1S8_Uncommon<public> := class<concrete>(entity) {}

  PortABunker_BR_CH3S4_Uncommon<public> := class<concrete>(entity) {}

  PortACover_BR_CH6S2_Rare<public> := class<concrete>(entity) {}

  PortAFort_BR_CH1S3_Rare<public> := class<concrete>(entity) {}

  PortAFortress_BR_CH1S5_Legendary<public> := class<concrete>(entity) {}

  PrecisionAirStrike_BR_CH6S4_Legendary<public> := class<concrete>(entity) {}

  Presents_BR_CH1S7_Legendary<public> := class<concrete>(entity) {}

  PropOMatic_Creative_V1_Rare<public> := class<concrete>(entity) {}

  ProximityMine_BR_CH2S2_Rare<public> := class<concrete>(entity) {}

  ProximityMine_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  PulseScanner_BR_CH6S2_Epic<public> := class<concrete>(entity) {}

  Pumpkin_Creative_V1_Common<public> := class<concrete>(entity) {}

  PurplePaintGrenade_BR_CH2S2_Rare<public> := class<concrete>(entity) {}

  QuartzCrystal_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  RainbowCrystal_Creative_V1_Epic<public> := class<concrete>(entity) {}

  RaptorEye_Creative_V1_Rare<public> := class<concrete>(entity) {}

  ReconGrenade_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  RedEruptionDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  RedFleckedDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  RedMushroom_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  RedShimmeringDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  RemoteExplosives_BR_CH1S3_Epic<public> := class<concrete>(entity) {}

  RepairTorch_BR_CH3S2_Rare<public> := class<concrete>(entity) {}

  RiftFish_BR_CH2S5_Epic<public> := class<concrete>(entity) {}

  RiftPointDevice_Ballistic_V1_Exotic<public> := class<concrete>(entity) {}

  RiftToGo_BR_CH1S5_Epic<public> := class<concrete>(entity) {}

  RigKeycard_BR_CH2S2_Legendary<public> := class<concrete>(entity) {}

  RoastedChicken_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  RotatingGizmo_Creative_V1_Rare<public> := class<concrete>(entity) {}

  RoughMineralPowder_Creative_V1_Common<public> := class<concrete>(entity) {}

  RoughOre_Creative_V1_Common<public> := class<concrete>(entity) {}

  RustyCan_BR_CH2S1_Common<public> := class<concrete>(entity) {}

  RustyMechanicalParts_Creative_V1_Rare<public> := class<concrete>(entity) {}

  SevenSliders_BR_CH7S3_Epic<public> := class<concrete>(entity) {}

  ShadowBomb_BR_CH1S8_Uncommon<public> := class<concrete>(entity) {}

  ShadowFlopper_BR_CH2S8_Rare<public> := class<concrete>(entity) {}

  ShadowshardCrystal_Creative_V1_Epic<public> := class<concrete>(entity) {}

  SharkKeycard_BR_CH2S2_Legendary<public> := class<concrete>(entity) {}

  SharkTooth_Creative_V1_Rare<public> := class<concrete>(entity) {}

  ShieldBreakerEMP_BR_CH4S4_Rare<public> := class<concrete>(entity) {}

  ShieldBubbleJr_BR_CH5S2_Uncommon<public> := class<concrete>(entity) {}

  ShieldBubble_BR_CH1SX_Rare<public> := class<concrete>(entity) {}

  ShieldFish_BR_CH2S4_Rare<public> := class<concrete>(entity) {}

  ShieldKeg_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  ShieldMushroom_BR_CH1S4_Common<public> := class<concrete>(entity) {}

  ShieldPotion_BR_CH5S1_Rare<public> := class<concrete>(entity) {}

  # LegacyShieldPotion_BR_PreSeason_Rare
  ShieldPotion_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  ShockRock_BR_CH7S3_Epic<public> := class<concrete>(entity) {}

  ShockwaveGrenade_BR_CH1S5_Epic<public> := class<concrete>(entity) {}

  Shove_Creative_V1_Common<public> := class<concrete>(entity) {}

  SignalRemoteA_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  SignalRemoteB_Creative_V1_Rare<public> := class<concrete>(entity) {}

  SignalRemoteC_Creative_V1_Epic<public> := class<concrete>(entity) {}

  SignalRemoteD_Creative_V1_Legendary<public> := class<concrete>(entity) {}

  SignalRemote_Creative_V1_Common<public> := class<concrete>(entity) {}

  SilverOre_Creative_V1_Epic<public> := class<concrete>(entity) {}

  SimpleMechanicalParts_Creative_V1_Rare<public> := class<concrete>(entity) {}

  SimpleMineralPowder_Creative_V1_Common<public> := class<concrete>(entity) {}

  SimpleTwine_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  SkyesGrappler_BR_CH2S2_Mythic<public> := class<concrete>(entity) {}

  SkylineDeployer_BR_CH7S2_Rare<public> := class<concrete>(entity) {}

  SlapBerry_BR_CH4S1_Uncommon<public> := class<concrete>(entity) {}

  SlapCandyCorn_BR_CH7S4_Exotic<public> := class<concrete>(entity) {}

  SlapJuice_BR_CH4S1_Rare<public> := class<concrete>(entity) {}

  SlapSplash_BR_CH4S3_Rare<public> := class<concrete>(entity) {}

  SlapperoniPizza_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  SlapperoniSlice_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  SleekMechanicalParts_Creative_V1_Rare<public> := class<concrete>(entity) {}

  SlurpJuice_BR_CH1S1_Legendary<public> := class<concrete>(entity) {}

  SlurpJuice_BR_CH6S4_Epic<public> := class<concrete>(entity) {}

  SlurpMushroom_BR_CH2S1_Common<public> := class<concrete>(entity) {}

  Slurpfish_BR_CH2S1_Epic<public> := class<concrete>(entity) {}

  SmallFry_BR_CH2S1_Common<public> := class<concrete>(entity) {}

  # LegacySmallShieldPotion_BR_CH1S2_Uncommon
  SmallShieldPotion_BR_CH1S2_Uncommon<public> := class<concrete>(entity) {}

  SmallShieldPotion_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  SmokeCloud_BR_CH7S3_Common<public> := class<concrete>(entity) {}

  SmokeGrenade_BR_CH1S1_Uncommon<public> := class<concrete>(entity) {}

  SmokeGrenade_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  SneakySnowman_BR_CH2S1_Rare<public> := class<concrete>(entity) {}

  SneakySnowman_OG_CH1S7_Common<public> := class<concrete>(entity) {}

  SnowyFlopper_BR_CH2S5_Uncommon<public> := class<concrete>(entity) {}

  SpectralTwine_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  SpectroliteOre_Creative_V1_Epic<public> := class<concrete>(entity) {}

  # SpeedBoost_Creative_V1_Epic
  SpeedBoostHigh_Creative_V1_Epic<public> := class<concrete>(entity) {}

  # SpeedBoost_Creative_V1_Uncommon
  SpeedBoostLow_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  # SpeedBoost_Creative_V1_Rare
  SpeedBoostMedium_Creative_V1_Rare<public> := class<concrete>(entity) {}

  SpicyFish_BR_CH2S4_Rare<public> := class<concrete>(entity) {}

  SpicyIcecreamCone_BR_CH3S3_Common<public> := class<concrete>(entity) {}

  SpireJumpboots_BR_CH2S6_Mythic<public> := class<concrete>(entity) {}

  # Module import path: /Fortnite.com/Items/StarWars
  (/Fortnite.com/Items:)StarWars<public> := module {
    @available { MinUploadedAtFNVersion := 4020 }
    # Force Awareness as an augment item. Only usable with a
    # lightsaber equipped.
    ForcePowerAwareness_LightsaberAugment_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Distraction as an augment item. Only usable with a
    # lightsaber equipped.
    ForcePowerDistraction_LightsaberAugment_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Heal as an augment item. Only usable with a lightsaber equipped.
    ForcePowerHeal_LightsaberAugment_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Lightning as an augment item. Only usable with a
    # lightsaber equipped.
    ForcePowerLightning_LightsaberAugment_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Pull as an augment item. Only usable with a lightsaber equipped.
    ForcePowerPull_LightsaberAugment_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Push as an augment item. Only usable with a lightsaber equipped.
    ForcePowerPush_LightsaberAugment_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Saber Throw as an augment item. Only usable with a
    # lightsaber equipped.
    ForcePowerSaberThrow_LightsaberAugment_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Shield as an augment item. Only usable with a lightsaber equipped.
    ForcePowerShield_LightsaberAugment_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Throw as an augment item. Only usable with a lightsaber equipped.
    ForcePowerThrow_LightsaberAugment_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Training (Jump & Sprint) as an augment item.
    ForcePowerTraining_Augment_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Mind Trick as an augment item. Only usable with a
    # lightsaber equipped.
    ForcePowerTrick_LightsaberAugment_V1<public><native> := class<concrete>(entity) {}

    using { /Verse.org/Native }
    using { /Verse.org/SceneGraph }
    @available { MinUploadedAtFNVersion := 4020 }
    Jetpack_V1_Mythic<public> := class<concrete>(entity) {}
  }

  # Module import path: /Fortnite.com/Items/StarWars
  (/Fortnite.com/Items:)StarWars<public> := module {
    using { /Verse.org/SceneGraph }
    CivilianFemaleDelta_V1_Rare<public> := class<concrete>(entity) {}

    CivilianFemaleLambda_V1_Rare<public> := class<concrete>(entity) {}

    CivilianFemaleLimit_V1_Rare<public> := class<concrete>(entity) {}

    CivilianFemalePrime_V1_Rare<public> := class<concrete>(entity) {}

    CivilianFemaleSigma_V1_Rare<public> := class<concrete>(entity) {}

    CivilianFemaleVector_V1_Rare<public> := class<concrete>(entity) {}

    CivilianMaleDelta_V1_Rare<public> := class<concrete>(entity) {}

    CivilianMaleLambda_V1_Rare<public> := class<concrete>(entity) {}

    CivilianMaleLimit_V1_Rare<public> := class<concrete>(entity) {}

    CivilianMalePrime_V1_Rare<public> := class<concrete>(entity) {}

    CivilianMaleSigma_V1_Rare<public> := class<concrete>(entity) {}

    CivilianMaleVector_V1_Rare<public> := class<concrete>(entity) {}

    Disguise212thBattalionTrooper_V1_Rare<public> := class<concrete>(entity) {}

    Disguise501stTrooper_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseAWRTrooper_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseAhsokasCloneTrooper_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseCloneTrooper_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseCoruscantGuard_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseFirstOrderStormtrooper_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianHonorGreen_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianHonorYellow_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianHonor_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianLoyaltyBlue_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianLoyaltyGold_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianLoyalty_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianSpiritGreen_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianSpiritRed_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianSpirit_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianStrengthBlue_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianStrengthRed_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseMandalorianStrength_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperFemaleArctic_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperFemaleDeckside_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperFemaleDust_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperFemaleForest_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperFemaleOcean_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperFemaleSand_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperFemaleTundra_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperMaleArctic_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperMaleDeckside_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperMaleDust_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperMaleForest_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperMaleOcean_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperMaleSand_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseRebelTrooperMaleTundra_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseSithTrooper_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseStormtrooperSamurai_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseStormtrooper_V1_Rare<public> := class<concrete>(entity) {}

    DisguiseWolfPackTrooper_V1_Rare<public> := class<concrete>(entity) {}

    EnhancedMandalorianJetpack_V1_Mythic<public> := class<concrete>(entity) {}

    ImperialAirStrike_V1_Legendary<public> := class<concrete>(entity) {}

    MoonTraderFemaleDelta_V1_Rare<public> := class<concrete>(entity) {}

    MoonTraderFemaleLambda_V1_Rare<public> := class<concrete>(entity) {}

    MoonTraderFemaleLimit_V1_Rare<public> := class<concrete>(entity) {}

    MoonTraderFemalePrime_V1_Rare<public> := class<concrete>(entity) {}

    MoonTraderFemaleSigma_V1_Rare<public> := class<concrete>(entity) {}

    MoonTraderFemaleVector_V1_Rare<public> := class<concrete>(entity) {}

    MoonTraderMaleDelta_V1_Rare<public> := class<concrete>(entity) {}

    MoonTraderMaleLambda_V1_Rare<public> := class<concrete>(entity) {}

    MoonTraderMaleLimit_V1_Rare<public> := class<concrete>(entity) {}

    MoonTraderMalePrime_V1_Rare<public> := class<concrete>(entity) {}

    MoonTraderMaleSigma_V1_Rare<public> := class<concrete>(entity) {}

    MoonTraderMaleVector_V1_Rare<public> := class<concrete>(entity) {}

    RebelAirStrike_V1_Legendary<public> := class<concrete>(entity) {}
  }

  StealthSplash_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  StinkBomb_BR_CH1S4_Rare<public> := class<concrete>(entity) {}

  StinkFish_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  StinkSac_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  Stone_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  StormFlip_BR_CH1S9_Epic<public> := class<concrete>(entity) {}

  StringyTwine_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  SturdyMechanicalParts_Creative_V1_Rare<public> := class<concrete>(entity) {}

  SturdyTwine_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  SunbeamCrystal_Creative_V1_Epic<public> := class<concrete>(entity) {}

  SuperLaunchPad_Creative_V1_Epic<public> := class<concrete>(entity) {}

  SuperSlapSplash_BR_CH4S3_Exotic<public> := class<concrete>(entity) {}

  SurfCube_BR_CH6S3_Epic<public> := class<concrete>(entity) {}

  @experimental
  Telekineticon_Creative_V1_Common<public><native> := class<concrete>(entity) {}

  ThermalFish_BR_CH2S4_Legendary<public> := class<concrete>(entity) {}

  ThermalTaffy_BR_CH2S4_Common<public> := class<concrete>(entity) {}

  Thermite_BR_CH6S2_Rare<public> := class<concrete>(entity) {}

  ThunderboltOfZeus_BR_CH5S2_Mythic<public> := class<concrete>(entity) {}

  Torch_Creative_V1_Rare<public> := class<concrete>(entity) {}

  TrackingVisor_BR_CH6S3_Rare<public> := class<concrete>(entity) {}

  Unarmed_Creative_V1_Common<public> := class<concrete>(entity) {}

  UnstableBounceGrenade_BR_CH6S3_Exotic<public> := class<concrete>(entity) {}

  VehicleModCowCatcher_BR_CH3S2_Common<public> := class<concrete>(entity) {}

  VehicleModOffRoadTires_BR_CH2S6_Common<public> := class<concrete>(entity) {}

  VendettaFlopper_BR_CH2S4_Legendary<public> := class<concrete>(entity) {}

  VindertechMechanicalParts_Creative_V1_Rare<public> := class<concrete>(entity) {}

  VoidOniMask_BR_CH6S1_Epic<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use WallDynamo_OG_CH1S1_Rare instead." }
  # Deprecated. Please use WallDynamo_OG_CH1S1_Rare instead.
  WallDynamo_BR_CH1S1_Rare<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use WallDynamo_OG_CH1S1_Rare instead." }
  # Deprecated. Please use WallDynamo_OG_CH1S1_Rare instead.
  WallDynamo_BR_CH4MS1_Rare<public> := class<concrete>(entity) {}

  WallDynamo_OG_CH1S1_Rare<public> := class<concrete>(entity) {}

  Wheat_Creative_V1_Common<public> := class<concrete>(entity) {}

  WhiteDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  WhiteMarbledDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  WhiteMushroom_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  WhiteShimmeringDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  WhiteSpeckledDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  WildguardReliksCloakGauntlets_BR_CH4S3_Mythic<public> := class<concrete>(entity) {}

  WildwaspJar_BR_CH4S3_Rare<public> := class<concrete>(entity) {}

  WingsOfIcarus_BR_CH5S2_Epic<public> := class<concrete>(entity) {}

  Wingsuit_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  WitchBroom_BR_CH2S4_Mythic<public> := class<concrete>(entity) {}

  WitchBroom_BR_CH6S4_Epic<public> := class<concrete>(entity) {}

  WolfTooth_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  Wood_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  YellowEruptionDinoEgg_Creative_V1_Rare<public> := class<concrete>(entity) {}

  YellowMushroom_Creative_V1_Uncommon<public> := class<concrete>(entity) {}

  ZeroPointFish_BR_CH2S5_Rare<public> := class<concrete>(entity) {}

  ZeroPointPretzel_BR_CH2S8_Uncommon<public> := class<concrete>(entity) {}

  telekineticon_component<public><native> := class<final_super>(component) {
    # Called when the hold on a grabbed object is broken by forces being applied
    # to it.  Provides the `creative_prop` that is no longer being grabbed.
    BreakHoldPropEvent<public><final><native>: listenable(creative_prop) = external {}

    # If the item has a grabbed object, drop it. Fails if no object is
    # being grabbed.
    (/Fortnite.com/Items/telekineticon_component:)Drop<public><native>()<transacts><decides>: void

    # Called when a grabbed object is dropped. Provides the
    # dropped `creative_prop`.
    DropPropEvent<public><final><native>: listenable(creative_prop) = external {}

    # Get the current object being grabbed. Fails if no object is being grabbed.
    GetHeldProp<public><native>()<transacts><decides>: creative_prop

    # Called when an object is grabbed. Provides the held `creative_prop`.
    GrabPropEvent<public><final><native>: listenable(creative_prop) = external {}

    @editable
    # The hold breaks when an applied force pushes the object past this
    # distance, in cm, from its hold position.  Larger values will allow the
    # object to be pushed around and spring back to its hold position.  If
    # `0.0`, `NaN`, or a negative value is provided, any physical interaction
    # will cause the object to be dropped.  If `Inf` is provided, the hold on
    # the object cannot be broken.
    var BreakDistance<public>: float = external {}

    @editable
    # The current distance, in cm, from the grabbing agent to the physical prop,
    # along the agent`s forward vector. If false, no physical prop is currently
    # being held. If set to false and a prop is being held, the prop is dropped.
    # If `0.0`, `NaN`, or a negative value is provided, the object is held at a
    # distance of `0.0` cm. If `Inf` is provided, the object is held at a
    # distance as far as can be supported.
    var CurrentHoldDistance<public>: ?float = external {}

    @editable
    # The distance, in cm, objects can be grabbed. If `0.0`, `NaN`, or a
    # negative value is provided, there is no range. If `Inf` is provided, any
    # object in the playspace can be affected.
    var GrabRange<public>: float = external {}

    @editable
    # Determines the object`s rotation when grabbed.
    var HoldOrientationType<public>: telekineticon_hold_orientation = external {}

    @editable
    # Determines where on the object the object is grabbed.
    var HoldPointType<public>: telekineticon_hold_point = external {}

    @editable
    # The strength of the acceleration, in cm/second^2, that holds the physical
    # prop. With a 1kg prop - ~`1.0` would allow the object to be dragged on the
    # ground when the player moves. ~`10.0` causes the object to be lifted off
    # the ground when pointing upwards, but up to a distance. ~`100.0` holds the
    # object with some wobble. ~`1000.0` stiffly holds the object with very
    # little wobble If `0.0`, `NaN`, or a negative value is provided, the value
    # is clamped to `0.0`. If `Inf` is provided, the hold is rigid and forces do
    # not affect the object being held.
    var HoldStiffness<public>: float = external {}

    @editable
    # The distance in front of the grabbing agent, in cm, the physical prop is
    # held, along the agent`s forward vector. If false, the object stays where
    # it was grabbed relative to the agent`s position. If `0.0`, `NaN`, or a
    # negative value is provided, the object is held at a distance of `0.0` cm.
    # If `Inf` is provided, the object is held at a distance as far as can
    # be supported.
    var StartingGrabDistance<public>: ?float = external {}
  }

  # Used with `telekineticon_component.HoldOrientation` to determine the
  # object`s rotation when held.
  telekineticon_hold_orientation<public><native> := enum<open> {
    # The object maintains its orientation relative to when it was held.
    AsGrabbed

    # The object does not have a set rotation. Instead, it is rotated as forces
    # interact with it.
    None
  }

  using { /Fortnite.com/Devices }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  # Used with `telekineticon_component.HoldPoint` to determine where on an
  # object the object is held.
  telekineticon_hold_point<public><native> := enum<open> {
    # The point of the object representing the object`s balance point.
    CenterOfMass

    # The point on the object from the reticle to the object through the camera
    # when the object is grabbed.
    GrabPoint
  }
}

LootPools<public> := module {
  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Rolls the loot of a Fortnite ammo box.
  fort_loot_pool_ammo_box<public> := class<final><concrete>(loot_pool) {}

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Rolls the loot of a rare Fortnite ammo box, the upgraded version an ammo box
  # can spawn as.
  fort_loot_pool_ammo_box_rare<public> := class<final><concrete>(loot_pool) {}

  using { /UnrealEngine.com/LootPools }
  using { /Verse.org/Native }
  # Verse path: /Fortnite.com/LootPools
  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Rolls the loot of a regular Fortnite chest.
  fort_loot_pool_chest<public> := class<final><concrete>(loot_pool) {}

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Rolls the loot of a rare Fortnite chest, the upgraded version a regular
  # chest can spawn as.
  fort_loot_pool_chest_rare<public> := class<final><concrete>(loot_pool) {}

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Rolls the loot of a Fortnite food box.
  fort_loot_pool_food_box<public> := class<final><concrete>(loot_pool) {}

  @available { MinUploadedAtFNVersion := 4310 }
  @experimental
  # Rolls the loot of a Fortnite supply drop.
  fort_loot_pool_supply_drop<public> := class<final><concrete>(loot_pool) {}
}

Marketplace<public> := module {
  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `BuyOffer` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `BuyOffer` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)BuyOffer<public>(
    Player: player,
    Offer: (/Fortnite.com/Marketplace:)offer
  )<suspends>: logic = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `ConsumeEntitlement` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `ConsumeEntitlement` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)ConsumeEntitlement<public>(
    Player: player,
    entitlement_type: concrete_subtype((/Fortnite.com/Marketplace:)entitlement),
    ?Count: int = external {}
  )<suspends>: logic = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `GetEntitlementsChangedEvent` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `GetEntitlementsChangedEvent` from the
  # /UnrealEngine.com/Marketplace module instead.
  (/Fortnite.com/Marketplace:)GetEntitlementsChangedEvent<public>(
    Player: player,
    entitlement_type: subtype((/UnrealEngine.com/Marketplace:)entitlement)
  ): listenable(tuple(player, [](/UnrealEngine.com/Marketplace:)entitlement_change(entitlement_type))) = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `GetPriceVBucks` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `GetPriceVBucks` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)GetPriceVBucks<public>(P: (/Fortnite.com/Marketplace:)price_vbucks): float = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `GetPurchasedEntitlements` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `GetPurchasedEntitlements` from the
  # /UnrealEngine.com/Marketplace module instead.
  (/Fortnite.com/Marketplace:)GetPurchasedEntitlements<public>(
    Player: player,
    entitlement_type: subtype((/UnrealEngine.com/Marketplace:)entitlement)
  )<suspends>: []tuple(entitlement_type, int) = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `GrantEntitlement` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `GrantEntitlement` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)GrantEntitlement<public>(
    Player: player,
    entitlement_type: concrete_subtype((/Fortnite.com/Marketplace:)entitlement),
    ?Count: int = external {}
  )<suspends>: logic = external {}

  @deprecated { Message := "Use `MakePriceVBucks` from the /UnrealEngine.com/Marketplace module instead." }
  @available { MinUploadedAtFNVersion := 3800 }
  # DEPRECATED - Use `MakePriceVBucks` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)MakePriceVBucks<public>: type {
    _(: float)<converges>: (/Fortnite.com/Marketplace:)price_vbucks
  } = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated {
    Message := "Use `RestrictDirectPromptsToPurchase` from the /UnrealEngine.com/Marketplace module instead."
  }
  # DEPRECATED - Use `RestrictDirectPromptsToPurchase` from the
  # /UnrealEngine.com/Marketplace module instead.
  (/Fortnite.com/Marketplace:)RestrictDirectPromptsToPurchase<public>(
    Player: player
  )<decides><reads>: void = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `RestrictPaidRandomItems` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `RestrictPaidRandomItems` from the
  # /UnrealEngine.com/Marketplace module instead.
  (/Fortnite.com/Marketplace:)RestrictPaidRandomItems<public>(Player: player)<decides><reads>: void = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `ShowOffersDialog` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `ShowOffersDialog` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)ShowOffersDialog<public>(
    Player: player,
    Offers: [](/Fortnite.com/Marketplace:)offer,
    ?Title: message = external {}
  )<suspends>: void = external {}

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `bundle_offer` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `bundle_offer` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)bundle_offer<public> := (/UnrealEngine.com/Marketplace:)bundle_offer

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `entitlement` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `entitlement` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)entitlement<public> := (/UnrealEngine.com/Marketplace:)entitlement

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `entitlement_change` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `entitlement_change` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)entitlement_change<public>(
    t: type
  ) := (/UnrealEngine.com/Marketplace:)entitlement_change(t)

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `entitlement_offer` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `entitlement_offer` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)entitlement_offer<public> := (/UnrealEngine.com/Marketplace:)entitlement_offer

  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `offer` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `offer` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)offer<public> := (/UnrealEngine.com/Marketplace:)offer

  @deprecated { Message := "Use `offer_interactable_component` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `offer_interactable_component` from the
  # /UnrealEngine.com/Marketplace module instead.
  (/Fortnite.com/Marketplace:)offer_interactable_component<public> := (/UnrealEngine.com/Marketplace:)offer_interactable_component

  using { /Verse.org/Simulation }
  # Verse path: /Fortnite.com/Marketplace
  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `price_dimension` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `price_dimension` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)price_dimension<public> := (/UnrealEngine.com/Marketplace:)price_dimension

  using { /UnrealEngine.com/Marketplace }
  using { /Verse.org/Native }
  # Verse path: /Fortnite.com/Marketplace
  @available { MinUploadedAtFNVersion := 3800 }
  @deprecated { Message := "Use `price_vbucks` from the /UnrealEngine.com/Marketplace module instead." }
  # DEPRECATED - Use `price_vbucks` from the /UnrealEngine.com/Marketplace
  # module instead.
  (/Fortnite.com/Marketplace:)price_vbucks<public> := (/UnrealEngine.com/Marketplace:)price_vbucks
}

# Module import path: /Fortnite.com/Playspaces
Playspaces<public> := module {
  # Returns an associated `fort_playspace` for this entity.  * Fails if this
  # entity is not in the scene, and therefore not associated with a playspace.
  (InEntity: entity).GetPlayspaceForEntity<public><native>()<transacts><decides>: fort_playspace

  using { /Fortnite.com/Teams }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  # A nested container that scopes objects, style, gameplay rules, visuals, etc.
  # All objects and players in an experience will belong to a fort_playspace.
  # There is typically one `fort_playspace` for an entire experience, though
  # this may change in the future as the platform evolves.
  #
  # To access the `fort_playspace` for a `creative_device`
  # use `creative_device.GetPlayspace`.
  fort_playspace<public><native> := interface<epic_internal> {
    # Get all `agent`s that are participating in the current `fort_playspace`
    # experience. Participants might be human players (of `player` type) or
    # AI-controlled characters (of `agent` type) that are registered and
    # affecting the participant's count.
    GetParticipants<public>()<transacts>: []agent

    # Get all human `player`s that are in the current `fort_playspace`.
    GetPlayers<public>()<transacts>: []player

    # Get the `fort_team_collection` for the current `fort_playspace`.
    GetTeamCollection<public>()<transacts>: fort_team_collection

    # Signaled when a participant `agent` joins the `fort_playspace`. Returns a
    # subscribable with a payload
    # of the`agent` that entered the `fort_playspace`.
    ParticipantAddedEvent<public>(): listenable(agent)

    # Signaled when a participant `agent` leaves the `fort_playspace`. Returns a
    # subscribable with a payload of the`agent` that left the `fort_playspace`.
    ParticipantRemovedEvent<public>(): listenable(agent)

    # Signaled when a human `player` joins the `fort_playspace`. Returns a
    # subscribable with a payload
    # of the`player` that entered the `fort_playspace`.
    PlayerAddedEvent<public>(): listenable(player)

    # Signaled when a human `player` leaves the `fort_playspace`. Returns a
    # subscribable with a payload of the`player` that left the `fort_playspace`.
    PlayerRemovedEvent<public>(): listenable(player)
  }
}

@available { MinUploadedAtFNVersion := 4300 }
# Module import path: /Fortnite.com/Progression
(/Fortnite.com:)Progression<public> := module {
  using { /UnrealEngine.com }
  using { /Verse.org }
  # A category in the Fortnite quest UI.
  fort_quest_category<public><native> := class<abstract>((/UnrealEngine.com:)Progression.quest_category) {}

  # The quest collection whose quests show in the Fortnite quest UI; only quests
  # implementing `has_description` display.
  # `has_icon`, `has_objective` and `has_quest_rewards` supply a shown quest's
  # badge, progress and rewards.
  fort_quest_collection<public><native> := class<final>((/Verse.org:)Progression.quest_collection) {}
}

@available { MinUploadedAtFNVersion := 4200 }
# Module import path: /Fortnite.com/SceneGraphCameras
SceneGraphCameras<public> := module {
  @available { MinUploadedAtFNVersion := 4300 }
  # A value interpolator that first accelerates up to a maximum speed, and then
  # decelerates before reaching the target value.
  fort_acceleration_deceleration_camera_value_interpolation_settings<public><native> := class<concrete>(
    fort_camera_value_interpolation_settings
  ) {
    # The acceleration rate at the start of interpolation.
    Acceleration<public><native>: float = external {}

    # The deceleration rate at the end of interpolation.
    Deceleration<public><native>: float = external {}

    # The maximum speed reachable during interpolation.
    MaxSpeed<public><native>: float = external {}
  }

  using { /Verse.org/Native }
  using { /Verse.org/SceneGraph }
  using { /Verse.org/Simulation }
  using { /Verse.org/SpatialMath }
  @available { MinUploadedAtFNVersion := 4300 }
  # Camera modifier that attaches the camera to a target entity.
  fort_attach_to_entity_camera_modifier<public><native> := class<concrete>(camera_modifier) {
    @editable
    # Modify the render rotation to attach to the target's rotation?
    var ShouldFollowOrientation<public><native>: logic = external {}

    @editable
    # Modify the render location to attach to the target's location?
    var ShouldFollowTranslation<public><native>: logic = external {}

    @editable
    # Entity to attach to.
    var TargetEntity<public><native>: entity = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Auto-rotation settings for a boom arm camera modifier.
  fort_auto_rotate_camera_modifier_settings<public><native> := class<concrete> {
    @editable
    # The direction to re-align towards
    Direction<public><native>: fort_camera_auto_rotate_direction = external {}

    @editable
    # The minimum player-induced/manual rotation in radians, to
    # deactivate auto-rotation.
    DisableThreshold<public><native>: float = external {}

    @editable
    # Interpolation settings to use when re-aligning towards the
    # auto-rotate direction.
    InterpolationSettings<public><native>: fort_camera_value_interpolation_settings = external {}

    @editable
    # Whether to auto-rotate pitch.
    ShouldAutoRotatePitch<public><native>: logic = external {}

    @editable
    # Whether to auto-rotate yaw.
    ShouldAutoRotateYaw<public><native>: logic = external {}

    @editable
    # The time in seconds, to wait before re-aligning.
    WaitTime<public><native>: float = external {}

    @editable
    # Whether to enable auto-rotation
    var IsEnabled<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Base class for camera modifiers that frame a target.
  fort_base_framing_camera_modifier<public><native> := class<abstract>(camera_modifier) {
    @editable
    # Whether to frame the target with the ideal framing immediately on the
    # first frame.
    ShouldInitializeWithIdealFraming<public><native>: logic = external {}

    @editable
    # The size of the dead zone, i.e. the zone inside which the target can
    # freely move.
    # Sizes are expressed screen percentages around the desired
    # framing location.
    var DeadZoneScreenSpaceBottom<public><native>: float = external {}

    @editable
    # The size of the dead zone, i.e. the zone inside which the target can
    # freely move.
    # Sizes are expressed screen percentages around the desired
    # framing location.
    var DeadZoneScreenSpaceLeft<public><native>: float = external {}

    @editable
    # The size of the dead zone, i.e. the zone inside which the target can
    # freely move.
    # Sizes are expressed screen percentages around the desired
    # framing location.
    var DeadZoneScreenSpaceRight<public><native>: float = external {}

    @editable
    # The size of the dead zone, i.e. the zone inside which the target can
    # freely move.
    # Sizes are expressed screen percentages around the desired
    # framing location.
    var DeadZoneScreenSpaceTop<public><native>: float = external {}

    @editable
    # The time spent ramping down the reframing after entering the dead zone. If
    # set to zero or a negative value, reframing will immediately stop once the
    # target has entered the dead zone. Otherwise, the ReframeDampingFactor will
    # interpolate towards zero over the specified amount of seconds.
    var DisengageTimeSeconds<public><native>: float = external {}

    @editable
    # The ideal horizontal screen-space position of the target.
    var IdealFramingLocationScreenSpaceLeft<public><native>: float = external {}

    @editable
    # The ideal vertical screen-space position of the target.
    var IdealFramingLocationScreenSpaceUp<public><native>: float = external {}

    @editable
    # If valid, the recentering damping factor will interpolate between
    # LowReframeDampingFactor and ReframeDampingFactor as the target moves
    # between the ideal target position and the boundaries of the hard-zone.
    # If invalid, no interpolation occurs and the damping factor is always equal
    # to ReframeDampingFactor.
    var LowReframeDampingFactor<public><native>: ?float = external {}

    @editable
    # The time spent ramping up the reframing after exiting the dead zone. If
    # set to zero or a negative value, reframing will immediately restart once
    # the target has exited the dead zone. Otherwise the ReframeDampingFactor
    # will interpolate from zero to its desired value over the specified amount
    # of seconds.
    var ReengageTimeSeconds<public><native>: float = external {}

    @editable
    # The damping factor for how fast the framing recenters on the target.
    var ReframeDampingFactor<public><native>: float = external {}

    @editable
    # The margins of the soft zone, i.e. the zone inside which the reframing
    # will engage, in order to bring the target back towards the ideal framing
    # position. If the target is outside of the soft zone, it will be forcibly
    # and immedialy brought back to its edges, so this zone also defines the
    # "hard" or "safe" zone of framing. Sizes are expressed in screen
    # percentages from the edges.
    var SoftZoneScreenSpaceBottom<public><native>: float = external {}

    @editable
    # The margins of the soft zone, i.e. the zone inside which the reframing
    # will engage, in order to bring the target back towards the ideal framing
    # position. If the target is outside of the soft zone, it will be forcibly
    # and immedialy brought back to its edges, so this zone also defines the
    # "hard" or "safe" zone of framing. Sizes are expressed in screen
    # percentages from the edges.
    var SoftZoneScreenSpaceLeft<public><native>: float = external {}

    @editable
    # The margins of the soft zone, i.e. the zone inside which the reframing
    # will engage, in order to bring the target back towards the ideal framing
    # position. If the target is outside of the soft zone, it will be forcibly
    # and immedialy brought back to its edges, so this zone also defines the
    # "hard" or "safe" zone of framing. Sizes are expressed in screen
    # percentages from the edges.
    var SoftZoneScreenSpaceRight<public><native>: float = external {}

    @editable
    # The margins of the soft zone, i.e. the zone inside which the reframing
    # will engage, in order to bring the target back towards the ideal framing
    # position. If the target is outside of the soft zone, it will be forcibly
    # and immedialy brought back to its edges, so this zone also defines the
    # "hard" or "safe" zone of framing. Sizes are expressed in screen
    # percentages from the edges.
    var SoftZoneScreenSpaceTop<public><native>: float = external {}

    # Targets to frame, mapping each target entity to the weight it contributes
    # to the framing calculation.
    var TargetEntities<public>: [entity]float = external {}

    @editable
    # How far ahead to look in time when attempting to anticipate the movement
    # of the target.
    var TargetMovementAnticipationTimeSeconds<public><native>: float = external {}

    @editable
    var WeightedTargets<protected><native>: []fort_weighted_target_entity = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Camera modifier that can rotate the camera in yaw and pitch based on
  # player input.
  fort_boom_arm_camera_modifier<public><native> := class<concrete>(camera_modifier) {
    @editable
    # Auto rotation settings
    AutoRotateSettings<public><native>: fort_auto_rotate_camera_modifier_settings = external {}

    @editable
    # Interpolation settings to use for changing the boom length based on its
    # pivot's movements.
    BoomLengthInterpolationSettings<public><native>: fort_camera_value_interpolation_settings = external {}

    @editable
    # If true, the boom arm's rotation will add to the existing rotation instead
    # of being absolute.
    IsRotationAdditive<public><native>: logic = external {}

    @editable
    # The offset of the boom. Rotation occurs at the base (i.e. before
    # the offset).
    var BoomOffset<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}

    @editable
    # The maximum amount of backward movement the interpolator can introduce,
    # expressed as a factor of the default boom length. If the value is less
    # than 0.0 then there is no limit.
    var MaxBackwardInterpolationFactor<public><native>: float = external {}

    @editable
    # The maximum amount of forward movement the interpolator can introduce,
    # expressed as a factor of the default boom length. If the value is less
    # than 0.0 then there is no limit.
    var MaxForwardInterpolationFactor<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  fort_camera_auto_rotate_direction<public><native> := enum<open> {
    Facing

    GlobalForward

    Movement

    MovementOrFacing
  }

  @available { MinUploadedAtFNVersion := 4300 }
  fort_camera_offset_space<public><native> := enum<open> {
    CameraSpace

    GlobalSpace

    PivotSpace
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # A camera value interpolator allows a camera modifier to control how a given
  # value is interpolated to a given target.
  fort_camera_value_interpolation_settings<public><native> := class<concrete> {}

  @available { MinUploadedAtFNVersion := 4300 }
  # Camera modifier that pushes the camera out of world collision.
  fort_collision_push_camera_modifier<public><native> := class<concrete>(camera_modifier) {
    @editable
    # Interpolation settings to use when pulling camera in, towards the
    # pivot point.
    PullInterpolationSettings<public><native>: fort_camera_value_interpolation_settings = external {}

    @editable
    # Interpolation settings to use when pushing camera out, away from the
    # pivot point.
    PushInterpolationSettings<public><native>: fort_camera_value_interpolation_settings = external {}

    @editable
    # Sphere radius to use for collision shape cast.
    var CollisionSphereRadius<public><native>: float = external {}

    @editable
    # Collision will ignore the specified entities only.
    var IgnoreEntities<public><native>: []entity = external {}

    @editable
    # Collision will ignore the specified entities and all their descendants. If
    # an entity is in both arrays, then this one takes precedence as being in
    # IgnoreEntities doesn't specifically exclude an entity's descendants from
    # being included, it just doesn't add them.
    var IgnoreEntitiesAndDescendants<public><native>: []entity = external {}

    @editable
    # Global-space offset from the target to the line trace's end.
    var SafeLocationOffset<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # A value interpolator that uses a spring-mass system to converge towards the
  # target value.
  fort_critical_damper_camera_value_interpolation_settings<public><native> := class<concrete>(
    fort_camera_value_interpolation_settings
  ) {
    # The damping factor of the spring-mass system.
    DampingFactor<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Camera modifier that frames a target by moving along a sideways rail
  # (left/right relative to the camera transform) and optionally also up
  # and down.
  fort_dolly_framing_camera_modifier<public><native> := class<concrete>(fort_base_framing_camera_modifier) {
    @editable
    # Whether the dolly can move horizontally.
    CanMoveHorizontally<public><native>: logic = external {}

    @editable
    # Whether the dolly can move vertically.
    CanMoveVertically<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Double infinite impulse response filter interpolator.
  fort_double_infinite_impulse_response_camera_value_interpolation_settings<public> := class<concrete>(
    fort_camera_value_interpolation_settings
  ) {}

  @available { MinUploadedAtFNVersion := 4400 }
  @experimental
  # Camera modifier that sets the camera's horizontal field of view, by changing
  # the lens focal length to match the camera's sensor. Orthographic cameras are
  # left unchanged.
  fort_field_of_view_camera_modifier<public><native> := class<concrete>(camera_modifier) {
    @experimental
    @editable
    # Horizontal field of view in radians, specified for an aspect ratio of
    # 16:9, the same as perspective_camera_component's FieldOfView. Clamped
    # between 1 and 179 degrees.
    var FieldOfView<public><native>: float = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Infinite impulse response filter interpolator.
  fort_infinite_impulse_response_camera_value_interpolation_settings<public> := class<concrete>(
    fort_camera_value_interpolation_settings
  ) {}

  @available { MinUploadedAtFNVersion := 4300 }
  # Camera modifier that offsets the camera in the specified space.
  fort_offset_camera_modifier<public><native> := class<concrete>(camera_modifier) {
    @editable
    # The space in which to apply the offset.
    OffsetSpace<public><native>: fort_camera_offset_space = external {}

    @editable
    # The rotation offset to apply to the camera.
    var RotationOffset<public><native>: (/Verse.org/SpatialMath:)rotation = external {}

    @editable
    # The translation offset to apply to the camera.
    var TranslationOffset<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Camera modifier that frames a target by rotating in place.
  fort_panning_framing_camera_modifier<public><native> := class<concrete>(fort_base_framing_camera_modifier) {
    @editable
    # Whether the camera can rotate vertically (pitch).
    CanPitch<public><native>: logic = external {}

    @editable
    # Whether the camera can rotate laterally (yaw).
    CanYaw<public><native>: logic = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # A simple value interpolator that immediately "pops" to the target value.
  fort_pop_value_camera_value_interpolation_settings<public><native> := class<concrete>(
    fort_camera_value_interpolation_settings
  ) {}

  @available { MinUploadedAtFNVersion := 4300 }
  # Camera modifier that sets the camera's rotation, replacing whatever the
  # camera state arrived with rather than offsetting it. The rotation is always
  # in global-space.
  fort_set_rotation_camera_modifier<public><native> := class<concrete>(camera_modifier) {
    @editable
    # The global-space rotation to set on the camera.
    var Rotation<public><native>: (/Verse.org/SpatialMath:)rotation = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # Camera modifier that sets the camera's translation, replacing whatever the
  # camera state arrived with rather than offsetting it. The translation is
  # always in global-space.
  fort_set_translation_camera_modifier<public><native> := class<concrete>(camera_modifier) {
    @editable
    # The global-space translation to set on the camera.
    var Translation<public><native>: (/Verse.org/SpatialMath:)vector3 = external {}
  }

  @available { MinUploadedAtFNVersion := 4300 }
  # A target entity paired with the weight it contributes to a
  # framing calculation.
  fort_weighted_target_entity<public><native> := struct<concrete> {
    @editable
    Entity<public><native>: entity = external {}

    @editable
    Weight<public><native>: float = external {}
  }
}

StarWars<public> := module {
  # Represents an item that gives its holder the Force Awareness power.
  force_power_awareness_component<public><native> := class<epic_internal>(force_power_item_component, has_merge_rules) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    var Cooldown<public>: float = external {}

    var Duration<public>: float = external {}
  }

  # Represents an item that gives its holder the Force Distraction power.
  force_power_distraction_component<public><native> := class<epic_internal>(
    force_power_item_component,
    has_merge_rules
  ) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    var Duration<public>: float = external {}

    var Health<public>: float = external {}
  }

  # Represents an item that gives its holder the Force Heal power.
  force_power_heal_component<public><native> := class<epic_internal>(force_power_item_component, has_merge_rules) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    var Cooldown<public>: float = external {}

    var DrainRate<public>: float = external {}

    var HealStrength<public>: float = external {}

    var RechargeDelay<public>: float = external {}

    var RechargeRate<public>: float = external {}
  }

  using { /UnrealEngine.com/Itemization }
  using { /Verse.org/Colors }
  using { /Verse.org/SceneGraph }
  # Verse path: /Fortnite.com/StarWars
  force_power_item_component<public><native> := class<epic_internal><abstract>(item_component) {}

  # Represents an item that gives its holder the Force Lightning power.
  force_power_lightning_component<public><native> := class<epic_internal>(force_power_item_component, has_merge_rules) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    var BuildingDamage<public>: float = external {}

    var Cooldown<public>: float = external {}

    var Damage<public>: float = external {}

    var Duration<public>: float = external {}
  }

  # Represents an item that gives its holder the Force Pull power.
  force_power_pull_component<public><native> := class<epic_internal>(force_power_item_component, has_merge_rules) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    var Cooldown<public>: float = external {}
  }

  # Represents an item that gives its holder the Force Push power.
  force_power_push_component<public><native> := class<epic_internal>(force_power_item_component, has_merge_rules) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    var Cooldown<public>: float = external {}

    var PushForce<public>: float = external {}
  }

  # Represents an item that gives its holder the Force Saber Throw power.
  force_power_saber_throw_component<public><native> := class<epic_internal>(
    force_power_item_component,
    has_merge_rules
  ) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    var BuildingDamage<public>: float = external {}

    var Cooldown<public>: float = external {}

    var Damage<public>: float = external {}
  }

  # Represents an item that gives its holder the Force Shield power.
  force_power_shield_component<public><native> := class<epic_internal>(force_power_item_component, has_merge_rules) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    var Cooldown<public>: float = external {}

    var DrainRate<public>: float = external {}

    var Energy<public>: float = external {}

    var KnockbackForce<public>: float = external {}

    var RechargeDelay<public>: float = external {}

    var RechargeRate<public>: float = external {}
  }

  # Represents an item that gives its holder the Force Throw power.
  force_power_throw_component<public><native> := class<epic_internal>(force_power_item_component, has_merge_rules) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    var BuildingDamage<public>: float = external {}

    var Cooldown<public>: float = external {}

    var Damage<public>: float = external {}
  }

  # Represents an item that gives its holder the Force Training power (Jump
  # and Sprint).
  force_power_training_component<public><native> := class<epic_internal>(force_power_item_component, has_merge_rules) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    var JumpStaminaCost<public>: float = external {}

    var StaminaCost<public>: float = external {}
  }

  # Represents an item that gives its holder the Force Mind Trick power.
  force_power_trick_component<public><native> := class<epic_internal>(force_power_item_component, has_merge_rules) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}

    var Cooldown<public>: float = external {}

    var Duration<public>: float = external {}
  }

  kyber_crystal_blue_component<public> := class(kyber_crystal_component) {}

  kyber_crystal_component<public><native> := class<internal><final_super><abstract>(component) {
    var ArcIntensity<public>: float = external {}

    var Stability<public>: float = external {}

    var<private> Color<public>: color = external {}

    var<private> EmissiveIntensity<public>: float = external {}
  }

  kyber_crystal_green_component<public> := class(kyber_crystal_component) {}

  kyber_crystal_orange_component<public> := class(kyber_crystal_component) {}

  kyber_crystal_purple_component<public> := class(kyber_crystal_component) {}

  kyber_crystal_red_component<public> := class(kyber_crystal_component) {}

  kyber_crystal_red_damaged_component<public> := class(kyber_crystal_red_component) {}

  kyber_crystal_red_unstable_component<public> := class(kyber_crystal_red_component) {}

  kyber_crystal_white_component<public> := class(kyber_crystal_component) {}

  kyber_crystal_yellow_component<public> := class(kyber_crystal_component) {}

  lightsaber_item_component<public><native> := class<epic_internal><abstract>(item_component) {}

  lightsaber_item_crossguard<public><native> := class<epic_internal><abstract>(
    lightsaber_item_component,
    has_merge_rules
  ) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}
  }

  lightsaber_item_jedi_padawan_a<public> := class<epic_internal><final>(lightsaber_item_single) {}

  lightsaber_item_jedi_padawan_b<public> := class<epic_internal><final>(lightsaber_item_single) {}

  lightsaber_item_jedi_training<public> := class<epic_internal><final>(lightsaber_item_single) {}

  lightsaber_item_kenobi<public> := class<epic_internal><final>(lightsaber_item_single) {}

  lightsaber_item_ren<public> := class<epic_internal><final>(lightsaber_item_crossguard) {}

  lightsaber_item_rey<public> := class<epic_internal><final>(lightsaber_item_single) {}

  lightsaber_item_single<public><native> := class<epic_internal><abstract>(lightsaber_item_component, has_merge_rules) {
    AllowMergeInto<override>(TargetEntity: entity)<decides><reads>: void = external {}
  }

  lightsaber_item_sith_apprentice<public> := class<epic_internal><final>(lightsaber_item_single) {}

  lightsaber_item_skywalker<public> := class<epic_internal><final>(lightsaber_item_single) {}

  lightsaber_item_vader<public> := class<epic_internal><final>(lightsaber_item_single) {}

  lightsaber_item_windu<public> := class<epic_internal><final>(lightsaber_item_single) {}
}

# Module import path: /Fortnite.com/Teams
Teams<public> := module {
  # Collection used to manage `team`s and `agent`s on those teams.
  # Use `fort_playspace.GetTeamCollection()` to get the `team_collection` for
  # the active experience.
  fort_team_collection<public><native> := interface<epic_internal> {
    # Adds `InAgent` to `InTeam`.
    # Fails if `InTeam` is not part of the `fort_team_collection`.
    AddToTeam<public>(InAgent: agent, InTeam: team)<transacts><decides>: void

    # Returns an array of all `agent`s on `InTeam`.
    # Fails if `InTeam` is not part of the `fort_team_collection`.
    GetAgents<public>(InTeam: team)<transacts><decides>: []agent

    # Get the `team` that `InAgent` is on.
    # Fails if `InAgent` is not on a team in this `fort_team_collection`.
    GetTeam<public>(InAgent: agent)<transacts><decides>: team

    # Returns the `team_attitude` between `Agent1` and `Agent2`.
    # Fails if:
    #  * `Agent1` is not on a team in this `fort_team_collection`.
    #  * `Agent2` is not on a team in this `fort_team_collection`.
    GetTeamAttitude<public>(Agent1: agent, Agent2: agent)<transacts><decides>: team_attitude

    # Returns the `team_attitude` between `Team1` and `Team2`.
    # Fails if:
    #  * `Team1` is not in this `fort_team_collection`.
    #  * `Team2` is not in this `fort_team_collection`.
    GetTeamAttitude<public>(Team1: team, Team2: team)<transacts><decides>: team_attitude

    # Returns an array of all the `team`s known to this `fort_team_collection`
    GetTeams<public>()<transacts>: []team

    # Succeeds if `InAgent` is on `InTeam`.
    # Fails if:
    #  * `InAgent` is not on `InTeam`.
    #  * `InTeam` is not part of the `fort_team_collection`.
    IsOnTeam<public>(InAgent: agent, InTeam: team)<transacts><decides>: void
  }

  using { /Verse.org/Simulation }
  # A generic set of team attitudes. Use this enum to model relationship
  # behavior between your experience's agents/teams.
  team_attitude<public><native> := enum {
    # Agents/teams are friends. In Fortnite games
    # two `agent`s on the same `team` are `friendly`.
    Friendly

    # Agents/teams are hostile. In fortnite games two
    # `agent`s on opposing `team`s are `hostile`.
    Hostile

    # Agents/teams are neutral. In Fortnite games items and AI not belonging to
    # a `friendly` or `hostile` team are `neutral`.
    Neutral
  }
}

UI<public> := module {
  @deprecated { Message := "Use `fort_playspace.GetHUDController().HideElements()` instead." }
  # Deprecated. This function affects all players. Please
  # use `fort_playspace.GetHUDController().HideElements()`.
  # Hides a set of HUD elements.
  (PlayerUI: player_ui).HideHUDElements<public><native>(HUDElements: []hud_element_identifier): void

  @deprecated { Message := "Use `fort_playspace.GetHUDController().ResetElementVisibility()` instead." }
  # Deprecated. This function affects all players. Please
  # use `fort_playspace.GetHUDController().ResetElementVisibility()`.
  # Resets the visibility for a set of HUD elements.
  (PlayerUI: player_ui).ResetHUDElementVisibility<public><native>(HUDElements: []hud_element_identifier): void

  @deprecated { Message := "Use `fort_playspace.GetHUDController().ShowElements()` instead." }
  # Deprecated. This function affects all players. Please
  # use `fort_playspace.GetHUDController().ShowElements()`.
  # Shows a set of HUD elements.
  (PlayerUI: player_ui).ShowHUDElements<public><native>(HUDElements: []hud_element_identifier): void

  # Get the `fort_hud_controller` for the current `fort_playspace`.
  (Playspace: fort_playspace).GetHUDController<public><native>(): fort_hud_controller

  using { /Verse.org/Native }
  # Verse path: /Fortnite.com/UI
  @available { MinUploadedAtFNVersion := 4400 }
  # Module import path: /Fortnite.com/UI/Map
  Map<public> := module {
    @available { MinUploadedAtFNVersion := 4400 }
    # Adds a `map_layer` to the simulation entity. Registered layers are dropped
    # when the round ends, add them again for the next round. Returns an error
    # if the layer is already registered or the entity is not in a world.
    (Entity: entity).AddMapLayer<public><native>(
      Layer: map_layer(has_map_member_info)
    ): result(void, add_map_layer_error)

    @available { MinUploadedAtFNVersion := 4400 }
    # Returns the registered map layers on the simulation entity. They are the
    # live layers, only the concrete `member_info` is erased.
    (Entity: entity).GetMapLayers<public><native>()<reads>: []map_layer(has_map_member_info)

    @available { MinUploadedAtFNVersion := 4400 }
    # Removes a `map_layer` from the simulation entity. Returns an error if the
    # layer is not registered.
    (Entity: entity).RemoveMapLayer<public><native>(
      Layer: map_layer(has_map_member_info)
    ): result(void, remove_map_layer_error)

    @available { MinUploadedAtFNVersion := 4400 }
    # Error returned when a layer cannot be added.
    add_map_layer_error<public> := class<computes> {}

    using { /Verse.org/AgentGroup }
    using { /Verse.org/Assets }
    using { /Verse.org/Native }
    using { /Verse.org/SceneGraph }
    using { /Verse.org/Simulation }
    using { /Verse.org/SpatialMath }
    @available { MinUploadedAtFNVersion := 4400 }
    # Per member settings for a `map_layer`.
    has_map_member_info<public><native> := interface(member_info_interface) {
      @available { MinUploadedAtFNVersion := 4400 }
      # Appearance for this member instead of the layer appearance. Unset uses
      # the layer appearance. An appearance with a `NaN`, `Inf` or `-Inf` value,
      # or with a zoom factor that is not greater than `0.0`, is ignored, the
      # member gets the layer appearance.
      Appearance<public>: ?map_appearance = external {}
    }

    @available { MinUploadedAtFNVersion := 4400 }
    # Complete appearance of the map. The winning layer supplies all of it.
    map_appearance<public><native> := struct<concrete><computes> {
      @available { MinUploadedAtFNVersion := 4400 }
      # Material masking the map image. Unset applies no mask. The live capture
      # ignores it.
      MaskedMaterial<public><native>: ?material = external {}

      @available { MinUploadedAtFNVersion := 4400 }
      # Opacity of the map. The valid range is between `0.0` and `1.0`, other
      # values are clamped. An appearance with a `NaN`, `Inf` or `-Inf` opacity
      # is ignored when set on a layer.
      Opacity<public><native>: float = external {}

      @available { MinUploadedAtFNVersion := 4400 }
      # Whether the minimap rotates with the player.
      RotationMode<public><native>: map_rotation_mode = external {}

      @available { MinUploadedAtFNVersion := 4400 }
      # Shape of the minimap panel.
      Shape<public><native>: map_shape = external {}

      @available { MinUploadedAtFNVersion := 4400 }
      # Whether the game info panel on the full screen map is shown.
      ShowInfoPanel<public><native>: logic = external {}

      @available { MinUploadedAtFNVersion := 4400 }
      # Opacity of the map while the character is moving. The valid range is
      # between `0.0` and `1.0`, other values are clamped. An appearance with a
      # `NaN`, `Inf` or `-Inf` walking opacity is ignored when set on a layer.
      # Unset keeps the default opacity.
      WalkingOpacity<public><native>: ?float = external {}

      @available { MinUploadedAtFNVersion := 4400 }
      # How zoomed in the minimap is.
      Zoom<public><native>: map_zoom = external {}
    }

    @available { MinUploadedAtFNVersion := 4400 }
    # Map image rendered live from the world.
    map_capture_source<public><native> := class<final>(map_source) {}

    @available { MinUploadedAtFNVersion := 4400 }
    # A map shown to the members of a group in place of the island map: what it
    # shows - `View`, how it looks - `Appearance` and its rank - `Priority`.
    # Layers do not stack. Each agent sees one layer, the enabled one with the
    # highest `Priority` whose group holds them.
    map_layer<public><native>(member_info: subtype(has_map_member_info)) := class<final><unique>(enableable) {
      # Stops this layer applying without unregistering it.
      Disable<override><native>(): void

      # Allows this layer to apply.
      Enable<override><native>(): void

      @available { MinUploadedAtFNVersion := 4400 }
      # Who sees this map.
      Group<public>: agent_group_interface(member_info)

      @available { MinUploadedAtFNVersion := 4400 }
      # Succeeds when this layer supplies the map the agent sees. Fails if
      # another source or the island map does.
      IsActiveFor<public><native>(Agent: agent)<decides><reads>: void

      # Succeeds if this layer is enabled. Fails if it is disabled.
      IsEnabled<override><native>()<transacts><decides>: void

      (/Fortnite.com/UI/Map/map_layer:)UI_Map_map_layer_Variance<private>(): tuple(member_info) = external {}

      @available { MinUploadedAtFNVersion := 4400 }
      # Appearance for the whole group. Setting an appearance with a `NaN`,
      # `Inf` or `-Inf` opacity, walking opacity or zoom factor, or with a zoom
      # factor that is zero or negative, is ignored.
      var Appearance<public>: map_appearance = external {}

      @available { MinUploadedAtFNVersion := 4400 }
      # Highest priority wins. Between equal priorities the source that most
      # recently became active for the agent wins: registered, enabled or
      # holding the agent later. Map Controller devices take part in the same
      # ordering. Setting it to `NaN`, `Inf` or `-Inf` is ignored.
      var Priority<public>: float = external {}

      @available { MinUploadedAtFNVersion := 4400 }
      # The image and the area it covers. Every layer supplies one. Setting a
      # view with a `NaN`, `Inf` or `-Inf` center component, or with a width
      # that is `NaN`, `Inf`, `-Inf`, zero or negative, is ignored.
      var View<public>: map_source = external {}
    }

    @available { MinUploadedAtFNVersion := 4400 }
    # Map image taken from a material.
    map_material_source<public><native> := class<final>(map_source) {
      @available { MinUploadedAtFNVersion := 4400 }
      # Material to show as the map.
      Material<public><native>: material
    }

    @available { MinUploadedAtFNVersion := 4400 }
    @import_as("/*.Emap_rotation_mode")
    # Whether the minimap rotates with the player.
    map_rotation_mode<public><native> := enum<open> {
      # Leaves the rotation to the player setting.
      Default

      # The minimap keeps a fixed orientation.
      Off

      # The minimap rotates to match the player's facing direction.
      On
    }

    @available { MinUploadedAtFNVersion := 4400 }
    @import_as("/*.Emap_shape")
    # Shape of the minimap panel.
    map_shape<public><native> := enum<open> {
      # Circular panel.
      Circular

      # Leaves the shape to the player setting.
      Default

      # Square panel.
      Square
    }

    @available { MinUploadedAtFNVersion := 4400 }
    # Base for the places a map image can come from, and the area it covers.
    map_source<public><native> := class<epic_internal><abstract> {
      @available { MinUploadedAtFNVersion := 4400 }
      # Center of the area in world space. A view with a `NaN`, `Inf` or `-Inf`
      # component in its center is ignored when set on a layer.
      Center<public><native>: (/Verse.org/SpatialMath:)vector3

      @available { MinUploadedAtFNVersion := 4400 }
      # Length and width (in centimeters) of the square area the map covers.
      # Must be greater than `0.0`. A view with a `NaN`, `Inf`, `-Inf`, zero or
      # negative width is ignored when set on a layer.
      Width<public><native>: float = external {}
    }

    @available { MinUploadedAtFNVersion := 4400 }
    # Map image taken from a texture.
    map_texture_source<public><native> := class<final>(map_source) {
      @available { MinUploadedAtFNVersion := 4400 }
      # Texture to show as the map.
      Image<public><native>: texture
    }

    @available { MinUploadedAtFNVersion := 4400 }
    # Base for the ways of expressing zoom.
    map_zoom<public><native> := class<epic_internal><abstract><computes> {}

    @available { MinUploadedAtFNVersion := 4400 }
    # Zoom by an explicit multiplier. A larger number means a higher level
    # of zoom.
    map_zoom_fixed<public><native> := class<final><concrete><computes>(map_zoom) {
      @available { MinUploadedAtFNVersion := 4400 }
      # Zoom multiplier. Must be greater than `0.0`. An appearance with a `NaN`,
      # `Inf`, `-Inf`, zero or negative factor is ignored when set on a layer.
      Factor<public><native>: float = external {}
    }

    @available { MinUploadedAtFNVersion := 4400 }
    # Zoom so the entire map fits the minimap panel.
    map_zoom_full_frame<public><native> := class<final><concrete><computes>(map_zoom) {}

    @available { MinUploadedAtFNVersion := 4400 }
    # Error returned when a layer cannot be removed.
    remove_map_layer_error<public> := class<computes> {}
  }

  # Text button with big and loud styling applied.
  button_loud<public><native> := class<final>(text_button_base) {}

  # Text button with quiet styling applied.
  button_quiet<public><native> := class<final>(text_button_base) {}

  # Text button with normal styling applied.
  button_regular<public><native> := class<final>(text_button_base) {}

  creative_hud_identifier_all<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_build_menu<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_crafting_resources<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_elimination_counter<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_equipped_item<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_experience_level<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_experience_supercharged<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_experience_ui<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_health<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_health_numbers<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_hud_info<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_interaction_prompts<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_map_prompts<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_mimimap<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_minimap<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_pickup_stream<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_player_count<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_player_inventory<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_round_info<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_round_timer<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_shield_numbers<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_shields<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_shileds<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_storm_notifications<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_storm_timer<public> := class<final>(hud_element_identifier) {}

  creative_hud_identifier_team_info<public> := class<final>(hud_element_identifier) {}

  # A HUD controller that allows for showing and hiding of HUD elements.
  fort_hud_controller<public><native> := interface<epic_internal> {
    # Hides a set of HUD elements for every player. Note: This can be overridden
    # by rules set by 'ForPlayer' functions since player specific rules are
    # prioritized over general rules.
    HideElements<public>(HUDElements: []hud_element_identifier): void

    # Hides a set of HUD elements for a single player. Note: This overrides
    # general rules set by non-player functions for the given elements. Call
    # 'ResetElementsForPlayer' in order to return the player to general behavior
    HideElementsForPlayer<public>(Player: player, HUDElements: []hud_element_identifier): void

    # Resets the visibility for a set of HUD elements for every player. Note:
    # This will not clear player specific rules set by the 'ForPlayer' functions
    # which can only be reset by calling 'ResetElementsForPlayer'.
    ResetElementVisibility<public>(HUDElements: []hud_element_identifier): void

    # Resets the player-specific visibility rules of a set of HUD elements for a
    # single player. Note: This will not reset rules that have been set by means
    # other than the 'PerPlayer' functions.
    ResetElementsForPlayer<public>(Player: player, HUDElements: []hud_element_identifier): void

    # Shows a set of HUD elements for every player. Note: This can be overridden
    # by rules set by 'ForPlayer' functions since player specific rules are
    # prioritized over general rules.
    ShowElements<public>(HUDElements: []hud_element_identifier): void

    # Shows a set of HUD elements for a single player. Note: This overrides
    # general rules set by non-player functions for the given elements. Call
    # 'ResetElementsForPlayer' in order to return the player to general behavior
    ShowElementsForPlayer<public>(Player: player, HUDElements: []hud_element_identifier): void
  }

  # Used to identify a HUD element.
  hud_element_identifier<public><native> := class<epic_internal><abstract> {}

  hud_identifier_visual_sound_effect_all<public> := class<final>(hud_element_identifier) {}

  hud_identifier_visual_sound_effect_healing<public> := class<final>(hud_element_identifier) {}

  hud_identifier_visual_sound_effect_loot<public> := class<final>(hud_element_identifier) {}

  hud_identifier_visual_sound_effect_movement<public> := class<final>(hud_element_identifier) {}

  hud_identifier_visual_sound_effect_vehicle<public> := class<final>(hud_element_identifier) {}

  hud_identifier_visual_sound_effect_weapons<public> := class<final>(hud_element_identifier) {}

  hud_identifier_world_resource_gold_currency<public> := class<final>(hud_element_identifier) {}

  hud_identifier_world_resource_ingredient<public> := class<final>(hud_element_identifier) {}

  hud_identifier_world_resource_metal<public> := class<final>(hud_element_identifier) {}

  hud_identifier_world_resource_permanite<public> := class<final>(hud_element_identifier) {}

  hud_identifier_world_resource_stone<public> := class<final>(hud_element_identifier) {}

  hud_identifier_world_resource_wood<public> := class<final>(hud_element_identifier) {}

  player_hud_identifier_all<public> := class<final>(hud_element_identifier) {}

  # Slider with a text value. Displays a slider, its progress bar and value.
  slider_regular<public><native> := class<final>(widget) {
    # The maximum value that the slider can haver. Used only during
    # initialization of the widget and not modified by SetMaxValue.
    DefaultMaxValue<public><native>: float = external {}

    # The minimum value that the slider can haver. Used only during
    # initialization of the widget and not modified by SetMinValue.
    DefaultMinValue<public><native>: float = external {}

    # The amount to adjust the value by, when using a controller or keyboard.
    # Used only during initialization of the widget and not modified
    # by SetStepSize.
    DefaultStepSize<public><native>: float = external {}

    # The value to display to the user. Used only during initialization of the
    # widget and not modified by SetValue.
    DefaultValue<public><native>: float = external {}

    # Gets the maximum value of the slider.
    GetMaxValue<public><native>(): float

    # Gets the minimum value of the slider.
    GetMinValue<public><native>(): float

    # Gets the amount to adjust the value by.
    GetStepSize<public><native>(): float

    # Gets the value of the slider.
    GetValue<public><native>(): float

    # Subscribable event that fires when the value of the slider has changed.
    OnValueChanged<public>(): listenable(widget_message) = external {}

    # Sets the maximum value of the slider, will enforce that the sliders
    # maximum value is always larger than or equal to the minimum value.
    SetMaxValue<public><native>(InMaxValue: float): void

    # Sets the minimum value of the slider, will enforce that the sliders
    # maximum value is always larger than or equal to the minimum value.
    SetMinValue<public><native>(InMinValue: float): void

    # Sets the amount to adjust the value by, when using a controller
    # or keyboard.
    SetStepSize<public><native>(InValue: float): void

    # Sets the value of the slider, will clamp the value to be within the
    # sliders minimum and maximum value.
    SetValue<public><native>(InValue: float): void
  }

  # Text block widget. Displays text to the user.
  text_block<public><native> := class<final>(text_base) {
    # The color of the shadow. Used only during initialization of the widget and
    # not modified by SetShadowColor.
    DefaultShadowColor<public><native>: color = external {}

    # The direction the shadow is cast. Used only during initialization of the
    # widget and not modified by SetShadowOffset.
    DefaultShadowOffset<public><native>: ?(/UnrealEngine.com/Temporary/UI:)vector2 = external {}

    # The opacity of the shadow. Used only during initialization of the widget
    # and not modified by SetShadowOpacity.
    DefaultShadowOpacity<public><native>: type { _X: float where 0.000000 <= _X, _X <= 1.000000 } = external {}

    # Gets the color of the shadow.
    GetShadowColor<public><native>(): color

    # Gets the direction the shadow is cast.
    GetShadowOffset<public><native>(): ?(/UnrealEngine.com/Temporary/UI:)vector2

    # Gets the opacity of the shadow.
    GetShadowOpacity<public><native>(): type { _X: float where 0.000000 <= _X, _X <= 1.000000 }

    # Sets the color of the shadow.
    SetShadowColor<public><native>(InColor: color): void

    # Sets the direction the shadow is cast.
    SetShadowOffset<public><native>(InShadowOffset: ?(/UnrealEngine.com/Temporary/UI:)vector2): void

    # Sets the opacity of the shadow.
    SetShadowOpacity<public><native>(InOpacity: type { _X: float where 0.000000 <= _X, _X <= 1.000000 }): void
  }

  using { /Fortnite.com/Playspaces }
  using { /UnrealEngine.com/Temporary/UI }
  using { /Verse.org/Assets }
  using { /Verse.org/Colors }
  using { /Verse.org/Simulation }
  # Button with text message common base class. Displays a button with a custom
  # message string.
  text_button_base<public><native> := class<epic_internal><abstract>(widget) {
    # The text to display to the user. Used only during initialization of the
    # widget and not modified by SetText.
    DefaultText<public><localizes><native>: message = external {}

    # Gets the text currently in the widget.
    GetText<public><native>(): string

    # Subscribable event that fires when the button is clicked.
    OnClick<public>(): listenable(widget_message) = external {}

    # Sets the text displayed in the widget.
    SetText<public><native>(InText: message): void

    # The UI input action that will trigger the Click event of this button.
    var TriggeringInputAction<public>: ?input_action(logic) = external {}
  }
}

# Module import path: /Fortnite.com/Vehicles
Vehicles<public> := module {
  using { /Fortnite.com/Characters }
  using { /Fortnite.com/Game }
  using { /UnrealEngine.com/Temporary/SpatialMath }
  using { /Verse.org/Native }
  using { /Verse.org/Simulation }
  using { /Verse.org/SpatialMath }
  # Returns the `fort_vehicle` for `InCharacter`.
  # Fails if `InCharacter` is not associated with a `fort_vehicle`.
  (InCharacter: fort_character).GetVehicle<public><native>()<transacts><decides>: fort_vehicle

  # Main API implemented by Fortnite vehicles.
  fort_vehicle<public><native> := interface<epic_internal><unique>(
    positional,
    healthful,
    damageable,
    game_action_causer,
    showable
  ) {
    # Attempts to add the agent to the `fort_vehicle`. If there are no empty
    # seats, or the agent cannot otherwise be placed in the vehicle, the
    # operation fails.
    AddAgent<public>(InAgent: agent)<transacts><decides>: void

    # Returns an array with all the current drivers of the vehicle, which is
    # usually a single agent.
    GetDrivers<public>()<reads>: []agent

    # Returns the maximum fuel capacity of the vehicle. If the vehicle uses
    # fuel, this value will be between 1.0 and Inf. Otherwise, this value will
    # be -1.0.
    GetFuelCapacity<public>()<transacts>: float

    # Returns the fuel state of the vehicle. If the vehicle uses fuel, this
    # value will be between 0.0 and `GetFuelCapacity`. Otherwise, this value
    # will be -1.0.
    GetFuelRemaining<public>()<transacts>: float

    # Returns an array with all `agent` currently occupying the vehicle.
    GetOccupants<public>()<reads>: []agent

    @deprecated { Message := "Use `GetOccupants` instead. To convert to `fort_character`, use `for (Agent : Vehicle.GetOccupants(), Character := Agent.GetFortCharacter[])\{ Character \}`." }
    GetPassengers<public>()<transacts>: []fort_character = external {}

    # Returns an array of all `fort_vehicle_seat`s in the `fort_vehicle`.
    GetSeats<public>()<reads>: []fort_vehicle_seat

    # Succeeds if this `fort_vehicle` is standing in air.
    IsInAir<public>()<transacts><decides>: void

    # Succeeds if this `fort_vehicle` is standing in water.
    IsInWater<public>()<transacts><decides>: void

    # Succeeds if this `fort_vehicle` is standing on ground.
    IsOnGround<public>()<transacts><decides>: void

    # Removes the specified agent from the vehicle. Fails if the agent is not in
    # the vehicle.
    RemoveAgent<public>(InAgent: agent)<transacts><decides>: void

    # Removes all occupying agents from the vehicle.
    RemoveAll<public>()<transacts>: void

    # Sets remaining amount of fuel. Clamped between 0.0 and max fuel capacity.
    SetFuelRemaining<public>(Amount: float)<transacts>: void

    # Sets amount of fuel used per second while boosting.
    SetFuelUsageBoosting<public>(Value: float)<transacts>: void

    # Sets amount of fuel used per second while driving.
    SetFuelUsageDriving<public>(Value: float)<transacts>: void

    # Sets amount of fuel used per second while idle.
    SetFuelUsageIdle<public>(Value: float)<transacts>: void

    # Teleports the `fort_vehicle` to the specified `Position` and `Rotation`.
    TeleportTo<public>(
      Position: (/UnrealEngine.com/Temporary/SpatialMath:)vector3,
      Rotation: (/UnrealEngine.com/Temporary/SpatialMath:)rotation
    )<transacts><decides>: void

    @available { MinUploadedAtFNVersion := 4400 }
    # Teleports the `fort_vehicle` to the specified `Position` and `Rotation`.
    TeleportTo<public>(
      Position: (/Verse.org/SpatialMath:)vector3,
      Rotation: (/Verse.org/SpatialMath:)rotation
    )<transacts><decides>: void

    # The maximum boost capacity of the vehicle. If the vehicle uses boost, this
    # value will be between 1.0 and Inf. Otherwise, this value will be false.
    var<private> BoostCapacity<public>: ?float

    # The boost state of the vehicle. If the vehicle uses boost, this value will
    # be between 0.0 and `BoostCapacity`. Otherwise, this value will be false.
    var<private> BoostRemaining<public>: ?float

    # Amount of fuel used per second while boosting.
    var<private> FuelUsageBoosting<public>: float

    # Amount of fuel used per second while driving.
    var<private> FuelUsageDriving<public>: float

    # Amount of fuel used per second while idle.
    var<private> FuelUsageIdle<public>: float

    # The current speed of the vehicle in m/s.
    var<private> Speed<public>: float
  }

  # Represents a seat in a `fort_vehicle`.
  fort_vehicle_seat<public><native> := class<epic_internal><unique> {
    # Succeeds if this is a driver seat.
    IsDriverSeat<public><native>()<decides><reads>: void

    # Attempts to seat `Agent` into this seat. Fails if the seat is occupied or
    # the agent cannot be seated. Setting the occupant to `false` will remove
    # any seated agent.
    SetOccupant<public><native>(Value: ?agent)<transacts><decides>: void

    # The `agent` currently occupying this seat, if any.
    var<private> Occupant<public>: ?agent

    # The `fort_vehicle` this seat belongs to.
    var<private> Vehicle<public>: fort_vehicle
  }
}

@available { MinUploadedAtFNVersion := 4000 }
# Module import path: /Fortnite.com/Weapons
Weapons<public> := module {
  using { /Verse.org/SceneGraph }
  AccelerantDrumGun_BR_CH7S4_Exotic<public> := class<concrete>(entity) {}

  AnvilRocketLauncher_BR_CH3S2_Epic<public> := class<concrete>(entity) {}

  AnvilRocketLauncher_BR_CH3S2_Legendary<public> := class<concrete>(entity) {}

  AnvilRocketLauncher_BR_CH3S2_Rare<public> := class<concrete>(entity) {}

  ArcLightningGun_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  ArcLightningGun_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  AresModularWarforgedAssaultRifle_BR_CH5S2_Mythic<public> := class<concrete>(entity) {}

  AscendedMyst_BR_CH6S3_Legendary<public> := class<concrete>(entity) {}

  AssaultRifle_BR_CH4S1_Common<public> := class<concrete>(entity) {}

  AssaultRifle_BR_CH4S1_Epic<public> := class<concrete>(entity) {}

  AssaultRifle_BR_CH4S1_Legendary<public> := class<concrete>(entity) {}

  AssaultRifle_BR_CH4S1_Rare<public> := class<concrete>(entity) {}

  AssaultRifle_BR_CH4S1_Uncommon<public> := class<concrete>(entity) {}

  AssaultRifle_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  AssaultRifle_BR_PreSeason_Epic<public> := class<concrete>(entity) {}

  AssaultRifle_BR_PreSeason_Legendary<public> := class<concrete>(entity) {}

  AssaultRifle_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  AssaultRifle_BR_PreSeason_Uncommon<public> := class<concrete>(entity) {}

  AutoShotgun_BR_CH3S1_Common<public> := class<concrete>(entity) {}

  AutoShotgun_BR_CH3S1_Epic<public> := class<concrete>(entity) {}

  AutoShotgun_BR_CH3S1_Legendary<public> := class<concrete>(entity) {}

  AutoShotgun_BR_CH3S1_Mythic<public> := class<concrete>(entity) {}

  AutoShotgun_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  AutoShotgun_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  AutomaticSniperRifle_BR_CH1SX_Epic<public> := class<concrete>(entity) {}

  AutomaticSniperRifle_BR_CH1SX_Legendary<public> := class<concrete>(entity) {}

  AutomaticSniperRifle_BR_CH1SX_Rare<public> := class<concrete>(entity) {}

  AutomaticSniperRifle_BR_CH2S5_Uncommon<public> := class<concrete>(entity) {}

  BallisticShield_BR_CH5S1_Epic<public> := class<concrete>(entity) {}

  BalloonPopperAssaultRifle_BR_CH7S4_Exotic<public> := class<concrete>(entity) {}

  BankShotPistol_BR_CH7S3_Epic<public> := class<concrete>(entity) {}

  BankShotPistol_BR_CH7S3_Legendary<public> := class<concrete>(entity) {}

  BankShotPistol_BR_CH7S3_Mythic<public> := class<concrete>(entity) {}

  BankShotPistol_BR_CH7S3_Rare<public> := class<concrete>(entity) {}

  BankShotPistol_BR_CH7S3_Uncommon<public> := class<concrete>(entity) {}

  BaronsDoubleDownPistol_BR_CH6S2_Mythic<public> := class<concrete>(entity) {}

  BasicHammer_Creative_V1_Common<public> := class<concrete>(entity) {}

  BasicSword_Creative_V1_Common<public> := class<concrete>(entity) {}

  BassBoost_BR_CH6S3_Epic<public> := class<concrete>(entity) {}

  BassBoost_BR_CH6S3_Mythic<public> := class<concrete>(entity) {}

  BassBoost_BR_CH6S3_Rare<public> := class<concrete>(entity) {}

  BigfootsFlexSMG_BR_CH7S1_Mythic<public> := class<concrete>(entity) {}

  BoltActionSniperRifle_BR_CH2S1_Common<public> := class<concrete>(entity) {}

  BoltActionSniperRifle_BR_CH2S1_Uncommon<public> := class<concrete>(entity) {}

  BoltActionSniperRifle_BR_PreSeason_Epic<public> := class<concrete>(entity) {}

  BoltActionSniperRifle_BR_PreSeason_Legendary<public> := class<concrete>(entity) {}

  BoltActionSniperRifle_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  BonerattlerSMG_BR_CH7S4_Epic<public> := class<concrete>(entity) {}

  BonerattlerSMG_BR_CH7S4_Legendary<public> := class<concrete>(entity) {}

  BonerattlerSMG_BR_CH7S4_Rare<public> := class<concrete>(entity) {}

  BonerattlerSMG_BR_CH7S4_Uncommon<public> := class<concrete>(entity) {}

  BoomBow_BR_CH1S8_Legendary<public> := class<concrete>(entity) {}

  BoomSniperRifle_BR_CH2S5_Exotic<public> := class<concrete>(entity) {}

  BrutusMinigun_BR_CH2S2_Mythic<public> := class<concrete>(entity) {}

  BrutusTwinHammerShotguns_BR_CH7S1_Mythic<public> := class<concrete>(entity) {}

  BugBlaster_BR_CH6S4_Epic<public> := class<concrete>(entity) {}

  BugBlaster_BR_CH6S4_Legendary<public> := class<concrete>(entity) {}

  BugBlaster_BR_CH6S4_Rare<public> := class<concrete>(entity) {}

  BurstAR_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  BurstAssaultRifle_BR_CH1S4_Epic<public> := class<concrete>(entity) {}

  BurstAssaultRifle_BR_CH1S4_Legendary<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use BurstAssaultRifle_OG_CH1S1_Common instead." }
  # Deprecated. Please use BurstAssaultRifle_OG_CH1S1_Common instead.
  BurstAssaultRifle_BR_CH4MS1_Common<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use BurstAssaultRifle_OG_CH1S1_Epic instead." }
  # Deprecated. Please use BurstAssaultRifle_OG_CH1S1_Epic instead.
  BurstAssaultRifle_BR_CH4MS1_Epic<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use BurstAssaultRifle_OG_CH1S1_Legendary instead." }
  # Deprecated. Please use BurstAssaultRifle_OG_CH1S1_Legendary instead.
  BurstAssaultRifle_BR_CH4MS1_Legendary<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use BurstAssaultRifle_OG_CH1S1_Rare instead." }
  # Deprecated. Please use BurstAssaultRifle_OG_CH1S1_Rare instead.
  BurstAssaultRifle_BR_CH4MS1_Rare<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use BurstAssaultRifle_OG_CH1S1_Uncommon instead." }
  # Deprecated. Please use BurstAssaultRifle_OG_CH1S1_Uncommon instead.
  BurstAssaultRifle_BR_CH4MS1_Uncommon<public> := class<concrete>(entity) {}

  BurstAssaultRifle_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  BurstAssaultRifle_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  BurstAssaultRifle_BR_PreSeason_Uncommon<public> := class<concrete>(entity) {}

  BurstAssaultRifle_OG_CH1S1_Common<public> := class<concrete>(entity) {}

  BurstAssaultRifle_OG_CH1S1_Epic<public> := class<concrete>(entity) {}

  BurstAssaultRifle_OG_CH1S1_Legendary<public> := class<concrete>(entity) {}

  BurstAssaultRifle_OG_CH1S1_Rare<public> := class<concrete>(entity) {}

  BurstAssaultRifle_OG_CH1S1_Uncommon<public> := class<concrete>(entity) {}

  BurstPulseRifle_BR_CH2S7_Exotic<public> := class<concrete>(entity) {}

  BurstQuadLauncher_BR_CH2S5_Exotic<public> := class<concrete>(entity) {}

  BurstSMG_BR_CH1S9_Common<public> := class<concrete>(entity) {}

  BurstSMG_BR_CH1S9_Rare<public> := class<concrete>(entity) {}

  BurstSMG_BR_CH1S9_Uncommon<public> := class<concrete>(entity) {}

  CerberusModularGatekeeperShotgun_BR_CH5S2_Mythic<public> := class<concrete>(entity) {}

  ChainsOfHades_BR_CH5S2_Epic<public> := class<concrete>(entity) {}

  Chainsaw_BR_CH5S4_Epic<public> := class<concrete>(entity) {}

  ChaosExploderRifle_BR_CH7S3_Common<public> := class<concrete>(entity) {}

  ChaosExploderRifle_BR_CH7S3_Epic<public> := class<concrete>(entity) {}

  ChaosExploderRifle_BR_CH7S3_Legendary<public> := class<concrete>(entity) {}

  ChaosExploderRifle_BR_CH7S3_Rare<public> := class<concrete>(entity) {}

  ChaosExploderRifle_BR_CH7S3_Uncommon<public> := class<concrete>(entity) {}

  ChaosReloaderShotgun_BR_CH7S2_Common<public> := class<concrete>(entity) {}

  ChaosReloaderShotgun_BR_CH7S2_Epic<public> := class<concrete>(entity) {}

  ChaosReloaderShotgun_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  ChaosReloaderShotgun_BR_CH7S2_Rare<public> := class<concrete>(entity) {}

  ChaosReloaderShotgun_BR_CH7S2_Uncommon<public> := class<concrete>(entity) {}

  ChargeSMG_BR_CH3S3_Common<public> := class<concrete>(entity) {}

  ChargeSMG_BR_CH3S3_Epic<public> := class<concrete>(entity) {}

  ChargeSMG_BR_CH3S3_Legendary<public> := class<concrete>(entity) {}

  ChargeSMG_BR_CH3S3_Mythic<public> := class<concrete>(entity) {}

  ChargeSMG_BR_CH3S3_Rare<public> := class<concrete>(entity) {}

  ChargeSMG_BR_CH3S3_Uncommon<public> := class<concrete>(entity) {}

  ChargeShotgun_BR_CH2S3_Common<public> := class<concrete>(entity) {}

  ChargeShotgun_BR_CH2S3_Epic<public> := class<concrete>(entity) {}

  ChargeShotgun_BR_CH2S3_Legendary<public> := class<concrete>(entity) {}

  ChargeShotgun_BR_CH2S3_Rare<public> := class<concrete>(entity) {}

  ChargeShotgun_BR_CH2S3_Uncommon<public> := class<concrete>(entity) {}

  CobraDMR_BR_CH3S4_Common<public> := class<concrete>(entity) {}

  CobraDMR_BR_CH3S4_Epic<public> := class<concrete>(entity) {}

  CobraDMR_BR_CH3S4_Legendary<public> := class<concrete>(entity) {}

  CobraDMR_BR_CH3S4_Mythic<public> := class<concrete>(entity) {}

  CobraDMR_BR_CH3S4_Rare<public> := class<concrete>(entity) {}

  CobraDMR_BR_CH3S4_Uncommon<public> := class<concrete>(entity) {}

  CollateralDamageAssaultRifle_BR_CH6S2_Common<public> := class<concrete>(entity) {}

  CollateralDamageAssaultRifle_BR_CH6S2_Epic<public> := class<concrete>(entity) {}

  CollateralDamageAssaultRifle_BR_CH6S2_Legendary<public> := class<concrete>(entity) {}

  CollateralDamageAssaultRifle_BR_CH6S2_Rare<public> := class<concrete>(entity) {}

  CollateralDamageAssaultRifle_BR_CH6S2_Uncommon<public> := class<concrete>(entity) {}

  CombatAssaultRifle_BR_CH2S8_Common<public> := class<concrete>(entity) {}

  CombatAssaultRifle_BR_CH2S8_Epic<public> := class<concrete>(entity) {}

  CombatAssaultRifle_BR_CH2S8_Legendary<public> := class<concrete>(entity) {}

  CombatAssaultRifle_BR_CH2S8_Rare<public> := class<concrete>(entity) {}

  CombatAssaultRifle_BR_CH2S8_Uncommon<public> := class<concrete>(entity) {}

  CombatAssaultRifle_BR_CH7S2_Common<public> := class<concrete>(entity) {}

  CombatAssaultRifle_BR_CH7S2_Epic<public> := class<concrete>(entity) {}

  CombatAssaultRifle_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  CombatAssaultRifle_BR_CH7S2_Rare<public> := class<concrete>(entity) {}

  CombatAssaultRifle_BR_CH7S2_Uncommon<public> := class<concrete>(entity) {}

  CombatPistol_BR_CH2S8_Common<public> := class<concrete>(entity) {}

  CombatPistol_BR_CH2S8_Epic<public> := class<concrete>(entity) {}

  CombatPistol_BR_CH2S8_Legendary<public> := class<concrete>(entity) {}

  CombatPistol_BR_CH2S8_Rare<public> := class<concrete>(entity) {}

  CombatPistol_BR_CH2S8_Uncommon<public> := class<concrete>(entity) {}

  CombatSMG_BR_CH3S2_Common<public> := class<concrete>(entity) {}

  CombatSMG_BR_CH3S2_Epic<public> := class<concrete>(entity) {}

  CombatSMG_BR_CH3S2_Legendary<public> := class<concrete>(entity) {}

  CombatSMG_BR_CH3S2_Mythic<public> := class<concrete>(entity) {}

  CombatSMG_BR_CH3S2_Rare<public> := class<concrete>(entity) {}

  CombatSMG_BR_CH3S2_Uncommon<public> := class<concrete>(entity) {}

  CombatShotgun_BR_CH1S9_Epic<public> := class<concrete>(entity) {}

  CombatShotgun_BR_CH1S9_Legendary<public> := class<concrete>(entity) {}

  CombatShotgun_BR_CH1S9_Rare<public> := class<concrete>(entity) {}

  CombatShotgun_BR_CH2S8_Uncommon<public> := class<concrete>(entity) {}

  CombatShotgun_BR_CH4S2_Common<public> := class<concrete>(entity) {}

  CompactSMG_BR_CH1S5_Epic<public> := class<concrete>(entity) {}

  CompactSMG_BR_CH1S5_Legendary<public> := class<concrete>(entity) {}

  CompactSMG_BR_CH6MS2_Rare<public> := class<concrete>(entity) {}

  CompactSMG_BR_CH6MS2_Uncommon<public> := class<concrete>(entity) {}

  Crossbow_BR_CH1S3_Epic<public> := class<concrete>(entity) {}

  Crossbow_BR_CH1S3_Rare<public> := class<concrete>(entity) {}

  CubeRifle_BR_CH7S2_Epic<public> := class<concrete>(entity) {}

  CubeRifle_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  CubeRifle_BR_CH7S2_Mythic<public> := class<concrete>(entity) {}

  CupidsCrossbow_BR_CH1S2_Epic<public> := class<concrete>(entity) {}

  DMR_BR_CH3S3_Common<public> := class<concrete>(entity) {}

  DMR_BR_CH3S3_Epic<public> := class<concrete>(entity) {}

  DMR_BR_CH3S3_Legendary<public> := class<concrete>(entity) {}

  DMR_BR_CH3S3_Mythic<public> := class<concrete>(entity) {}

  DMR_BR_CH3S3_Rare<public> := class<concrete>(entity) {}

  DMR_BR_CH3S3_Uncommon<public> := class<concrete>(entity) {}

  DarkVoyagersChaosRifle_BR_CH7S3_Mythic<public> := class<concrete>(entity) {}

  DarkVoyagersObliterator_BR_CH7S2_Mythic<public> := class<concrete>(entity) {}

  DeadeyeAssaultRifle_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  DeadeyeAssaultRifle_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  DeadeyeAssaultRifle_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  DeadeyeAssaultRifle_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  DeadeyeAssaultRifle_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  DeadeyeDMR_BR_CH6S3_Common<public> := class<concrete>(entity) {}

  DeadeyeDMR_BR_CH6S3_Epic<public> := class<concrete>(entity) {}

  DeadeyeDMR_BR_CH6S3_Legendary<public> := class<concrete>(entity) {}

  DeadeyeDMR_BR_CH6S3_Rare<public> := class<concrete>(entity) {}

  DeadeyeDMR_BR_CH6S3_Uncommon<public> := class<concrete>(entity) {}

  DiamondsThermalDMR_BR_CH4S4_Mythic<public> := class<concrete>(entity) {}

  DoubleBarrelShotgun_BR_CH1S5_Epic<public> := class<concrete>(entity) {}

  DoubleBarrelShotgun_BR_CH1S5_Legendary<public> := class<concrete>(entity) {}

  Double_BR_CH6S4_Exotic<public> := class<concrete>(entity) {}

  # LegacyDragonsBreathShotgun_BR_CH2S5_Epic
  DragonsBreathShotgun_BR_CH2S5_Epic<public> := class<concrete>(entity) {}

  # LegacyDragonsBreathShotgun_BR_CH2S5_Legendary
  DragonsBreathShotgun_BR_CH2S5_Legendary<public> := class<concrete>(entity) {}

  DragonsBreathShotgun_BR_CH6S2_Epic<public> := class<concrete>(entity) {}

  DragonsBreathShotgun_BR_CH6S2_Legendary<public> := class<concrete>(entity) {}

  DragonsBreathSniper_BR_CH2S5_Exotic<public> := class<concrete>(entity) {}

  DrumGun_BR_CH1S4_Rare<public> := class<concrete>(entity) {}

  DrumGun_BR_CH1S4_Uncommon<public> := class<concrete>(entity) {}

  DrumGun_BR_CH6MS2_Epic<public> := class<concrete>(entity) {}

  DrumGun_BR_CH6MS2_Legendary<public> := class<concrete>(entity) {}

  DrumGun_BR_CH6MS2_Rare<public> := class<concrete>(entity) {}

  DrumGun_BR_CH7S4_Common<public> := class<concrete>(entity) {}

  DrumGun_BR_CH7S4_Uncommon<public> := class<concrete>(entity) {}

  DrumGun_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  DrumShotgun_BR_CH1S9_Common<public> := class<concrete>(entity) {}

  DrumShotgun_BR_CH1S9_Rare<public> := class<concrete>(entity) {}

  DrumShotgun_BR_CH1S9_Uncommon<public> := class<concrete>(entity) {}

  DrumShotgun_BR_CH3S2_Epic<public> := class<concrete>(entity) {}

  DrumShotgun_BR_CH3S2_Legendary<public> := class<concrete>(entity) {}

  DualFiendHunters_BR_CH2S8_Common<public> := class<concrete>(entity) {}

  DualFiendHunters_BR_CH2S8_Epic<public> := class<concrete>(entity) {}

  DualFiendHunters_BR_CH2S8_Legendary<public> := class<concrete>(entity) {}

  DualFiendHunters_BR_CH2S8_Rare<public> := class<concrete>(entity) {}

  DualFiendHunters_BR_CH2S8_Uncommon<public> := class<concrete>(entity) {}

  DualMicroSMGs_BR_CH5S4_Common<public> := class<concrete>(entity) {}

  DualMicroSMGs_BR_CH5S4_Epic<public> := class<concrete>(entity) {}

  DualMicroSMGs_BR_CH5S4_Legendary<public> := class<concrete>(entity) {}

  DualMicroSMGs_BR_CH5S4_Rare<public> := class<concrete>(entity) {}

  DualMicroSMGs_BR_CH5S4_Uncommon<public> := class<concrete>(entity) {}

  DualMicroSMGs_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  DualMicroSMGs_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  DualMicroSMGs_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  DualMicroSMGs_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  DualMicroSMGs_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  DualPistols_BR_CH1S4_Epic<public> := class<concrete>(entity) {}

  DualPistols_BR_CH1S4_Rare<public> := class<concrete>(entity) {}

  DualPistols_BR_CH2S6_Common<public> := class<concrete>(entity) {}

  DualPistols_BR_CH2S6_Legendary<public> := class<concrete>(entity) {}

  DualPistols_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  DualSuppressedPistols_BR_CH3S1_Epic<public> := class<concrete>(entity) {}

  DualSuppressedPistols_BR_CH3S1_Legendary<public> := class<concrete>(entity) {}

  DualSuppressedPistols_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  DualSuppressedPistols_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  EasyRidePumpkinLauncher_BR_CH7S4_Exotic<public> := class<concrete>(entity) {}

  EggLauncher_BR_CH1S3_Epic<public> := class<concrete>(entity) {}

  EggLauncher_BR_CH1S3_Legendary<public> := class<concrete>(entity) {}

  EggLauncher_BR_CH1S3_Rare<public> := class<concrete>(entity) {}

  EggLauncher_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  # 8BitShotgun_BR_CH7S4_Common
  EightBitShotgun_BR_CH7S4_Common<public> := class<concrete>(entity) {}

  # 8BitShotgun_BR_CH7S4_Epic
  EightBitShotgun_BR_CH7S4_Epic<public> := class<concrete>(entity) {}

  # 8BitShotgun_BR_CH7S4_Legendary
  EightBitShotgun_BR_CH7S4_Legendary<public> := class<concrete>(entity) {}

  # 8BitShotgun_BR_CH7S4_Rare
  EightBitShotgun_BR_CH7S4_Rare<public> := class<concrete>(entity) {}

  # 8BitShotgun_BR_CH7S4_Uncommon
  EightBitShotgun_BR_CH7S4_Uncommon<public> := class<concrete>(entity) {}

  EmpoweredCupidsCrossbow_BR_CH7S1_Mythic<public> := class<concrete>(entity) {}

  EnforcerAR_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  EnforcerAR_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  EnforcerAR_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  EnforcerAR_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  EnforcerAR_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  EnforcerAR_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  EnhancedAssaultRifle_BR_CH6S4_Mythic<public> := class<concrete>(entity) {}

  EnhancedCollateralDamageAR_BR_CH6S2_Mythic<public> := class<concrete>(entity) {}

  EnhancedCompactSMG_BR_CH6MS2_Mythic<public> := class<concrete>(entity) {}

  EnhancedDrumShotgun_BR_CH4S3_Mythic<public> := class<concrete>(entity) {}

  EnhancedFalconEyeSniper_BR_CH6S2_Mythic<public> := class<concrete>(entity) {}

  EnhancedFlapJackRifle_BR_CH4S3_Mythic<public> := class<concrete>(entity) {}

  EnhancedFuryAssaultRifle_BR_CH6S1_Mythic<public> := class<concrete>(entity) {}

  EnhancedHavocShotgun_BR_CH4S2_Mythic<public> := class<concrete>(entity) {}

  EnhancedHoloTwisterAssaultRifle_BR_CH6S1_Mythic<public> := class<concrete>(entity) {}

  EnhancedHyperburstPistol_BR_CH6S3_Mythic<public> := class<concrete>(entity) {}

  EnhancedInfiltratorPumpShotgun_BR_CH4S4_Mythic<public> := class<concrete>(entity) {}

  EnhancedOniShotgun_BR_CH6S1_Mythic<public> := class<concrete>(entity) {}

  EnhancedOutlawShotgun_BR_CH6S2_Mythic<public> := class<concrete>(entity) {}

  EnhancedSentinelPumpShotgun_BR_CH6S1_Mythic<public> := class<concrete>(entity) {}

  EnhancedSpireRifle_BR_CH6S3_Mythic<public> := class<concrete>(entity) {}

  EnhancedSurgefireSMG_BR_CH6S1_Mythic<public> := class<concrete>(entity) {}

  EnhancedTwinfireAutoShotgun_BR_CH6S1_Mythic<public> := class<concrete>(entity) {}

  EnhancedWreckerRevolver_BR_CH6S4_Mythic<public> := class<concrete>(entity) {}

  EradicatorHopRockFuryAssaultRifle_BR_CH6S4_Exotic<public> := class<concrete>(entity) {}

  EradicatorMarksmanWreckerRevolver_BR_CH6S4_Exotic<public> := class<concrete>(entity) {}

  EradicatorOXRRifle_BR_CH6S4_Exotic<public> := class<concrete>(entity) {}

  EradicatorShadowPrecisionSMG_BR_CH6S4_Exotic<public> := class<concrete>(entity) {}

  EradicatorShockNSlowShockwaveLauncher_BR_CH6S4_Exotic<public> := class<concrete>(entity) {}

  EvoChromeBurstRifle_BR_CH3S4_Common<public> := class<concrete>(entity) {}

  EvoChromeBurstRifle_BR_CH3S4_Epic<public> := class<concrete>(entity) {}

  EvoChromeBurstRifle_BR_CH3S4_Legendary<public> := class<concrete>(entity) {}

  EvoChromeBurstRifle_BR_CH3S4_Mythic<public> := class<concrete>(entity) {}

  EvoChromeBurstRifle_BR_CH3S4_Rare<public> := class<concrete>(entity) {}

  EvoChromeBurstRifle_BR_CH3S4_Uncommon<public> := class<concrete>(entity) {}

  EvoChromeShotgun_BR_CH3S4_Common<public> := class<concrete>(entity) {}

  EvoChromeShotgun_BR_CH3S4_Epic<public> := class<concrete>(entity) {}

  EvoChromeShotgun_BR_CH3S4_Legendary<public> := class<concrete>(entity) {}

  EvoChromeShotgun_BR_CH3S4_Mythic<public> := class<concrete>(entity) {}

  EvoChromeShotgun_BR_CH3S4_Rare<public> := class<concrete>(entity) {}

  EvoChromeShotgun_BR_CH3S4_Uncommon<public> := class<concrete>(entity) {}

  ExCaliberRifle_BR_CH4S1_Common<public> := class<concrete>(entity) {}

  ExCaliberRifle_BR_CH4S1_Epic<public> := class<concrete>(entity) {}

  ExCaliberRifle_BR_CH4S1_Legendary<public> := class<concrete>(entity) {}

  ExCaliberRifle_BR_CH4S1_Rare<public> := class<concrete>(entity) {}

  ExCaliberRifle_BR_CH4S1_Uncommon<public> := class<concrete>(entity) {}

  ExoticLeapingLightningGun_BR_CH7S2_Exotic<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use ReconBow_BR_CH7S2_Exotic instead." }
  # Deprecated. Please use ReconBow_BR_CH7S2_Exotic instead.
  ExoticReconBow_BR_CH7S2_Exotic<public> := class<concrete>(entity) {}

  ExplosiveGooGun_BR_CH3S4_Rare<public> := class<concrete>(entity) {}

  ExplosiveRepeaterRifle_BR_CH4S3_Common<public> := class<concrete>(entity) {}

  ExplosiveRepeaterRifle_BR_CH4S3_Epic<public> := class<concrete>(entity) {}

  ExplosiveRepeaterRifle_BR_CH4S3_Legendary<public> := class<concrete>(entity) {}

  ExplosiveRepeaterRifle_BR_CH4S3_Mythic<public> := class<concrete>(entity) {}

  ExplosiveRepeaterRifle_BR_CH4S3_Rare<public> := class<concrete>(entity) {}

  ExplosiveRepeaterRifle_BR_CH4S3_Uncommon<public> := class<concrete>(entity) {}

  ExtendingFocusShotgun_BR_CH7S3_Common<public> := class<concrete>(entity) {}

  ExtendingFocusShotgun_BR_CH7S3_Epic<public> := class<concrete>(entity) {}

  ExtendingFocusShotgun_BR_CH7S3_Legendary<public> := class<concrete>(entity) {}

  ExtendingFocusShotgun_BR_CH7S3_Rare<public> := class<concrete>(entity) {}

  ExtendingFocusShotgun_BR_CH7S3_Uncommon<public> := class<concrete>(entity) {}

  FalconEyeSniper_BR_CH6S2_Common<public> := class<concrete>(entity) {}

  FalconEyeSniper_BR_CH6S2_Epic<public> := class<concrete>(entity) {}

  FalconEyeSniper_BR_CH6S2_Legendary<public> := class<concrete>(entity) {}

  FalconEyeSniper_BR_CH6S2_Rare<public> := class<concrete>(entity) {}

  FalconEyeSniper_BR_CH6S2_Uncommon<public> := class<concrete>(entity) {}

  FiendHunterCrossbow_BR_CH1S6_Epic<public> := class<concrete>(entity) {}

  FireOniMask_BR_CH6S1_Epic<public> := class<concrete>(entity) {}

  FireworkFlareGun_BR_CH3S3_Rare<public> := class<concrete>(entity) {}

  FlapjackRifle_BR_CH4S3_Common<public> := class<concrete>(entity) {}

  FlapjackRifle_BR_CH4S3_Epic<public> := class<concrete>(entity) {}

  FlapjackRifle_BR_CH4S3_Legendary<public> := class<concrete>(entity) {}

  FlapjackRifle_BR_CH4S3_Rare<public> := class<concrete>(entity) {}

  FlapjackRifle_BR_CH4S3_Uncommon<public> := class<concrete>(entity) {}

  FlareGun_BR_CH2S3_Rare<public> := class<concrete>(entity) {}

  FlashlightPistol_Creative_V1_Rare<public> := class<concrete>(entity) {}

  FlexSMG_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  FlexSMG_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  FlexSMG_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  FlexSMG_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  FlexSMG_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  FlintKnockPistol_BR_CH1S8_Common<public> := class<concrete>(entity) {}

  FlintKnockPistol_BR_CH1S8_Uncommon<public> := class<concrete>(entity) {}

  FoundationsPowerGloves_BR_CH7S2_Mythic<public> := class<concrete>(entity) {}

  FrenzyAutoShotgun_BR_CH7MS1_Common<public> := class<concrete>(entity) {}

  FrenzyAutoShotgun_BR_CH7MS1_Epic<public> := class<concrete>(entity) {}

  FrenzyAutoShotgun_BR_CH7MS1_Legendary<public> := class<concrete>(entity) {}

  FrenzyAutoShotgun_BR_CH7MS1_Rare<public> := class<concrete>(entity) {}

  FrenzyAutoShotgun_BR_CH7MS1_Uncommon<public> := class<concrete>(entity) {}

  FrenzyAutoShotgun_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  FuryAssaultRifle_BR_CH6S1_Common<public> := class<concrete>(entity) {}

  FuryAssaultRifle_BR_CH6S1_Epic<public> := class<concrete>(entity) {}

  FuryAssaultRifle_BR_CH6S1_Legendary<public> := class<concrete>(entity) {}

  FuryAssaultRifle_BR_CH6S1_Rare<public> := class<concrete>(entity) {}

  FuryAssaultRifle_BR_CH6S1_Uncommon<public> := class<concrete>(entity) {}

  GatekeeperShotgun_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  GatekeeperShotgun_BR_CH7S4_Epic<public> := class<concrete>(entity) {}

  GatekeeperShotgun_BR_CH7S4_Rare<public> := class<concrete>(entity) {}

  GrappleBlade_BR_CH5S1_Epic<public> := class<concrete>(entity) {}

  GrapplerBow_BR_CH2S6_Exotic<public> := class<concrete>(entity) {}

  GrenadeLauncher_BR_PreSeason_Epic<public> := class<concrete>(entity) {}

  GrenadeLauncher_BR_PreSeason_Legendary<public> := class<concrete>(entity) {}

  GrenadeLauncher_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use GuidedMissile_OG_CH1S3_Epic instead." }
  # Deprecated. Please use GuidedMissile_OG_CH1S3_Epic instead.
  GuidedMissile_BR_CH4MS1_Epic<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use GuidedMissile_OG_CH1S3_Legendary instead." }
  # Deprecated. Please use GuidedMissile_OG_CH1S3_Legendary instead.
  GuidedMissile_BR_CH4MS1_Legendary<public> := class<concrete>(entity) {}

  GuidedMissile_OG_CH1S3_Epic<public> := class<concrete>(entity) {}

  GuidedMissile_OG_CH1S3_Legendary<public> := class<concrete>(entity) {}

  GunnarsStingerSMG_BR_CH3S1_Mythic<public> := class<concrete>(entity) {}

  HadesModularHarbingerSMG_BR_CH5S2_Mythic<public> := class<concrete>(entity) {}

  HammerAssaultRifle_BR_CH3S3_Common<public> := class<concrete>(entity) {}

  HammerAssaultRifle_BR_CH3S3_Epic<public> := class<concrete>(entity) {}

  HammerAssaultRifle_BR_CH3S3_Legendary<public> := class<concrete>(entity) {}

  HammerAssaultRifle_BR_CH3S3_Mythic<public> := class<concrete>(entity) {}

  HammerAssaultRifle_BR_CH3S3_Rare<public> := class<concrete>(entity) {}

  HammerAssaultRifle_BR_CH3S3_Uncommon<public> := class<concrete>(entity) {}

  HammerPumpShotgun_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  HammerRevolver_BR_CH7S2_Epic<public> := class<concrete>(entity) {}

  HammerRevolver_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  HammerRevolver_BR_CH7S2_Mythic<public> := class<concrete>(entity) {}

  HammerRevolver_BR_CH7S2_Rare<public> := class<concrete>(entity) {}

  HammerRevolver_BR_CH7S2_Uncommon<public> := class<concrete>(entity) {}

  HandCannon_BR_CH1S3_Epic<public> := class<concrete>(entity) {}

  HandCannon_BR_CH1S3_Legendary<public> := class<concrete>(entity) {}

  HandCannon_BR_CH2S2_Rare<public> := class<concrete>(entity) {}

  HandCannon_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  HavocPumpShotgun_BR_CH4S2_Common<public> := class<concrete>(entity) {}

  HavocPumpShotgun_BR_CH4S2_Epic<public> := class<concrete>(entity) {}

  HavocPumpShotgun_BR_CH4S2_Legendary<public> := class<concrete>(entity) {}

  HavocPumpShotgun_BR_CH4S2_Rare<public> := class<concrete>(entity) {}

  HavocPumpShotgun_BR_CH4S2_Uncommon<public> := class<concrete>(entity) {}

  HavocSuppressedAssaultRifle_BR_CH4S2_Common<public> := class<concrete>(entity) {}

  HavocSuppressedAssaultRifle_BR_CH4S2_Epic<public> := class<concrete>(entity) {}

  HavocSuppressedAssaultRifle_BR_CH4S2_Legendary<public> := class<concrete>(entity) {}

  HavocSuppressedAssaultRifle_BR_CH4S2_Mythic<public> := class<concrete>(entity) {}

  HavocSuppressedAssaultRifle_BR_CH4S2_Rare<public> := class<concrete>(entity) {}

  HavocSuppressedAssaultRifle_BR_CH4S2_Uncommon<public> := class<concrete>(entity) {}

  HeartsHavocSuppressedRifle_BR_CH4S4_Mythic<public> := class<concrete>(entity) {}

  HeavyAssaultRifle_BR_CH1S6_Epic<public> := class<concrete>(entity) {}

  HeavyAssaultRifle_BR_CH1S6_Legendary<public> := class<concrete>(entity) {}

  HeavyAssaultRifle_BR_CH1S6_Rare<public> := class<concrete>(entity) {}

  HeavyAssaultRifle_BR_CH1S8_Common<public> := class<concrete>(entity) {}

  HeavyAssaultRifle_BR_CH1S8_Uncommon<public> := class<concrete>(entity) {}

  HeavyImpactSniperRifle_BR_CH5S3_Epic<public> := class<concrete>(entity) {}

  HeavyImpactSniperRifle_BR_CH5S3_Legendary<public> := class<concrete>(entity) {}

  HeavyImpactSniperRifle_BR_CH5S3_Rare<public> := class<concrete>(entity) {}

  HeavyShotgun_BR_CH3S1_Common<public> := class<concrete>(entity) {}

  HeavyShotgun_BR_CH3S1_Epic<public> := class<concrete>(entity) {}

  HeavyShotgun_BR_CH3S1_Legendary<public> := class<concrete>(entity) {}

  HeavyShotgun_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  HeavyShotgun_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  HeavyShotgun_OG_CH1S3_Epic<public> := class<concrete>(entity) {}

  HeavyShotgun_OG_CH1S3_Legendary<public> := class<concrete>(entity) {}

  HeavySniperRifle_BR_CH1S5_Epic<public> := class<concrete>(entity) {}

  HeavySniperRifle_BR_CH1S5_Legendary<public> := class<concrete>(entity) {}

  HeavySniperRifle_BR_CH3S3_Mythic<public> := class<concrete>(entity) {}

  HeistedAccelerantShotgun_BR_CH4S1_Exotic<public> := class<concrete>(entity) {}

  HeistedBlinkMagSMG_BR_CH4S1_Exotic<public> := class<concrete>(entity) {}

  HeistedBreacherShotgun_BR_CH4S1_Exotic<public> := class<concrete>(entity) {}

  HeistedExplosiveAssaultRifle_BR_CH4S1_Exotic<public> := class<concrete>(entity) {}

  HeistedRunNGunSMG_BR_CH4S1_Exotic<public> := class<concrete>(entity) {}

  HighStakesShotgun_BR_CH4S4_Mythic<public> := class<concrete>(entity) {}

  HighcardsHavocSuppressedRifle_BR_CH4S2_Mythic<public> := class<concrete>(entity) {}

  HoloRushSMG_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  HoloRushSMG_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  HoloRushSMG_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  HoloRushSMG_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  HoloRushSMG_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  HoloTwisterAssaultRifle_BR_CH6S1_Common<public> := class<concrete>(entity) {}

  HoloTwisterAssaultRifle_BR_CH6S1_Epic<public> := class<concrete>(entity) {}

  HoloTwisterAssaultRifle_BR_CH6S1_Legendary<public> := class<concrete>(entity) {}

  HoloTwisterAssaultRifle_BR_CH6S1_Rare<public> := class<concrete>(entity) {}

  HoloTwisterAssaultRifle_BR_CH6S1_Uncommon<public> := class<concrete>(entity) {}

  HopRockDualies_BR_CH2S5_Exotic<public> := class<concrete>(entity) {}

  HumanBillsArcLightningGun_BR_CH7S1_Mythic<public> := class<concrete>(entity) {}

  HunterBoltActionSniper_BR_CH3S1_Common<public> := class<concrete>(entity) {}

  HunterBoltActionSniper_BR_CH3S1_Epic<public> := class<concrete>(entity) {}

  HunterBoltActionSniper_BR_CH3S1_Legendary<public> := class<concrete>(entity) {}

  HunterBoltActionSniper_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  HunterBoltActionSniper_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  HuntingRifle_BR_CH1S3_Rare<public> := class<concrete>(entity) {}

  HuntingRifle_BR_CH1S3_Uncommon<public> := class<concrete>(entity) {}

  HuntingRifle_BR_CH2S3_Epic<public> := class<concrete>(entity) {}

  HuntingRifle_BR_CH2S3_Legendary<public> := class<concrete>(entity) {}

  HuntingRifle_BR_CH6S1_Mythic<public> := class<concrete>(entity) {}

  HuntingRifle_BR_CH6S1_Rare<public> := class<concrete>(entity) {}

  HuntingRifle_BR_CH6S1_Uncommon<public> := class<concrete>(entity) {}

  HuntmasterSabersThermalRifle_BR_CH3S2_Mythic<public> := class<concrete>(entity) {}

  HushsDeadeyeAssaultRifle_BR_CH7S1_Mythic<public> := class<concrete>(entity) {}

  HyperSMG_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  HyperburstPistol_BR_CH6S3_Common<public> := class<concrete>(entity) {}

  HyperburstPistol_BR_CH6S3_Epic<public> := class<concrete>(entity) {}

  HyperburstPistol_BR_CH6S3_Legendary<public> := class<concrete>(entity) {}

  HyperburstPistol_BR_CH6S3_Rare<public> := class<concrete>(entity) {}

  HyperburstPistol_BR_CH6S3_Uncommon<public> := class<concrete>(entity) {}

  IceKingsGauntlets_BR_CH7S2_Mythic<public> := class<concrete>(entity) {}

  InfantryRifle_BR_CH1S7_Common<public> := class<concrete>(entity) {}

  InfantryRifle_BR_CH1S7_Rare<public> := class<concrete>(entity) {}

  InfantryRifle_BR_CH1S7_Uncommon<public> := class<concrete>(entity) {}

  InfantryRifle_BR_CH1S8_Epic<public> := class<concrete>(entity) {}

  InfantryRifle_BR_CH1S8_Legendary<public> := class<concrete>(entity) {}

  InfantryRifle_BR_CH6MS2_Epic<public> := class<concrete>(entity) {}

  InfantryRifle_BR_CH6MS2_Legendary<public> := class<concrete>(entity) {}

  InfiltratorPumpShotgun_BR_CH4S4_Common<public> := class<concrete>(entity) {}

  InfiltratorPumpShotgun_BR_CH4S4_Epic<public> := class<concrete>(entity) {}

  InfiltratorPumpShotgun_BR_CH4S4_Legendary<public> := class<concrete>(entity) {}

  InfiltratorPumpShotgun_BR_CH4S4_Rare<public> := class<concrete>(entity) {}

  InfiltratorPumpShotgun_BR_CH4S4_Uncommon<public> := class<concrete>(entity) {}

  InfinityBlade_BR_CH1S7_Mythic<public> := class<concrete>(entity) {}

  InkquisitorsSuppressedSMG_BR_CH3S4_Mythic<public> := class<concrete>(entity) {}

  IronPumpShotgun_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  IronPumpShotgun_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  IronPumpShotgun_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  IronPumpShotgun_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  IronPumpShotgun_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  JulesDrumGun_BR_CH2S3_Mythic<public> := class<concrete>(entity) {}

  KillswitchRevolvers_BR_CH6S3_Epic<public> := class<concrete>(entity) {}

  KillswitchRevolvers_BR_CH6S3_Legendary<public> := class<concrete>(entity) {}

  KillswitchRevolvers_BR_CH6S3_Rare<public> := class<concrete>(entity) {}

  KillswitchsRevolvers_BR_CH6S3_Mythic<public> := class<concrete>(entity) {}

  KineticBlade_BR_CH4S2_Epic<public> := class<concrete>(entity) {}

  KineticBlade_BR_CH4S2_Rare<public> := class<concrete>(entity) {}

  KineticBoomerang_BR_CH4S3_Epic<public> := class<concrete>(entity) {}

  KitsChargeShotgun_BR_CH2S3_Mythic<public> := class<concrete>(entity) {}

  KitsShockwaveLauncher_BR_CH2S3_Mythic<public> := class<concrete>(entity) {}

  KorsDeadeyeDMR_BR_CH6S3_Mythic<public> := class<concrete>(entity) {}

  KymeraRayGun_BR_CH2S7_Epic<public> := class<concrete>(entity) {}

  KymeraRayGun_BR_CH2S7_Legendary<public> := class<concrete>(entity) {}

  KymeraRayGun_BR_CH2S7_Rare<public> := class<concrete>(entity) {}

  LawfulAccelerantHoloTwisterAR_BR_CH7S2_Exotic<public> := class<concrete>(entity) {}

  LawfulExplosiveMammothPistol_BR_CH7S2_Exotic<public> := class<concrete>(entity) {}

  LawfulHeavyImpactTrackingRifle_BR_CH7S2_Exotic<public> := class<concrete>(entity) {}

  LawfulShockwaveRocketLauncher_BR_CH7S2_Exotic<public> := class<concrete>(entity) {}

  LawlessAccelerantHoloTwisterAR_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  LawlessBlinkPumpDump_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  LawlessExplosiveMammothPistol_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  LawlessFinalMarkRifle_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  LawlessHeavyImpactTrackingRifle_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  LawlessShockwaveRocketLauncher_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  LawlessStinkRifle_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  LawlessTrinityAssaultRifle_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  LawlessTwinfireSlapShotgun_BR_CH6S2_Exotic<public> := class<concrete>(entity) {}

  Leadspitter3000_BR_CH6S4_Epic<public> := class<concrete>(entity) {}

  Leadspitter3000_BR_CH6S4_Legendary<public> := class<concrete>(entity) {}

  Leadspitter3000_BR_CH6S4_Mythic<public> := class<concrete>(entity) {}

  LeverActionRifle_BR_CH2S5_Epic<public> := class<concrete>(entity) {}

  LeverActionRifle_BR_CH2S5_Legendary<public> := class<concrete>(entity) {}

  LeverActionRifle_BR_CH2S5_Rare<public> := class<concrete>(entity) {}

  LeverActionRifle_BR_CH2S5_Uncommon<public> := class<concrete>(entity) {}

  LeverActionShotgun_BR_CH2S5_Common<public> := class<concrete>(entity) {}

  LeverActionShotgun_BR_CH2S5_Epic<public> := class<concrete>(entity) {}

  LeverActionShotgun_BR_CH2S5_Legendary<public> := class<concrete>(entity) {}

  LeverActionShotgun_BR_CH2S5_Rare<public> := class<concrete>(entity) {}

  LeverActionShotgun_BR_CH2S5_Uncommon<public> := class<concrete>(entity) {}

  LightMachineGun_BR_CH1S3_Epic<public> := class<concrete>(entity) {}

  LightMachineGun_BR_CH1S3_Rare<public> := class<concrete>(entity) {}

  LightMachineGun_BR_CH3S2_Common<public> := class<concrete>(entity) {}

  LightMachineGun_BR_CH3S2_Legendary<public> := class<concrete>(entity) {}

  LightMachineGun_BR_CH3S2_Uncommon<public> := class<concrete>(entity) {}

  LockOnAssaultRifle_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  LockOnAssaultRifle_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  LockOnAssaultRifle_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  LockOnAssaultRifle_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  LockOnAssaultRifle_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  LockOnPistol_BR_CH4S2_Rare<public> := class<concrete>(entity) {}

  MKAlphaAssaultRifle_BR_CH4S2_Common<public> := class<concrete>(entity) {}

  MKAlphaAssaultRifle_BR_CH4S2_Epic<public> := class<concrete>(entity) {}

  MKAlphaAssaultRifle_BR_CH4S2_Legendary<public> := class<concrete>(entity) {}

  MKAlphaAssaultRifle_BR_CH4S2_Rare<public> := class<concrete>(entity) {}

  MKAlphaAssaultRifle_BR_CH4S2_Uncommon<public> := class<concrete>(entity) {}

  MKSevenAssaultRifle_BR_CH3S1_Common<public> := class<concrete>(entity) {}

  MKSevenAssaultRifle_BR_CH3S1_Epic<public> := class<concrete>(entity) {}

  MKSevenAssaultRifle_BR_CH3S1_Legendary<public> := class<concrete>(entity) {}

  MKSevenAssaultRifle_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  MKSevenAssaultRifle_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  MachinePistol_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  MachineSMG_BR_CH3S1_Common<public> := class<concrete>(entity) {}

  MachineSMG_BR_CH3S1_Epic<public> := class<concrete>(entity) {}

  MachineSMG_BR_CH3S1_Legendary<public> := class<concrete>(entity) {}

  MachineSMG_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  MachineSMG_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  MakeshiftBow_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  MakeshiftRevolver_BR_CH2S6_Common<public> := class<concrete>(entity) {}

  MakeshiftRevolver_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  MakeshiftRevolver_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  MakeshiftRifle_BR_CH2S6_Common<public> := class<concrete>(entity) {}

  MakeshiftRifle_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  MakeshiftRifle_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  MakeshiftShotgun_BR_CH2S6_Common<public> := class<concrete>(entity) {}

  MakeshiftShotgun_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  MakeshiftShotgun_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  MakeshiftSubmachineGun_BR_CH2S6_Common<public> := class<concrete>(entity) {}

  MakeshiftSubmachineGun_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  MakeshiftSubmachineGun_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  MammothPistol_BR_CH4S3_Common<public> := class<concrete>(entity) {}

  MammothPistol_BR_CH4S3_Epic<public> := class<concrete>(entity) {}

  MammothPistol_BR_CH4S3_Legendary<public> := class<concrete>(entity) {}

  MammothPistol_BR_CH4S3_Rare<public> := class<concrete>(entity) {}

  MammothPistol_BR_CH4S3_Uncommon<public> := class<concrete>(entity) {}

  MarkerBonerattlerSMG_BR_CH7S4_Exotic<public> := class<concrete>(entity) {}

  MarksmanSixShooter_BR_CH2S6_Exotic<public> := class<concrete>(entity) {}

  MavenAutoShotgun_BR_CH4S1_Common<public> := class<concrete>(entity) {}

  MavenAutoShotgun_BR_CH4S1_Epic<public> := class<concrete>(entity) {}

  MavenAutoShotgun_BR_CH4S1_Legendary<public> := class<concrete>(entity) {}

  MavenAutoShotgun_BR_CH4S1_Rare<public> := class<concrete>(entity) {}

  MavenAutoShotgun_BR_CH4S1_Uncommon<public> := class<concrete>(entity) {}

  MechanicalBow_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  MechanicalExplosiveBow_BR_CH2S6_Epic<public> := class<concrete>(entity) {}

  MechanicalExplosiveBow_BR_CH2S6_Legendary<public> := class<concrete>(entity) {}

  MechanicalExplosiveBow_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  MechanicalShockwaveBow_BR_CH2S6_Epic<public> := class<concrete>(entity) {}

  MechanicalShockwaveBow_BR_CH2S6_Legendary<public> := class<concrete>(entity) {}

  MechanicalShockwaveBow_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  MegaloDonsModularCombatShotgun_BR_CH5S3_Mythic<public> := class<concrete>(entity) {}

  MegaloDonsNitroFists_BR_CH5S3_Mythic<public> := class<concrete>(entity) {}

  MeowsclesPeowPeowRifle_BR_CH2S2_Mythic<public> := class<concrete>(entity) {}

  MidasDrumGun_BR_CH2S2_Mythic<public> := class<concrete>(entity) {}

  MidasGildedEyeDrumGun_BR_CH6S2_Mythic<public> := class<concrete>(entity) {}

  MidasMasterpiece_BR_CH7S4_Mythic<public> := class<concrete>(entity) {}

  MidasModularDrumGun_BR_CH5S2_Mythic<public> := class<concrete>(entity) {}

  Minigun_BR_CH1S2_Epic<public> := class<concrete>(entity) {}

  Minigun_BR_CH1S2_Legendary<public> := class<concrete>(entity) {}

  Minigun_BR_CH5S3_Rare<public> := class<concrete>(entity) {}

  ModularBoomBolt_BR_CH5S3_Epic<public> := class<concrete>(entity) {}

  ModularBoomBolt_BR_CH5S3_Legendary<public> := class<concrete>(entity) {}

  ModularBoomBolt_BR_CH5S3_Rare<public> := class<concrete>(entity) {}

  ModularCombatAssaultRifle_BR_CH5S3_Common<public> := class<concrete>(entity) {}

  ModularCombatAssaultRifle_BR_CH5S3_Epic<public> := class<concrete>(entity) {}

  ModularCombatAssaultRifle_BR_CH5S3_Legendary<public> := class<concrete>(entity) {}

  ModularCombatAssaultRifle_BR_CH5S3_Rare<public> := class<concrete>(entity) {}

  ModularCombatAssaultRifle_BR_CH5S3_Uncommon<public> := class<concrete>(entity) {}

  ModularCombatShotgun_BR_CH5S3_Common<public> := class<concrete>(entity) {}

  ModularCombatShotgun_BR_CH5S3_Epic<public> := class<concrete>(entity) {}

  ModularCombatShotgun_BR_CH5S3_Legendary<public> := class<concrete>(entity) {}

  ModularCombatShotgun_BR_CH5S3_Rare<public> := class<concrete>(entity) {}

  ModularCombatShotgun_BR_CH5S3_Uncommon<public> := class<concrete>(entity) {}

  ModularConductorHandCannon_BR_CH5S3_Mythic<public> := class<concrete>(entity) {}

  ModularDrumGun_BR_CH5S2_Epic<public> := class<concrete>(entity) {}

  ModularDrumGun_BR_CH5S2_Legendary<public> := class<concrete>(entity) {}

  ModularDrumGun_BR_CH5S2_Rare<public> := class<concrete>(entity) {}

  ModularEnforcerAR_BR_CH5S1_Common<public> := class<concrete>(entity) {}

  ModularEnforcerAR_BR_CH5S1_Epic<public> := class<concrete>(entity) {}

  ModularEnforcerAR_BR_CH5S1_Legendary<public> := class<concrete>(entity) {}

  ModularEnforcerAR_BR_CH5S1_Rare<public> := class<concrete>(entity) {}

  ModularEnforcerAR_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  ModularFrenzyAutoShotgun_BR_CH5S1_Common<public> := class<concrete>(entity) {}

  ModularFrenzyAutoShotgun_BR_CH5S1_Epic<public> := class<concrete>(entity) {}

  ModularFrenzyAutoShotgun_BR_CH5S1_Legendary<public> := class<concrete>(entity) {}

  ModularFrenzyAutoShotgun_BR_CH5S1_Rare<public> := class<concrete>(entity) {}

  ModularFrenzyAutoShotgun_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  ModularGatekeeperShotgun_BR_CH5S2_Common<public> := class<concrete>(entity) {}

  ModularGatekeeperShotgun_BR_CH5S2_Epic<public> := class<concrete>(entity) {}

  ModularGatekeeperShotgun_BR_CH5S2_Legendary<public> := class<concrete>(entity) {}

  ModularGatekeeperShotgun_BR_CH5S2_Rare<public> := class<concrete>(entity) {}

  ModularGatekeeperShotgun_BR_CH5S2_Uncommon<public> := class<concrete>(entity) {}

  ModularHammerPumpShotgun_BR_CH5S1_Common<public> := class<concrete>(entity) {}

  ModularHammerPumpShotgun_BR_CH5S1_Epic<public> := class<concrete>(entity) {}

  ModularHammerPumpShotgun_BR_CH5S1_Legendary<public> := class<concrete>(entity) {}

  ModularHammerPumpShotgun_BR_CH5S1_Rare<public> := class<concrete>(entity) {}

  ModularHammerPumpShotgun_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  ModularHandCannon_BR_CH5S2_Epic<public> := class<concrete>(entity) {}

  ModularHandCannon_BR_CH5S2_Legendary<public> := class<concrete>(entity) {}

  ModularHandCannon_BR_CH5S2_Rare<public> := class<concrete>(entity) {}

  ModularHarbingerSMG_BR_CH5S2_Common<public> := class<concrete>(entity) {}

  ModularHarbingerSMG_BR_CH5S2_Epic<public> := class<concrete>(entity) {}

  ModularHarbingerSMG_BR_CH5S2_Legendary<public> := class<concrete>(entity) {}

  ModularHarbingerSMG_BR_CH5S2_Rare<public> := class<concrete>(entity) {}

  ModularHarbingerSMG_BR_CH5S2_Uncommon<public> := class<concrete>(entity) {}

  ModularHuntressDMR_BR_CH5S2_Epic<public> := class<concrete>(entity) {}

  ModularHuntressDMR_BR_CH5S2_Legendary<public> := class<concrete>(entity) {}

  ModularHuntressDMR_BR_CH5S2_Rare<public> := class<concrete>(entity) {}

  ModularHuntressDMR_BR_CH5S2_Uncommon<public> := class<concrete>(entity) {}

  ModularHyperSMG_BR_CH5S1_Common<public> := class<concrete>(entity) {}

  ModularHyperSMG_BR_CH5S1_Epic<public> := class<concrete>(entity) {}

  ModularHyperSMG_BR_CH5S1_Legendary<public> := class<concrete>(entity) {}

  ModularHyperSMG_BR_CH5S1_Rare<public> := class<concrete>(entity) {}

  ModularHyperSMG_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  ModularMonarchPistol_BR_CH5S4_Common<public> := class<concrete>(entity) {}

  ModularMonarchPistol_BR_CH5S4_Epic<public> := class<concrete>(entity) {}

  ModularMonarchPistol_BR_CH5S4_Legendary<public> := class<concrete>(entity) {}

  ModularMonarchPistol_BR_CH5S4_Rare<public> := class<concrete>(entity) {}

  ModularMonarchPistol_BR_CH5S4_Uncommon<public> := class<concrete>(entity) {}

  ModularNemesisAR_BR_CH5S1_Common<public> := class<concrete>(entity) {}

  ModularNemesisAR_BR_CH5S1_Epic<public> := class<concrete>(entity) {}

  ModularNemesisAR_BR_CH5S1_Legendary<public> := class<concrete>(entity) {}

  ModularNemesisAR_BR_CH5S1_Rare<public> := class<concrete>(entity) {}

  ModularNemesisAR_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  ModularRangerPistol_BR_CH5S1_Common<public> := class<concrete>(entity) {}

  ModularRangerPistol_BR_CH5S1_Epic<public> := class<concrete>(entity) {}

  ModularRangerPistol_BR_CH5S1_Legendary<public> := class<concrete>(entity) {}

  ModularRangerPistol_BR_CH5S1_Rare<public> := class<concrete>(entity) {}

  ModularRangerPistol_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  ModularSovereignShotgun_BR_CH5S4_Common<public> := class<concrete>(entity) {}

  ModularSovereignShotgun_BR_CH5S4_Epic<public> := class<concrete>(entity) {}

  ModularSovereignShotgun_BR_CH5S4_Legendary<public> := class<concrete>(entity) {}

  ModularSovereignShotgun_BR_CH5S4_Rare<public> := class<concrete>(entity) {}

  ModularSovereignShotgun_BR_CH5S4_Uncommon<public> := class<concrete>(entity) {}

  ModularStrikerAR_BR_CH5S1_Common<public> := class<concrete>(entity) {}

  ModularStrikerAR_BR_CH5S1_Epic<public> := class<concrete>(entity) {}

  ModularStrikerAR_BR_CH5S1_Legendary<public> := class<concrete>(entity) {}

  ModularStrikerAR_BR_CH5S1_Rare<public> := class<concrete>(entity) {}

  ModularStrikerAR_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  ModularStrikerBurstRifle_BR_CH5S4_Common<public> := class<concrete>(entity) {}

  ModularStrikerBurstRifle_BR_CH5S4_Epic<public> := class<concrete>(entity) {}

  ModularStrikerBurstRifle_BR_CH5S4_Legendary<public> := class<concrete>(entity) {}

  ModularStrikerBurstRifle_BR_CH5S4_Rare<public> := class<concrete>(entity) {}

  ModularStrikerBurstRifle_BR_CH5S4_Uncommon<public> := class<concrete>(entity) {}

  ModularTacticalAssaultRifle_BR_CH5S2_Common<public> := class<concrete>(entity) {}

  ModularTacticalAssaultRifle_BR_CH5S2_Epic<public> := class<concrete>(entity) {}

  ModularTacticalAssaultRifle_BR_CH5S2_Legendary<public> := class<concrete>(entity) {}

  ModularTacticalAssaultRifle_BR_CH5S2_Rare<public> := class<concrete>(entity) {}

  ModularTacticalAssaultRifle_BR_CH5S2_Uncommon<public> := class<concrete>(entity) {}

  ModularThunderBurstSMG_BR_CH5S1_Common<public> := class<concrete>(entity) {}

  ModularThunderBurstSMG_BR_CH5S1_Epic<public> := class<concrete>(entity) {}

  ModularThunderBurstSMG_BR_CH5S1_Legendary<public> := class<concrete>(entity) {}

  ModularThunderBurstSMG_BR_CH5S1_Rare<public> := class<concrete>(entity) {}

  ModularThunderBurstSMG_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  ModularWarforgedAssaultRifle_BR_CH5S2_Common<public> := class<concrete>(entity) {}

  ModularWarforgedAssaultRifle_BR_CH5S2_Epic<public> := class<concrete>(entity) {}

  ModularWarforgedAssaultRifle_BR_CH5S2_Legendary<public> := class<concrete>(entity) {}

  ModularWarforgedAssaultRifle_BR_CH5S2_Rare<public> := class<concrete>(entity) {}

  ModularWarforgedAssaultRifle_BR_CH5S2_Uncommon<public> := class<concrete>(entity) {}

  ModularZeusHuntressDMR_BR_CH5S2_Mythic<public> := class<concrete>(entity) {}

  MontaguesModularNemesisAR_BR_CH5S1_Mythic<public> := class<concrete>(entity) {}

  MystGauntlets_BR_CH6S3_Epic<public> := class<concrete>(entity) {}

  NemesisAR_BR_CH7S2_Common<public> := class<concrete>(entity) {}

  NemesisAR_BR_CH7S2_Epic<public> := class<concrete>(entity) {}

  NemesisAR_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  NemesisAR_BR_CH7S2_Rare<public> := class<concrete>(entity) {}

  NemesisAR_BR_CH7S2_Uncommon<public> := class<concrete>(entity) {}

  NemesisAR_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  NightHawk_BR_CH2S5_Exotic<public> := class<concrete>(entity) {}

  NightRoseVeiledPrecisionSMG_BR_CH6S1_Mythic<public> := class<concrete>(entity) {}

  NishasModularStrikerAR_BR_CH5S1_Mythic<public> := class<concrete>(entity) {}

  NitroFists_BR_CH5S3_Epic<public> := class<concrete>(entity) {}

  OXRRifle_BR_CH6S4_Common<public> := class<concrete>(entity) {}

  OXRRifle_BR_CH6S4_Epic<public> := class<concrete>(entity) {}

  OXRRifle_BR_CH6S4_Legendary<public> := class<concrete>(entity) {}

  OXRRifle_BR_CH6S4_Mythic<public> := class<concrete>(entity) {}

  OXRRifle_BR_CH6S4_Rare<public> := class<concrete>(entity) {}

  OXRRifle_BR_CH6S4_Uncommon<public> := class<concrete>(entity) {}

  OceansBurstAssaultRifle_BR_CH2S3_Mythic<public> := class<concrete>(entity) {}

  OniShotgun_BR_CH6S1_Common<public> := class<concrete>(entity) {}

  OniShotgun_BR_CH6S1_Epic<public> := class<concrete>(entity) {}

  OniShotgun_BR_CH6S1_Legendary<public> := class<concrete>(entity) {}

  OniShotgun_BR_CH6S1_Rare<public> := class<concrete>(entity) {}

  OniShotgun_BR_CH6S1_Uncommon<public> := class<concrete>(entity) {}

  OrangePaintLauncher_BR_CH2S2_Rare<public> := class<concrete>(entity) {}

  OscarsFrenzyAutoShotgun_BR_CH7MS1_Mythic<public> := class<concrete>(entity) {}

  OscarsModularFrenzyAutoShotgun_BR_CH5S1_Mythic<public> := class<concrete>(entity) {}

  OutlawShotgun_BR_CH6S2_Common<public> := class<concrete>(entity) {}

  OutlawShotgun_BR_CH6S2_Epic<public> := class<concrete>(entity) {}

  OutlawShotgun_BR_CH6S2_Legendary<public> := class<concrete>(entity) {}

  OutlawShotgun_BR_CH6S2_Rare<public> := class<concrete>(entity) {}

  OutlawShotgun_BR_CH6S2_Uncommon<public> := class<concrete>(entity) {}

  # Overclocked8BitShotgun_BR_CH7S4_Exotic
  OverclockedEightBitShotgun_BR_CH7S4_Exotic<public> := class<concrete>(entity) {}

  OverclockedPulseRifle_BR_CH4S2_Mythic<public> := class<concrete>(entity) {}

  OverdrivePulseRifle_BR_CH7S2_Exotic<public> := class<concrete>(entity) {}

  OverdriveTacticalPistol_BR_CH7S1_Mythic<public> := class<concrete>(entity) {}

  OverpoweredPumpShotgun_BR_CH7S4_Exotic<public> := class<concrete>(entity) {}

  PinpointIronPumpShotgun_BR_CH7S1_Mythic<public> := class<concrete>(entity) {}

  Pistol_BR_CH4MS1_Common<public> := class<concrete>(entity) {}

  Pistol_BR_CH4MS1_Rare<public> := class<concrete>(entity) {}

  Pistol_BR_CH4MS1_Uncommon<public> := class<concrete>(entity) {}

  Pistol_BR_CH7S2_Common<public> := class<concrete>(entity) {}

  Pistol_BR_CH7S2_Epic<public> := class<concrete>(entity) {}

  Pistol_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  Pistol_BR_CH7S2_Rare<public> := class<concrete>(entity) {}

  Pistol_BR_CH7S2_Uncommon<public> := class<concrete>(entity) {}

  PlasmaBurstLaser_BR_CH6S2_Epic<public> := class<concrete>(entity) {}

  PlasmaCannon_BR_CH2S7_Legendary<public> := class<concrete>(entity) {}

  PrimalBow_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  PrimalFlameBow_BR_CH2S6_Epic<public> := class<concrete>(entity) {}

  PrimalFlameBow_BR_CH2S6_Legendary<public> := class<concrete>(entity) {}

  PrimalFlameBow_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  PrimalPistol_BR_CH2S6_Epic<public> := class<concrete>(entity) {}

  PrimalPistol_BR_CH2S6_Legendary<public> := class<concrete>(entity) {}

  PrimalPistol_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  PrimalPistol_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  PrimalRifle_BR_CH2S6_Epic<public> := class<concrete>(entity) {}

  PrimalRifle_BR_CH2S6_Legendary<public> := class<concrete>(entity) {}

  PrimalRifle_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  PrimalRifle_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  PrimalSMG_BR_CH2S6_Epic<public> := class<concrete>(entity) {}

  PrimalSMG_BR_CH2S6_Legendary<public> := class<concrete>(entity) {}

  PrimalSMG_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  PrimalSMG_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  PrimalShotgun_BR_CH2S6_Epic<public> := class<concrete>(entity) {}

  PrimalShotgun_BR_CH2S6_Legendary<public> := class<concrete>(entity) {}

  PrimalShotgun_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  PrimalShotgun_BR_CH2S6_Uncommon<public> := class<concrete>(entity) {}

  PrimalStinkBow_BR_CH2S6_Epic<public> := class<concrete>(entity) {}

  PrimalStinkBow_BR_CH2S6_Legendary<public> := class<concrete>(entity) {}

  PrimalStinkBow_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  PrimeShotgun_BR_CH3S3_Common<public> := class<concrete>(entity) {}

  PrimeShotgun_BR_CH3S3_Epic<public> := class<concrete>(entity) {}

  PrimeShotgun_BR_CH3S3_Legendary<public> := class<concrete>(entity) {}

  PrimeShotgun_BR_CH3S3_Mythic<public> := class<concrete>(entity) {}

  PrimeShotgun_BR_CH3S3_Rare<public> := class<concrete>(entity) {}

  PrimeShotgun_BR_CH3S3_Uncommon<public> := class<concrete>(entity) {}

  ProximityGrenadeLauncher_BR_CH1S9_Epic<public> := class<concrete>(entity) {}

  ProximityGrenadeLauncher_BR_CH1S9_Legendary<public> := class<concrete>(entity) {}

  PulseRifle_BR_CH2S7_Epic<public> := class<concrete>(entity) {}

  PulseRifle_BR_CH2S7_Legendary<public> := class<concrete>(entity) {}

  PulseRifle_BR_CH2S7_Rare<public> := class<concrete>(entity) {}

  PulseRifle_BR_CH7S2_Uncommon<public> := class<concrete>(entity) {}

  PumpDump_BR_CH6S2_Common<public> := class<concrete>(entity) {}

  PumpDump_BR_CH6S2_Epic<public> := class<concrete>(entity) {}

  PumpDump_BR_CH6S2_Legendary<public> := class<concrete>(entity) {}

  PumpDump_BR_CH6S2_Mythic<public> := class<concrete>(entity) {}

  PumpDump_BR_CH6S2_Rare<public> := class<concrete>(entity) {}

  PumpDump_BR_CH6S2_Uncommon<public> := class<concrete>(entity) {}

  PumpShotgun_BR_CH1S6_Epic<public> := class<concrete>(entity) {}

  PumpShotgun_BR_CH1S6_Legendary<public> := class<concrete>(entity) {}

  PumpShotgun_BR_CH2S1_Common<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use PumpShotgun_OG_CH1S1_Common instead." }
  # Deprecated. Please use PumpShotgun_OG_CH1S1_Common instead.
  PumpShotgun_BR_CH4MS1_Common<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use PumpShotgun_OG_CH1S6_Epic instead." }
  # Deprecated. Please use PumpShotgun_OG_CH1S6_Epic instead.
  PumpShotgun_BR_CH4MS1_Epic<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use PumpShotgun_OG_CH1S6_Legendary instead." }
  # Deprecated. Please use PumpShotgun_OG_CH1S6_Legendary instead.
  PumpShotgun_BR_CH4MS1_Legendary<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use PumpShotgun_OG_CH1S3_Rare instead." }
  # Deprecated. Please use PumpShotgun_OG_CH1S3_Rare instead.
  PumpShotgun_BR_CH4MS1_Rare<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use PumpShotgun_OG_CH1S1_Uncommon instead." }
  # Deprecated. Please use PumpShotgun_OG_CH1S1_Uncommon instead.
  PumpShotgun_BR_CH4MS1_Uncommon<public> := class<concrete>(entity) {}

  PumpShotgun_BR_CH7S4_Epic<public> := class<concrete>(entity) {}

  PumpShotgun_BR_CH7S4_Legendary<public> := class<concrete>(entity) {}

  PumpShotgun_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  PumpShotgun_BR_PreSeason_Uncommon<public> := class<concrete>(entity) {}

  PumpShotgun_OG_CH1S1_Common<public> := class<concrete>(entity) {}

  PumpShotgun_OG_CH1S1_Uncommon<public> := class<concrete>(entity) {}

  PumpShotgun_OG_CH1S3_Rare<public> := class<concrete>(entity) {}

  PumpShotgun_OG_CH1S6_Epic<public> := class<concrete>(entity) {}

  PumpShotgun_OG_CH1S6_Legendary<public> := class<concrete>(entity) {}

  PumpkinLauncher_BR_CH1S1_Epic<public> := class<concrete>(entity) {}

  PumpkinLauncher_BR_CH1S1_Legendary<public> := class<concrete>(entity) {}

  PumpkinLauncher_BR_CH1S1_Rare<public> := class<concrete>(entity) {}

  PumpkinLauncher_BR_CH2S1_Uncommon<public> := class<concrete>(entity) {}

  PumpkinLauncher_BR_CH6S4_Epic<public> := class<concrete>(entity) {}

  PumpkinLauncher_BR_CH6S4_Legendary<public> := class<concrete>(entity) {}

  PumpkinLauncher_BR_CH6S4_Rare<public> := class<concrete>(entity) {}

  PurplePaintLauncher_BR_CH2S2_Rare<public> := class<concrete>(entity) {}

  QuadLauncher_BR_CH1S6_Epic<public> := class<concrete>(entity) {}

  QuadLauncher_BR_CH1S6_Legendary<public> := class<concrete>(entity) {}

  RailGun_BR_CH2S7_Epic<public> := class<concrete>(entity) {}

  RailGun_BR_CH2S7_Legendary<public> := class<concrete>(entity) {}

  RailGun_BR_CH2S7_Rare<public> := class<concrete>(entity) {}

  RangerAssaultRifle_BR_CH3S1_Common<public> := class<concrete>(entity) {}

  RangerAssaultRifle_BR_CH3S1_Epic<public> := class<concrete>(entity) {}

  RangerAssaultRifle_BR_CH3S1_Legendary<public> := class<concrete>(entity) {}

  RangerAssaultRifle_BR_CH3S1_Mythic<public> := class<concrete>(entity) {}

  RangerAssaultRifle_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  RangerAssaultRifle_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  RangerPistol_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  RangerShotgun_BR_CH3S2_Common<public> := class<concrete>(entity) {}

  RangerShotgun_BR_CH3S2_Epic<public> := class<concrete>(entity) {}

  RangerShotgun_BR_CH3S2_Legendary<public> := class<concrete>(entity) {}

  RangerShotgun_BR_CH3S2_Rare<public> := class<concrete>(entity) {}

  RangerShotgun_BR_CH3S2_Uncommon<public> := class<concrete>(entity) {}

  RapidFireSMG_BR_CH2S2_Rare<public> := class<concrete>(entity) {}

  RapidFireSMG_BR_CH2S2_Uncommon<public> := class<concrete>(entity) {}

  RapidFireSMG_BR_CH2S3_Common<public> := class<concrete>(entity) {}

  RapidFireSMG_BR_CH2S3_Epic<public> := class<concrete>(entity) {}

  RapidFireSMG_BR_CH2S3_Legendary<public> := class<concrete>(entity) {}

  RapidFireSMG_BR_CH3S4_Mythic<public> := class<concrete>(entity) {}

  RazsExplosiveBow_BR_CH2S6_Mythic<public> := class<concrete>(entity) {}

  ReacherExtendingShotgun_BR_CH7S3_Mythic<public> := class<concrete>(entity) {}

  ReaperModularSniperRifle_BR_CH5S1_Epic<public> := class<concrete>(entity) {}

  ReaperModularSniperRifle_BR_CH5S1_Legendary<public> := class<concrete>(entity) {}

  ReaperModularSniperRifle_BR_CH5S1_Rare<public> := class<concrete>(entity) {}

  ReaperModularSniperRifle_BR_CH5S1_Uncommon<public> := class<concrete>(entity) {}

  ReaperSniperRifle_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  ReaperSniperRifle_BR_CH7S4_Epic<public> := class<concrete>(entity) {}

  ReaperSniperRifle_BR_CH7S4_Rare<public> := class<concrete>(entity) {}

  ReaperSniperRifle_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  ReconBow_BR_CH7S2_Exotic<public> := class<concrete>(entity) {}

  ReconScanner_BR_CH2S7_Rare<public> := class<concrete>(entity) {}

  Recycler_BR_CH2S6_Epic<public> := class<concrete>(entity) {}

  Recycler_BR_CH2S6_Legendary<public> := class<concrete>(entity) {}

  Recycler_BR_CH2S6_Rare<public> := class<concrete>(entity) {}

  RedEyeAssaultRifle_BR_CH4S1_Common<public> := class<concrete>(entity) {}

  RedEyeAssaultRifle_BR_CH4S1_Epic<public> := class<concrete>(entity) {}

  RedEyeAssaultRifle_BR_CH4S1_Legendary<public> := class<concrete>(entity) {}

  RedEyeAssaultRifle_BR_CH4S1_Rare<public> := class<concrete>(entity) {}

  RedEyeAssaultRifle_BR_CH4S1_Uncommon<public> := class<concrete>(entity) {}

  ReliksMKAlphaAssaultRifle_BR_CH4S2_Mythic<public> := class<concrete>(entity) {}

  Revolver_BR_CH1S9_Epic<public> := class<concrete>(entity) {}

  Revolver_BR_CH1S9_Legendary<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use Revolver_OG_CH1S1_Common instead." }
  # Deprecated. Please use Revolver_OG_CH1S1_Common instead.
  Revolver_BR_CH4MS1_Common<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use Revolver_OG_CH1S1_Epic instead." }
  # Deprecated. Please use Revolver_OG_CH1S1_Epic instead.
  Revolver_BR_CH4MS1_Epic<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use Revolver_OG_CH1S1_Legendary instead." }
  # Deprecated. Please use Revolver_OG_CH1S1_Legendary instead.
  Revolver_BR_CH4MS1_Legendary<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use Revolver_OG_CH1S1_Rare instead." }
  # Deprecated. Please use Revolver_OG_CH1S1_Rare instead.
  Revolver_BR_CH4MS1_Rare<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use Revolver_OG_CH1S1_Uncommon instead." }
  # Deprecated. Please use Revolver_OG_CH1S1_Uncommon instead.
  Revolver_BR_CH4MS1_Uncommon<public> := class<concrete>(entity) {}

  Revolver_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  Revolver_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  Revolver_BR_PreSeason_Uncommon<public> := class<concrete>(entity) {}

  Revolver_OG_CH1S1_Common<public> := class<concrete>(entity) {}

  Revolver_OG_CH1S1_Epic<public> := class<concrete>(entity) {}

  Revolver_OG_CH1S1_Legendary<public> := class<concrete>(entity) {}

  Revolver_OG_CH1S1_Rare<public> := class<concrete>(entity) {}

  Revolver_OG_CH1S1_Uncommon<public> := class<concrete>(entity) {}

  RingmastersModularBoomBolt_BR_CH5S3_Mythic<public> := class<concrete>(entity) {}

  RipsawLauncher_BR_CH3S3_Rare<public> := class<concrete>(entity) {}

  RocketDrill_BR_CH6S2_Epic<public> := class<concrete>(entity) {}

  RocketLauncher_BR_CH2S1_Common<public> := class<concrete>(entity) {}

  RocketLauncher_BR_CH2S1_Uncommon<public> := class<concrete>(entity) {}

  RocketLauncher_BR_PreSeason_Epic<public> := class<concrete>(entity) {}

  RocketLauncher_BR_PreSeason_Legendary<public> := class<concrete>(entity) {}

  RocketLauncher_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  RocketRam_BR_CH4S4_Rare<public> := class<concrete>(entity) {}

  ScopedAssaultRifle_BR_CH2S4_Epic<public> := class<concrete>(entity) {}

  ScopedAssaultRifle_BR_CH2S4_Legendary<public> := class<concrete>(entity) {}

  ScopedAssaultRifle_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  ScopedAssaultRifle_BR_PreSeason_Uncommon<public> := class<concrete>(entity) {}

  ScopedBurstSMG_BR_CH4S4_Common<public> := class<concrete>(entity) {}

  ScopedBurstSMG_BR_CH4S4_Epic<public> := class<concrete>(entity) {}

  ScopedBurstSMG_BR_CH4S4_Legendary<public> := class<concrete>(entity) {}

  ScopedBurstSMG_BR_CH4S4_Rare<public> := class<concrete>(entity) {}

  ScopedBurstSMG_BR_CH4S4_Uncommon<public> := class<concrete>(entity) {}

  ScopedRevolver_BR_CH1S7_Epic<public> := class<concrete>(entity) {}

  ScopedRevolver_BR_CH1S7_Legendary<public> := class<concrete>(entity) {}

  SemiAutoPistol_BR_CH2S1_Epic<public> := class<concrete>(entity) {}

  SemiAutoPistol_BR_CH2S1_Legendary<public> := class<concrete>(entity) {}

  SemiAutoPistol_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  SemiAutoPistol_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  SemiAutoPistol_BR_PreSeason_Uncommon<public> := class<concrete>(entity) {}

  SemiAutoSniperRifle_BR_CH2S2_Epic<public> := class<concrete>(entity) {}

  SemiAutoSniperRifle_BR_CH2S2_Legendary<public> := class<concrete>(entity) {}

  SemiAutoSniperRifle_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  SemiAutoSniperRifle_BR_PreSeason_Uncommon<public> := class<concrete>(entity) {}

  SemiAutoSuppressedPistol_BR_CH1S2_Epic<public> := class<concrete>(entity) {}

  SemiAutoSuppressedPistol_BR_CH1S2_Rare<public> := class<concrete>(entity) {}

  SemiAutoSuppressedPistol_BR_CH3S1_Legendary<public> := class<concrete>(entity) {}

  SemiAutoSuppressedPistol_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  SentinelPumpShotgun_BR_CH6S1_Common<public> := class<concrete>(entity) {}

  SentinelPumpShotgun_BR_CH6S1_Epic<public> := class<concrete>(entity) {}

  SentinelPumpShotgun_BR_CH6S1_Legendary<public> := class<concrete>(entity) {}

  SentinelPumpShotgun_BR_CH6S1_Rare<public> := class<concrete>(entity) {}

  SentinelPumpShotgun_BR_CH6S1_Uncommon<public> := class<concrete>(entity) {}

  SevenClusterCannon_BR_CH7S2_Epic<public> := class<concrete>(entity) {}

  SevenClusterCannon_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  SevenPowerGloves_BR_CH7S2_Epic<public> := class<concrete>(entity) {}

  ShadowMidasDrumGun_BR_CH2S4_Mythic<public> := class<concrete>(entity) {}

  ShadowTracker_BR_CH2S5_Exotic<public> := class<concrete>(entity) {}

  SharpToothShotgun_BR_CH4S3_Epic<public> := class<concrete>(entity) {}

  SharpToothShotgun_BR_CH4S3_Legendary<public> := class<concrete>(entity) {}

  SharpToothShotgun_BR_CH4S3_Rare<public> := class<concrete>(entity) {}

  SharpToothShotgun_BR_CH4S3_Uncommon<public> := class<concrete>(entity) {}

  ShockwaveHammer_BR_CH4S1_Epic<public> := class<concrete>(entity) {}

  ShockwaveLauncher_BR_CH2S8_Legendary<public> := class<concrete>(entity) {}

  ShockwaveLauncher_BR_CH6S4_Epic<public> := class<concrete>(entity) {}

  ShogunXsFireOniMask_BR_CH6S1_Mythic<public> := class<concrete>(entity) {}

  SidearmPistol_BR_CH3S1_Common<public> := class<concrete>(entity) {}

  SidearmPistol_BR_CH3S1_Epic<public> := class<concrete>(entity) {}

  SidearmPistol_BR_CH3S1_Legendary<public> := class<concrete>(entity) {}

  SidearmPistol_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  SidearmPistol_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  SidewaysMinigun_BR_CH2S8_Common<public> := class<concrete>(entity) {}

  SidewaysMinigun_BR_CH2S8_Epic<public> := class<concrete>(entity) {}

  SidewaysMinigun_BR_CH2S8_Legendary<public> := class<concrete>(entity) {}

  SidewaysMinigun_BR_CH2S8_Mythic<public> := class<concrete>(entity) {}

  SidewaysMinigun_BR_CH2S8_Rare<public> := class<concrete>(entity) {}

  SidewaysMinigun_BR_CH2S8_Uncommon<public> := class<concrete>(entity) {}

  SidewaysRifle_BR_CH2S8_Common<public> := class<concrete>(entity) {}

  SidewaysRifle_BR_CH2S8_Epic<public> := class<concrete>(entity) {}

  SidewaysRifle_BR_CH2S8_Legendary<public> := class<concrete>(entity) {}

  SidewaysRifle_BR_CH2S8_Mythic<public> := class<concrete>(entity) {}

  SidewaysRifle_BR_CH2S8_Rare<public> := class<concrete>(entity) {}

  SidewaysRifle_BR_CH2S8_Uncommon<public> := class<concrete>(entity) {}

  SidewaysScythe_BR_CH2S8_Common<public> := class<concrete>(entity) {}

  SidewaysScythe_BR_CH2S8_Epic<public> := class<concrete>(entity) {}

  SidewaysScythe_BR_CH2S8_Legendary<public> := class<concrete>(entity) {}

  SidewaysScythe_BR_CH2S8_Mythic<public> := class<concrete>(entity) {}

  SidewaysScythe_BR_CH2S8_Rare<public> := class<concrete>(entity) {}

  SidewaysScythe_BR_CH2S8_Uncommon<public> := class<concrete>(entity) {}

  SixShooter_BR_CH1S6_Epic<public> := class<concrete>(entity) {}

  SixShooter_BR_CH1S6_Rare<public> := class<concrete>(entity) {}

  SixShooter_BR_CH1S6_Uncommon<public> := class<concrete>(entity) {}

  SixShooter_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  SkyesAssaultRifle_BR_CH2S2_Mythic<public> := class<concrete>(entity) {}

  SlonesBurstAssaultRifle_BR_CH2S8_Mythic<public> := class<concrete>(entity) {}

  SlonesPulseRifle_BR_CH2S7_Mythic<public> := class<concrete>(entity) {}

  SlonesStrikerBurstRifle_BR_CH3S2_Mythic<public> := class<concrete>(entity) {}

  SnowballLauncher_BR_CH1S2_Epic<public> := class<concrete>(entity) {}

  SnowballLauncher_BR_CH1S2_Legendary<public> := class<concrete>(entity) {}

  SnowballLauncher_BR_CH1S2_Rare<public> := class<concrete>(entity) {}

  SnowballLauncher_BR_CH2S1_Uncommon<public> := class<concrete>(entity) {}

  SovereignShotgun_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  SovereignShotgun_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  SovereignShotgun_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  SovereignShotgun_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  SovereignShotgun_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  SovereignSniper_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  SpireAssassinsPrimalShotgun_BR_CH2S6_Mythic<public> := class<concrete>(entity) {}

  SpireAssassinsRecycler_BR_CH2S6_Mythic<public> := class<concrete>(entity) {}

  SpireGuardiansPrimalAssaultRifle_BR_CH2S6_Mythic<public> := class<concrete>(entity) {}

  SpireRifle_BR_CH6S3_Common<public> := class<concrete>(entity) {}

  SpireRifle_BR_CH6S3_Epic<public> := class<concrete>(entity) {}

  SpireRifle_BR_CH6S3_Legendary<public> := class<concrete>(entity) {}

  SpireRifle_BR_CH6S3_Rare<public> := class<concrete>(entity) {}

  SpireRifle_BR_CH6S3_Uncommon<public> := class<concrete>(entity) {}

  # Module import path: /Fortnite.com/Weapons/StarWars
  (/Fortnite.com/Weapons:)StarWars<public> := module {
    @available { MinUploadedAtFNVersion := 4020 }
    A280CFEBlasterRifle_V1_Common<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    A280CFEBlasterRifle_V1_Epic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    A280CFEBlasterRifle_V1_Legendary<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    A280CFEBlasterRifle_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    A280CFEBlasterRifle_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    A280CFEBlasterRifle_V1_Uncommon<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    ACPScatterBlaster_V1_Common<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    ACPScatterBlaster_V1_Epic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    ACPScatterBlaster_V1_Legendary<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    ACPScatterBlaster_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    ACPScatterBlaster_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    ACPScatterBlaster_V1_Uncommon<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    AmbanSniperRifle_InfiniteAmmo_V1_Mythic<public> := class<concrete>(entity) {}

    using { /Verse.org/Native }
    using { /Verse.org/SceneGraph }
    @available { MinUploadedAtFNVersion := 4020 }
    AmbanSniperRifle_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    BARMST12ScatterBlaster_V1_Common<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    BARMST12ScatterBlaster_V1_Epic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    BARMST12ScatterBlaster_V1_Legendary<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    BARMST12ScatterBlaster_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    BARMST12ScatterBlaster_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    BARMST12ScatterBlaster_V1_Uncommon<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CA87JawaScatterBlaster_V1_Common<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CA87JawaScatterBlaster_V1_Epic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CA87JawaScatterBlaster_V1_Legendary<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CA87JawaScatterBlaster_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CA87JawaScatterBlaster_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CA87JawaScatterBlaster_V1_Uncommon<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CR2Blaster_V1_Common<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CR2Blaster_V1_Epic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CR2Blaster_V1_Legendary<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CR2Blaster_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CR2Blaster_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    CR2Blaster_V1_Uncommon<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DC15BlasterRifle_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DL44BlasterPistol_V1_Common<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DL44BlasterPistol_V1_Epic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DL44BlasterPistol_V1_Legendary<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DL44BlasterPistol_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DL44BlasterPistol_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DL44BlasterPistol_V1_Uncommon<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DLT19BlasterRifle_V1_Common<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DLT19BlasterRifle_V1_Epic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DLT19BlasterRifle_V1_Legendary<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DLT19BlasterRifle_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DLT19BlasterRifle_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    DLT19BlasterRifle_V1_Uncommon<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    E11BlasterRifle_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    F11DBlaster_V1_Common<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    F11DBlaster_V1_Epic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    F11DBlaster_V1_Legendary<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    F11DBlaster_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    F11DBlaster_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    F11DBlaster_V1_Uncommon<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Awareness as a weapon item. Must be equipped to use.
    ForcePowerAwareness_Weapon_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Distraction as a weapon item. Must be equipped to use.
    ForcePowerDistraction_Weapon_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Heal as a weapon item. Must be equipped to use.
    ForcePowerHeal_Weapon_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Lightning as a weapon item. Must be equipped to use.
    ForcePowerLightning_Weapon_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Pull as a weapon item. Must be equipped to use.
    ForcePowerPull_Weapon_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Push as a weapon item. Must be equipped to use.
    ForcePowerPush_Weapon_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Saber Throw as a weapon item. Must be equipped to use.
    ForcePowerSaberThrow_Weapon_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Shield as a weapon item. Must be equipped to use.
    ForcePowerShield_Weapon_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Throw as a weapon item. Must be equipped to use.
    ForcePowerThrow_Weapon_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    # Force Mind Trick as a weapon item. Must be equipped to use.
    ForcePowerTrick_Weapon_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    IQA11MarksmanBlasterRifle_V1_Common<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    IQA11MarksmanBlasterRifle_V1_Epic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    IQA11MarksmanBlasterRifle_V1_Legendary<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    IQA11MarksmanBlasterRifle_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    IQA11MarksmanBlasterRifle_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    IQA11MarksmanBlasterRifle_V1_Uncommon<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    LightsaberJediPadawanA_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    LightsaberJediPadawanB_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    LightsaberJediTraining_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    LightsaberKenobi_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    LightsaberRen_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    LightsaberRey_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    LightsaberSithApprentice_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    LightsaberSkywalker_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    LightsaberVader_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    LightsaberWindu_V1<public><native> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    ThermalImploder_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    ThermalImploder_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WESTAR34BlasterPistols_V1_Common<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WESTAR34BlasterPistols_V1_Epic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WESTAR34BlasterPistols_V1_Legendary<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WESTAR34BlasterPistols_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WESTAR34BlasterPistols_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WESTAR34BlasterPistols_V1_Uncommon<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WookieeBowcaster_V1_Common<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WookieeBowcaster_V1_Epic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WookieeBowcaster_V1_Legendary<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WookieeBowcaster_V1_Mythic<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WookieeBowcaster_V1_Rare<public> := class<concrete>(entity) {}

    @available { MinUploadedAtFNVersion := 4020 }
    WookieeBowcaster_V1_Uncommon<public> := class<concrete>(entity) {}
  }

  # Module import path: /Fortnite.com/Weapons/StarWars
  (/Fortnite.com/Weapons:)StarWars<public> := module {
    using { /Verse.org/SceneGraph }
    DarthVadersLightsaber_V1_Mythic<public> := class<concrete>(entity) {}

    JediPadawanLightsaberBlue_V1_Mythic<public> := class<concrete>(entity) {}

    JediPadawanLightsaberGreen_V1_Mythic<public> := class<concrete>(entity) {}

    JediTrainingLightsaber_V1_Mythic<public> := class<concrete>(entity) {}

    KyloRensLightsaber_V1_Mythic<public> := class<concrete>(entity) {}

    LukesBlueLightsaber_V1_Mythic<public> := class<concrete>(entity) {}

    LukesGreenLightsaber_V1_Mythic<public> := class<concrete>(entity) {}

    MaceWindusLightsaber_V1_Mythic<public> := class<concrete>(entity) {}

    ObiWansLightsaber_V1_Mythic<public> := class<concrete>(entity) {}

    ReysLightsaber_V1_Mythic<public> := class<concrete>(entity) {}

    SithApprenticeLightsaber_V1_Mythic<public> := class<concrete>(entity) {}
  }

  StickyGrenadeLauncher_BR_CH4S4_Epic<public> := class<concrete>(entity) {}

  StickyGrenadeLauncher_BR_CH4S4_Legendary<public> := class<concrete>(entity) {}

  StingerSMG_BR_CH3S1_Common<public> := class<concrete>(entity) {}

  StingerSMG_BR_CH3S1_Epic<public> := class<concrete>(entity) {}

  StingerSMG_BR_CH3S1_Legendary<public> := class<concrete>(entity) {}

  StingerSMG_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  StingerSMG_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  StormScoutSniperRifle_BR_CH1S9_Epic<public> := class<concrete>(entity) {}

  StormScoutSniperRifle_BR_CH1S9_Legendary<public> := class<concrete>(entity) {}

  StormScout_BR_CH2S5_Exotic<public> := class<concrete>(entity) {}

  StrikerAR_BR_CH6MS2_Common<public> := class<concrete>(entity) {}

  StrikerAR_BR_CH6MS2_Epic<public> := class<concrete>(entity) {}

  StrikerAR_BR_CH6MS2_Legendary<public> := class<concrete>(entity) {}

  StrikerAR_BR_CH6MS2_Rare<public> := class<concrete>(entity) {}

  StrikerAR_BR_CH6MS2_Uncommon<public> := class<concrete>(entity) {}

  StrikerAR_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  StrikerBurstRifle_BR_CH3S2_Common<public> := class<concrete>(entity) {}

  StrikerBurstRifle_BR_CH3S2_Epic<public> := class<concrete>(entity) {}

  StrikerBurstRifle_BR_CH3S2_Legendary<public> := class<concrete>(entity) {}

  StrikerBurstRifle_BR_CH3S2_Mythic<public> := class<concrete>(entity) {}

  StrikerBurstRifle_BR_CH3S2_Rare<public> := class<concrete>(entity) {}

  StrikerBurstRifle_BR_CH3S2_Uncommon<public> := class<concrete>(entity) {}

  StrikerBurstRifle_BR_CH7S4_Epic<public> := class<concrete>(entity) {}

  StrikerBurstRifle_BR_CH7S4_Legendary<public> := class<concrete>(entity) {}

  StrikerBurstRifle_BR_CH7S4_Rare<public> := class<concrete>(entity) {}

  StrikerPumpShotgun_BR_CH3S1_Common<public> := class<concrete>(entity) {}

  StrikerPumpShotgun_BR_CH3S1_Epic<public> := class<concrete>(entity) {}

  StrikerPumpShotgun_BR_CH3S1_Legendary<public> := class<concrete>(entity) {}

  StrikerPumpShotgun_BR_CH3S1_Mythic<public> := class<concrete>(entity) {}

  StrikerPumpShotgun_BR_CH3S1_Rare<public> := class<concrete>(entity) {}

  StrikerPumpShotgun_BR_CH3S1_Uncommon<public> := class<concrete>(entity) {}

  SubmachineGun_BR_CH1S5_Common<public> := class<concrete>(entity) {}

  SubmachineGun_BR_CH1S5_Rare<public> := class<concrete>(entity) {}

  SubmachineGun_BR_CH1S5_Uncommon<public> := class<concrete>(entity) {}

  SubmachineGun_BR_CH2S1_Epic<public> := class<concrete>(entity) {}

  SubmachineGun_BR_CH2S1_Legendary<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use SubmachineGun_OG_CH1S1_Common instead." }
  # Deprecated. Please use SubmachineGun_OG_CH1S1_Common instead.
  SubmachineGun_BR_CH4MS1_Common<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use SubmachineGun_OG_CH1S1_Rare instead." }
  # Deprecated. Please use SubmachineGun_OG_CH1S1_Rare instead.
  SubmachineGun_BR_CH4MS1_Rare<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use SubmachineGun_OG_CH1S1_Uncommon instead." }
  # Deprecated. Please use SubmachineGun_OG_CH1S1_Uncommon instead.
  SubmachineGun_BR_CH4MS1_Uncommon<public> := class<concrete>(entity) {}

  SubmachineGun_BR_CH4S2_Epic<public> := class<concrete>(entity) {}

  SubmachineGun_BR_CH4S2_Legendary<public> := class<concrete>(entity) {}

  SubmachineGun_OG_CH1S1_Common<public> := class<concrete>(entity) {}

  SubmachineGun_OG_CH1S1_Rare<public> := class<concrete>(entity) {}

  SubmachineGun_OG_CH1S1_Uncommon<public> := class<concrete>(entity) {}

  SuperShredder_BR_CH7S2_Epic<public> := class<concrete>(entity) {}

  SuperShredder_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  SuperShredder_BR_CH7S2_Rare<public> := class<concrete>(entity) {}

  SuppressedAssaultRifle_BR_CH1S5_Epic<public> := class<concrete>(entity) {}

  SuppressedAssaultRifle_BR_CH1S5_Legendary<public> := class<concrete>(entity) {}

  SuppressedAssaultRifle_BR_CH2S2_Rare<public> := class<concrete>(entity) {}

  SuppressedAssaultRifle_BR_CH6MS2_Common<public> := class<concrete>(entity) {}

  SuppressedAssaultRifle_BR_CH6MS2_Uncommon<public> := class<concrete>(entity) {}

  SuppressedPistol_BR_CH4S4_Common<public> := class<concrete>(entity) {}

  SuppressedPistol_BR_CH4S4_Epic<public> := class<concrete>(entity) {}

  SuppressedPistol_BR_CH4S4_Legendary<public> := class<concrete>(entity) {}

  SuppressedPistol_BR_CH4S4_Rare<public> := class<concrete>(entity) {}

  SuppressedPistol_BR_CH4S4_Uncommon<public> := class<concrete>(entity) {}

  SuppressedPistol_BR_CH6S2_Mythic<public> := class<concrete>(entity) {}

  SuppressedSniperRifle_BR_CH1S7_Epic<public> := class<concrete>(entity) {}

  SuppressedSniperRifle_BR_CH1S7_Legendary<public> := class<concrete>(entity) {}

  SuppressedSniperRifle_BR_CH2S2_Rare<public> := class<concrete>(entity) {}

  SuppressedSubmachineGun_BR_CH3S4_Epic<public> := class<concrete>(entity) {}

  SuppressedSubmachineGun_BR_CH3S4_Legendary<public> := class<concrete>(entity) {}

  SuppressedSubmachineGun_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  SuppressedSubmachineGun_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  SuppressedSubmachineGun_BR_PreSeason_Uncommon<public> := class<concrete>(entity) {}

  SurgefireSMG_BR_CH6S1_Common<public> := class<concrete>(entity) {}

  SurgefireSMG_BR_CH6S1_Epic<public> := class<concrete>(entity) {}

  SurgefireSMG_BR_CH6S1_Legendary<public> := class<concrete>(entity) {}

  SurgefireSMG_BR_CH6S1_Rare<public> := class<concrete>(entity) {}

  SurgefireSMG_BR_CH6S1_Uncommon<public> := class<concrete>(entity) {}

  SurgicalBurstRifle_BR_CH7S3_Common<public> := class<concrete>(entity) {}

  SurgicalBurstRifle_BR_CH7S3_Epic<public> := class<concrete>(entity) {}

  SurgicalBurstRifle_BR_CH7S3_Legendary<public> := class<concrete>(entity) {}

  SurgicalBurstRifle_BR_CH7S3_Rare<public> := class<concrete>(entity) {}

  SurgicalBurstRifle_BR_CH7S3_Uncommon<public> := class<concrete>(entity) {}

  Swarmstrike_BR_CH6S4_Epic<public> := class<concrete>(entity) {}

  Swarmstrike_BR_CH6S4_Legendary<public> := class<concrete>(entity) {}

  SweeperShotgun_BR_CH6S4_Common<public> := class<concrete>(entity) {}

  SweeperShotgun_BR_CH6S4_Epic<public> := class<concrete>(entity) {}

  SweeperShotgun_BR_CH6S4_Legendary<public> := class<concrete>(entity) {}

  SweeperShotgun_BR_CH6S4_Mythic<public> := class<concrete>(entity) {}

  SweeperShotgun_BR_CH6S4_Rare<public> := class<concrete>(entity) {}

  SweeperShotgun_BR_CH6S4_Uncommon<public> := class<concrete>(entity) {}

  TNTinasKaBoomBow_BR_CH2S2_Mythic<public> := class<concrete>(entity) {}

  TacticalAssaultRifle_BR_CH1S9_Epic<public> := class<concrete>(entity) {}

  TacticalAssaultRifle_BR_CH1S9_Legendary<public> := class<concrete>(entity) {}

  TacticalAssaultRifle_BR_CH1S9_Rare<public> := class<concrete>(entity) {}

  TacticalAssaultRifle_BR_CH4S1_Common<public> := class<concrete>(entity) {}

  TacticalAssaultRifle_BR_CH4S1_Uncommon<public> := class<concrete>(entity) {}

  TacticalAssaultRifle_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  TacticalAssaultRifle_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  TacticalAssaultRifle_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  TacticalAssaultRifle_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  TacticalAssaultRifle_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  TacticalDMR_BR_CH4S4_Common<public> := class<concrete>(entity) {}

  TacticalDMR_BR_CH4S4_Epic<public> := class<concrete>(entity) {}

  TacticalDMR_BR_CH4S4_Legendary<public> := class<concrete>(entity) {}

  TacticalDMR_BR_CH4S4_Rare<public> := class<concrete>(entity) {}

  TacticalDMR_BR_CH4S4_Uncommon<public> := class<concrete>(entity) {}

  TacticalPistol_BR_CH4S1_Common<public> := class<concrete>(entity) {}

  TacticalPistol_BR_CH4S1_Epic<public> := class<concrete>(entity) {}

  TacticalPistol_BR_CH4S1_Legendary<public> := class<concrete>(entity) {}

  TacticalPistol_BR_CH4S1_Mythic<public> := class<concrete>(entity) {}

  TacticalPistol_BR_CH4S1_Rare<public> := class<concrete>(entity) {}

  TacticalPistol_BR_CH4S1_Uncommon<public> := class<concrete>(entity) {}

  TacticalPistol_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  TacticalPistol_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  TacticalPistol_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  TacticalPistol_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  TacticalPistol_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  TacticalShotgun_BR_CH1S9_Epic<public> := class<concrete>(entity) {}

  TacticalShotgun_BR_CH1S9_Legendary<public> := class<concrete>(entity) {}

  TacticalShotgun_BR_CH6MS2_Epic<public> := class<concrete>(entity) {}

  TacticalShotgun_BR_CH6MS2_Legendary<public> := class<concrete>(entity) {}

  TacticalShotgun_BR_PreSeason_Common<public> := class<concrete>(entity) {}

  TacticalShotgun_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  TacticalShotgun_BR_PreSeason_Uncommon<public> := class<concrete>(entity) {}

  TacticalSubmachineGun_BR_CH1SX_Legendary<public> := class<concrete>(entity) {}

  TacticalSubmachineGun_BR_PreSeason_Epic<public> := class<concrete>(entity) {}

  TacticalSubmachineGun_BR_PreSeason_Rare<public> := class<concrete>(entity) {}

  TacticalSubmachineGun_BR_PreSeason_Uncommon<public> := class<concrete>(entity) {}

  TheAgelessChampionsExCaliberRifle_BR_CH4S1_Mythic<public> := class<concrete>(entity) {}

  TheAgelessChampionsShockwaveHammer_BR_CH4S1_Mythic<public> := class<concrete>(entity) {}

  TheBigChill_BR_CH2S5_Exotic<public> := class<concrete>(entity) {}

  TheDub_BR_CH2S5_Exotic<public> := class<concrete>(entity) {}

  TheFoundationsMKSevenAssaultRifle_BR_CH3S1_Mythic<public> := class<concrete>(entity) {}

  TheFoundationsRiftRifle_BR_CH7S2_Exotic<public> := class<concrete>(entity) {}

  TheKneecapper_BR_CH6S2_Epic<public> := class<concrete>(entity) {}

  TheMachinistsModularCombatAssaultRifle_BR_CH5S3_Mythic<public> := class<concrete>(entity) {}

  TheVoidbladesBurstRifle_BR_CH7S3_Mythic<public> := class<concrete>(entity) {}

  ThermalDMR_BR_CH4S3_Common<public> := class<concrete>(entity) {}

  ThermalDMR_BR_CH4S3_Epic<public> := class<concrete>(entity) {}

  ThermalDMR_BR_CH4S3_Legendary<public> := class<concrete>(entity) {}

  ThermalDMR_BR_CH4S3_Mythic<public> := class<concrete>(entity) {}

  ThermalDMR_BR_CH4S3_Rare<public> := class<concrete>(entity) {}

  ThermalDMR_BR_CH4S3_Uncommon<public> := class<concrete>(entity) {}

  ThermalScopedAssaultRifle_BR_CH1S4_Epic<public> := class<concrete>(entity) {}

  ThermalScopedAssaultRifle_BR_CH1S4_Legendary<public> := class<concrete>(entity) {}

  ThornesScopedBurstSMG_BR_CH4S4_Mythic<public> := class<concrete>(entity) {}

  ThornesVampiricBlade_BR_CH4S4_Mythic<public> := class<concrete>(entity) {}

  ThunderBurstSMG_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  ThunderShotgun_BR_CH4S1_Common<public> := class<concrete>(entity) {}

  ThunderShotgun_BR_CH4S1_Epic<public> := class<concrete>(entity) {}

  ThunderShotgun_BR_CH4S1_Legendary<public> := class<concrete>(entity) {}

  ThunderShotgun_BR_CH4S1_Rare<public> := class<concrete>(entity) {}

  ThunderShotgun_BR_CH4S1_Uncommon<public> := class<concrete>(entity) {}

  TowHookCannon_BR_CH5S3_Rare<public> := class<concrete>(entity) {}

  Trouble_BR_CH6S4_Exotic<public> := class<concrete>(entity) {}

  TwinHammerShotguns_BR_CH7S1_Common<public> := class<concrete>(entity) {}

  TwinHammerShotguns_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  TwinHammerShotguns_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  TwinHammerShotguns_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  TwinHammerShotguns_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  TwinMagAssaultRifle_BR_CH4S4_Common<public> := class<concrete>(entity) {}

  TwinMagAssaultRifle_BR_CH4S4_Epic<public> := class<concrete>(entity) {}

  TwinMagAssaultRifle_BR_CH4S4_Legendary<public> := class<concrete>(entity) {}

  TwinMagAssaultRifle_BR_CH4S4_Rare<public> := class<concrete>(entity) {}

  TwinMagAssaultRifle_BR_CH4S4_Uncommon<public> := class<concrete>(entity) {}

  TwinMagSMG_BR_CH4S1_Common<public> := class<concrete>(entity) {}

  TwinMagSMG_BR_CH4S1_Epic<public> := class<concrete>(entity) {}

  TwinMagSMG_BR_CH4S1_Legendary<public> := class<concrete>(entity) {}

  TwinMagSMG_BR_CH4S1_Rare<public> := class<concrete>(entity) {}

  TwinMagSMG_BR_CH4S1_Uncommon<public> := class<concrete>(entity) {}

  TwinSiphonShotguns_BR_CH7S2_Exotic<public> := class<concrete>(entity) {}

  TwinfireAutoShotgun_BR_CH6S1_Common<public> := class<concrete>(entity) {}

  TwinfireAutoShotgun_BR_CH6S1_Epic<public> := class<concrete>(entity) {}

  TwinfireAutoShotgun_BR_CH6S1_Legendary<public> := class<concrete>(entity) {}

  TwinfireAutoShotgun_BR_CH6S1_Rare<public> := class<concrete>(entity) {}

  TwinfireAutoShotgun_BR_CH6S1_Uncommon<public> := class<concrete>(entity) {}

  TwoShotShotgun_BR_CH3S3_Common<public> := class<concrete>(entity) {}

  TwoShotShotgun_BR_CH3S3_Epic<public> := class<concrete>(entity) {}

  TwoShotShotgun_BR_CH3S3_Legendary<public> := class<concrete>(entity) {}

  TwoShotShotgun_BR_CH3S3_Mythic<public> := class<concrete>(entity) {}

  TwoShotShotgun_BR_CH3S3_Rare<public> := class<concrete>(entity) {}

  TwoShotShotgun_BR_CH3S3_Uncommon<public> := class<concrete>(entity) {}

  TyphoonBlade_BR_CH6S1_Epic<public> := class<concrete>(entity) {}

  TyphoonBlade_BR_CH6S1_Mythic<public> := class<concrete>(entity) {}

  UnstableBow_BR_CH2S6_Exotic<public> := class<concrete>(entity) {}

  UnstableFrostfireShotgun_BR_CH6S3_Exotic<public> := class<concrete>(entity) {}

  UnstableThunderclapDMR_BR_CH6S3_Exotic<public> := class<concrete>(entity) {}

  UnstableVoltageBurstPistol_BR_CH6S3_Exotic<public> := class<concrete>(entity) {}

  UnstableYoinkShotgun_BR_CH6S3_Exotic<public> := class<concrete>(entity) {}

  ValeriasModularHyperSMG_BR_CH5S1_Mythic<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use SurgicalBurstRifle_BR_CH7S3_Common instead." }
  # Deprecated. Please use SurgicalBurstRifle_BR_CH7S3_Common instead.
  VanguardBurstRifle_BR_CH7S3_Common<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use SurgicalBurstRifle_BR_CH7S3_Epic instead." }
  # Deprecated. Please use SurgicalBurstRifle_BR_CH7S3_Epic instead.
  VanguardBurstRifle_BR_CH7S3_Epic<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use SurgicalBurstRifle_BR_CH7S3_Legendary instead." }
  # Deprecated. Please use SurgicalBurstRifle_BR_CH7S3_Legendary instead.
  VanguardBurstRifle_BR_CH7S3_Legendary<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use SurgicalBurstRifle_BR_CH7S3_Rare instead." }
  # Deprecated. Please use SurgicalBurstRifle_BR_CH7S3_Rare instead.
  VanguardBurstRifle_BR_CH7S3_Rare<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use SurgicalBurstRifle_BR_CH7S3_Uncommon instead." }
  # Deprecated. Please use SurgicalBurstRifle_BR_CH7S3_Uncommon instead.
  VanguardBurstRifle_BR_CH7S3_Uncommon<public> := class<concrete>(entity) {}

  Vector7DMR_BR_CH7S2_Epic<public> := class<concrete>(entity) {}

  Vector7DMR_BR_CH7S2_Legendary<public> := class<concrete>(entity) {}

  Vector7DMR_BR_CH7S2_Rare<public> := class<concrete>(entity) {}

  VeiledPrecisionSMG_BR_CH6S1_Common<public> := class<concrete>(entity) {}

  VeiledPrecisionSMG_BR_CH6S1_Epic<public> := class<concrete>(entity) {}

  VeiledPrecisionSMG_BR_CH6S1_Legendary<public> := class<concrete>(entity) {}

  VeiledPrecisionSMG_BR_CH6S1_Rare<public> := class<concrete>(entity) {}

  VeiledPrecisionSMG_BR_CH6S1_Uncommon<public> := class<concrete>(entity) {}

  VeiledPrecisionSMG_Ballistic_V1_Common<public> := class<concrete>(entity) {}

  VengefulSniperRifle_BR_CH7S1_Epic<public> := class<concrete>(entity) {}

  VengefulSniperRifle_BR_CH7S1_Legendary<public> := class<concrete>(entity) {}

  VengefulSniperRifle_BR_CH7S1_Rare<public> := class<concrete>(entity) {}

  VengefulSniperRifle_BR_CH7S1_Uncommon<public> := class<concrete>(entity) {}

  WoodStakeShotgun_BR_CH4S4_Epic<public> := class<concrete>(entity) {}

  WoodStakeShotgun_BR_CH4S4_Legendary<public> := class<concrete>(entity) {}

  WoodStakeShotgun_BR_CH4S4_Rare<public> := class<concrete>(entity) {}

  WreckerRevolver_BR_CH6S4_Common<public> := class<concrete>(entity) {}

  WreckerRevolver_BR_CH6S4_Epic<public> := class<concrete>(entity) {}

  WreckerRevolver_BR_CH6S4_Legendary<public> := class<concrete>(entity) {}

  WreckerRevolver_BR_CH6S4_Rare<public> := class<concrete>(entity) {}

  WreckerRevolver_BR_CH6S4_Uncommon<public> := class<concrete>(entity) {}

  YuleTroopersHoloRushSMG_BR_CH7S1_Mythic<public> := class<concrete>(entity) {}

  @deprecated { Message := "Please use Zapotron_OG_CH1S2_Legendary instead." }
  # Deprecated. Please use Zapotron_OG_CH1S2_Legendary instead.
  Zapotron_OG_CH1S1_Legendary<public> := class<concrete>(entity) {}

  Zapotron_OG_CH1S2_Legendary<public> := class<concrete>(entity) {}

  ZygAndChoppysRayGun_BR_CH2S7_Mythic<public> := class<concrete>(entity) {}
}
