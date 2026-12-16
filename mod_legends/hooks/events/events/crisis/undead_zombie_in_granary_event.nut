::mods_hookExactClass("events/events/crisis/undead_zombie_in_granary_event", function (o) {
	local create = o.create;
	o.create = function () {
		create();
		::Legends.Screens.hook(this, "D", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_79.png[/img]You decide to solve this wiederganger problem as though it were facing you in the field. %dude% kicks the front door down and stabs the first thing %they_dude% sees. The undead corpse lurches, the momentum bending its body over the blade. And then you see it: blood slowly running down the metal. As the mercenary steps back, the light reveals that the corpse is not an undead body, but a simple boy. He\'s gargling, eyes wide, hands shaking against his wound.%SPEECH_ON%I... I was just playing...%SPEECH_OFF%The sellsword wrenches an arm back and withdraws %their_dude% weapon. The boy collapses. You turn to the peasant man. He holds his hands up.%SPEECH_ON%I had... I had no idea! He was making noises! He kept, I heard... growling! There was so much growling, I don\'t...%SPEECH_OFF%The man falls to his knees. You look at the boy who is beyond help, his skin going paler by the second as ropes of crimson splurge from his wounds. You shake your head and tell the men to get back on the road before anything bad comes of the scene.";
		});
		::Legends.Screens.hook(this, "E", function (_screen) {
			_screen.Text = "[img]gfx/ui/events/event_79.png[/img]You send %dude% into the granary to handle it. %They_dude% claps %their_dude% shoulders to loosen up.%SPEECH_ON%One dead wiederganger coming right up.%SPEECH_OFF%The sellsword kicks the door in and rushes through. There\'s the din of fighting and a flash of light hits the metal of the mercenary\'s weapon as %they_dude% works through the darkness and evil. A moment later, %they_dude% steps back out, wiping sweat from %their_dude% forehead.%SPEECH_ON%Done. Blood on some of the food, but you can just eat around that.%SPEECH_OFF%You turn to the peasant and hold your hand out. He begrudgingly hands you a small purse of crowns.%SPEECH_ON%Thank you... mercenary.%SPEECH_OFF%";
		});
	}
});
