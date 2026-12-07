defmodule BotArmyLibraryIntelligence do
  @moduledoc """
  Shared intelligence code for the Bot Army, lifted out of the bridge.

  The bridge was a 6,837-line module answering 146 subjects, and the
  intelligence half of it — a blackboard of falsifiable claims, a falsifier, a
  decision ledger, a governor — was the largest part that had nothing to do with
  GTD, RPG or the graph. This library is where that code goes when it is moved.

  It is deliberately a library and not a bot. The subject contract stays where
  it is (`bridge.nexus.intelligence.*`), answered by the bridge; nothing on the
  wire changes when a module lands here. That is the whole point of moving the
  code before moving the subjects: the boundary gets proven while the wire is
  still free to stay put.

  See `elixir_bots/.scratch/decouple-bridge-services/01-the-subject-contract.md`
  for the 35 subjects, their reply shapes, their consumers, and why the ad
  system turned out not to be in the bridge at all.

  ## Modules

    * `BotArmyLibraryIntelligence.Blackboard` — theories and evidence in NATS KV,
      with standing computed from the evidence attached to each claim.
  """

  @doc "The bucket the board lives in, for a caller that wants to check the wiring."
  def blackboard_bucket, do: BotArmyLibraryIntelligence.Blackboard.bucket()
end
