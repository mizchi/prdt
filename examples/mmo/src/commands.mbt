///|
#derive(Eq, Debug, ToJson(style="legacy"), FromJson(style="legacy"))
pub(all) enum GameCommand {
  Damage(source~ : String, target~ : String, amount~ : Int32)
  UseSkill(actor~ : String, skill~ : String, mp_cost~ : Int32)
}

///|
/// Tick phase order. This is a game-semantic choice, not a physical order:
/// damage resolves before skills, so a lethal hit in the same tick makes a
/// concurrent skill `Rejected(ActorDead)`.
pub fn phase_of(command : GameCommand) -> Int32 {
  match command {
    Damage(..) => 0
    UseSkill(..) => 1
  }
}
