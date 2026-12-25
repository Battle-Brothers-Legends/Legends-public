::Const.World.Scaling.Arena <- {};
::Const.World.Scaling.Arena.StrongerEnemiesDay <- 50;

::Const.World.Scaling.AI <- {};
::Const.World.Scaling.AI.LegendsCorruptionAdvancedAIDay <- 100;

::Const.World.Scaling.Beasts.LegendsAlpNightmareScaleDay1 <- 20;
::Const.World.Scaling.Beasts.LegendsAlpNightmareScaleDay2 <- 40;
::Const.World.Scaling.Beasts.LegendsAlpNightmareScaleDay3 <- 50;
::Const.World.Scaling.Beasts.LegendsAlpNightmareScaleDay4 <- 75;
::Const.World.Scaling.Beasts.LegendsAlpNightmareScaleDay5 <- 100;
::Const.World.Scaling.Beasts.LegendsAlpShadowMDefIncreaseDay <- 150;
::Const.World.Scaling.Beasts.LegendsBasiliskHeadhunterDay <- 35;
::Const.World.Scaling.Beasts.LegendsBasiliskEscapeArtistDay <- 50;
::Const.World.Scaling.Beasts.LegendsBearDamageIncreaseDay <- 90;
::Const.World.Scaling.Beasts.LegendsBearDamageIncreaseDay2 <- 190;
::Const.World.Scaling.Beasts.LegendsGreenwoodSchratMeleeSkillIncreaseDay <- 250;
::Const.World.Scaling.Beasts.LegendsHyenaEnragedDodgeDay <- 100;
::Const.World.Scaling.Beasts.LegendsSpiderClusterDamageIncreaseDay <- 25;
::Const.World.Scaling.Beasts.LegendsSpiderClusterStatIncreaseDay2 <- 50;
::Const.World.Scaling.Beasts.LegendsSpiderDamageIncreaseDay <- 30;
::Const.World.Scaling.Beasts.LegendsUnholdDamageIncreaseDay2 <- 190;
::Const.World.Scaling.Beasts.LegendsStollwurmStatIncreaseDay <- 170;
::Const.World.Scaling.Beasts.getDistanceScaling <- function (_tile, _multiplier = 1.0) {
    _multiplier *= ::Const.World.Scaling.getDistanceToHumanSettlements(_tile) / 14.0;
    return ::Math.maxf(0.7, ::Math.minf(1.5, _multiplier)); // legends beasts set multiplier to 2.0
}

::Const.World.Scaling.Brigands.LegendsRabbleDefIncreaseDay <- 40; // do they even spawn then?
::Const.World.Scaling.Brigands.LegendsBanditExecutionerSwordDay <- 60;

::Const.World.Scaling.Barbarians.LegendsMarauderPillagerNewPerksDay <- 60;

::Const.World.Scaling.Goblins.LegendsAmbusherHeavyBowDay <- 60;
::Const.World.Scaling.Goblins.LegendDirewolfRiderHarrierDay <- 80;
::Const.World.Scaling.Goblins.LegendsFighterMeleeSkillIncreaseDay <- 100;

::Const.World.Scaling.Nomads.LegendsManhunterBetterArmorDay <- 18;
::Const.World.Scaling.Nomads.LegendsManhunterVeteranBetterArmorDay <- 50;
::Const.World.Scaling.Nomads.LegendsOutlawDodgeDay <- 40;
::Const.World.Scaling.Nomads.LegendsSlinger2HSlingDay <- 30;
::Const.World.Scaling.Nomads.LegendsSlingerBetterArmorDay <- 40;

::Const.World.Scaling.AncientDead.LegionaryPolearmSpecDay = 30;
::Const.World.Scaling.AncientDead.HonorGuardPolearmSpecDay = 30;
::Const.World.Scaling.AncientDead.LegendsSkeletonShieldSpecDay <- 60;

::Const.World.Scaling.Orcs.LegendsOrcHighStatIncreaseDay <- 200;
::Const.World.Scaling.Orcs.LegendsOrcWarlordInspiringPresenceDay <- 150;
::Const.World.Scaling.Orcs.LegendsOrcTyrantInspiringPresenceDay <- 150;

::Const.World.Scaling.Undead.LegendsUndeadHighMDefIncreaseDay <- 140;

::Const.World.Scaling.UndeadMummies <- {};
::Const.World.Scaling.UndeadMummies.LegendsMummyPolearmSpecDay <- 100;

::Const.World.Scaling.getDistanceScaling <- function (_tile, _isAttacker = false) {
    // attackers distance scaling is reduced until day 100
    local attacker_mult = _isAttacker ? ::Math.minf(1.0, ::World.getTime().Days / 100.0) : 1.0;
    return ::Math.maxf(1.0, ::Const.World.Scaling.getDistanceToHumanSettlements(_tile) / 14.0 * attacker_mult);
}

::Const.World.Scaling.getCampDistanceScaling <- @(_tile) 1.0 + 1.5 * ::Math.pow((::Math.maxf(::Const.World.Scaling.getDistanceToHumanSettlements(_tile), 12) - 12) / 52, 0.5);

::Const.World.Scaling.getDistanceToHumanSettlements <- function (_tile) {
    local settlements = ::World.EntityManager.getSettlements();
    local dist = 1000;

    foreach (s in settlements) {
        local d = _tile.getDistanceTo(s.getTile());

        if (d < dist) {
            dist = d;
        }
    }
    return dist;
}
