///|
#derive(Eq, Debug, ToJson(style="legacy"), FromJson(style="legacy"))
pub(all) enum GameEvent {
  DamageApplied(source~ : String, target~ : String, amount~ : Int32)
  SkillActivated(actor~ : String, skill~ : String, mp_cost~ : Int32)
}

///|
#derive(Eq, Debug, ToJson(style="legacy"), FromJson(style="legacy"))
pub(all) enum GameRejection {
  ActorNotFound
  ActorDead
  InsufficientMP
  TargetNotFound
  InvalidAmount
}
