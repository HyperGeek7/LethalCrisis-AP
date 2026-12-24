from dataclasses import dataclass

from Options import Choice, PerGameCommonOptions, Toggle


class GoalRank(Choice):
    """
    Which stage must be beaten to complete the game?

    True End: 17B
    Normal End: 16
    Clarino is Dead: 9
    """
    display_name = "Goal"
    option_true_end = (25 * 10) + 5
    option_normal_end = (16 * 10) + 5
    option_clarino_is_dead = (9 * 10) + 5
    default = option_true_end


class ShuffleStartingEquipment(Toggle):
    """
    Start with a random Blade, Assault, Shot, and Charge
    """

    display_name = "Shuffle Starting Equipment"
    default = Toggle.option_false


class ApplicationsAtMaxLevel(Toggle):
    """
    All applications start at max level
    """

    display_name = "Applications Start at Max Level"
    default = Toggle.option_false

class ScoreRanksRequireChain(Toggle):
    """
    Score ranks require access to a chaining weapon to be considered in logic
    """

    display_name = "Score ranks require chaining weapon"
    default = Toggle.option_false

class UgsSafetyRules(Toggle):
    """
    Add rules that ensure the UnexpectedGenreShift strats will be viable
    """

    # I'm hesitant to hardcode my own strats in, since I'm not convinced
    # they're "requirements" in any real sense, just what I've had success
    # with.
    # On the other hand, Kalieum's manual used pretty similar rules,
    # and I routinely find myself wondering if I can even clear certain ranks
    # when actually playing the game.
    # Seems reasonable to add them as a toggleable safety net.

    display_name = "UGS Safety Rules"
    default = Toggle.option_false

class ExcludeStage14BARank(Toggle):
    """
    Exclude Stage 14B's A Rank from randomized locations
    """

    # This particular rank feels absurdly difficult to me.
    # Like, get every other rank in the game and still throw dozens
    # of attempts at it hard. That's _probably_ just me being bad,
    # but since I'm not really anticipating anyone else playing this
    # world, I'm adding an option to kick this stage out. So there.
    display_name = "Exclude Stage 14B's A Rank"


@dataclass
class LethalCrisisOptions(PerGameCommonOptions):
    goal: GoalRank
    ugs_safety_rules: UgsSafetyRules
    score_ranks_require_chain: ScoreRanksRequireChain
    shuffle_starting_equipment: ShuffleStartingEquipment
    applications_at_max_level: ApplicationsAtMaxLevel
    exclude_stage_14b_a_rank: ExcludeStage14BARank
