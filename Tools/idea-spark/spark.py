"""Idea spark: prints random game seeds in the shape "VERB a THING, but TWIST (feel)".

Why this shape: the games people call inventive usually began as a toy verb (roll, squirt,
tilt, herd), not as a theme or a genre. A bare random noun gives a theme; a verb plus an
everyday thing plus one odd rule gives something you can picture your hands doing.

Usage:
    python spark.py              # 12 seeds, random
    python spark.py -n 30        # 30 seeds
    python spark.py --seed 42    # repeat a run (the seed is printed every time)
    python spark.py --verb roll  # hold one deck still and vary the others
    python spark.py --thing magnet
"""

from __future__ import annotations

import argparse
import random

VERBS = [
    "roll", "squirt", "stack", "stretch", "fold", "pour", "inflate", "peel", "launch", "sweep",
    "stick", "magnetize", "swing", "bounce", "stamp", "shake", "tilt", "pump", "wind up", "zip",
    "knead", "slice", "blow on", "drag", "fling", "herd", "juggle", "balance", "scoop", "tie",
    "thread", "flip", "squeeze", "crank", "sort", "stir", "pop", "hammer", "spin", "plug in",
    "unroll", "tow", "catch", "grow", "shrink", "melt", "freeze", "glue", "shear", "wrap",
    "fill", "drain", "bend", "reel in", "slingshot", "carry", "stuff", "knock over", "untangle",
    "ride", "feed", "wake up", "hide", "stamp on", "trade places with", "copy", "echo",
]

THINGS = [
    "a garden hose", "a vending machine", "a shopping cart", "an umbrella", "a conveyor belt",
    "an elevator", "bubble wrap", "a tape measure", "a magnet", "the laundry", "a mailbox",
    "a traffic cone", "a balloon", "an ice cube", "a lawn sprinkler", "a zipper", "a rubber band",
    "sticky notes", "a pizza box", "a skateboard", "the fridge", "a drain", "a ladder", "a kite",
    "a sponge", "a candle", "a backpack", "a bathtub", "a ceiling fan", "a trampoline", "a slinky",
    "jelly", "a snow globe", "a clock", "a rope", "a bucket", "a hammock", "popcorn", "a toaster",
    "a parachute", "dominoes", "a marble", "a spring", "your shadow", "an echo", "the wind",
    "a puddle", "moss", "an anthill", "a beehive", "a spider web", "a tide pool", "a cloud",
    "a volcano", "a glacier", "tree roots", "a lighthouse", "a ferris wheel", "a car wash",
    "a drawbridge", "a windmill", "a water tower", "a crane", "a tunnel", "a snowplow",
    "a bouncy castle", "a claw machine", "a pinball table", "a fish tank", "a bird feeder",
    "a compost heap", "a chimney", "a weather vane", "a paper plane", "a jack-in-the-box",
    "a music box", "a flashlight", "a doorbell", "a pop-up tent", "a sleeping bag",
]

TWISTS = [
    "you can't jump", "you are tiny", "everything is upside down", "it only works while you move",
    "two players share one body", "the whole world is made of it", "it grows every time you use it",
    "you can only push, never pull", "gravity follows you", "time moves only when you move",
    "your tool is alive and has opinions", "sound is how you see", "there is one button",
    "the floor is the enemy", "you are the level", "bigger means slower",
    "everything is tied together by one rope", "the map folds like paper",
    "everything you touch sticks to you", "the lights are off", "the timer is a melting candle",
    "a crowd copies whatever you do", "you play as the tool, not the person",
    "it must never touch the ground", "you can only see through a camera",
    "the thing you chase is also chasing you", "nothing can be destroyed, only moved",
    "what you build is what you ride", "it runs out, and you refill it from the world",
    "the smallest player is the strongest", "the weather decides the rules",
    "you leave a trail that never fades", "every action has to be undone on the way back",
    "it happens on the ceiling", "a giant is watching", "you have to keep it secret",
    "it gets heavier the longer you hold it", "your friends are the obstacles",
    "the world is a single room that keeps changing", "you can swap places with anything you see",
]

FEELS = [
    "satisfying", "sneaky", "mischievous", "powerful", "cozy", "clumsy and funny", "tense",
    "proud", "greedy", "curious", "giddy", "calm", "showing off",
]


def pick(deck: list[str], fixed: str | None, rng: random.Random) -> str:
    if fixed:
        matches = [item for item in deck if fixed.lower() in item.lower()]
        return rng.choice(matches) if matches else fixed
    return rng.choice(deck)


def main() -> None:
    parser = argparse.ArgumentParser(description="Print random game seeds.")
    parser.add_argument("-n", type=int, default=12, help="how many seeds (default 12)")
    parser.add_argument("--seed", type=int, default=None, help="repeat a run")
    parser.add_argument("--verb", default=None, help="hold the verb still")
    parser.add_argument("--thing", default=None, help="hold the thing still")
    parser.add_argument("--twist", default=None, help="hold the twist still")
    args = parser.parse_args()

    seed = args.seed if args.seed is not None else random.SystemRandom().randrange(1_000_000)
    rng = random.Random(seed)
    print(f"seed {seed}")
    for index in range(1, args.n + 1):
        verb = pick(VERBS, args.verb, rng)
        thing = pick(THINGS, args.thing, rng)
        twist = pick(TWISTS, args.twist, rng)
        feel = rng.choice(FEELS)
        print(f"{index:>2}. {verb.capitalize()} {thing}, but {twist}. ({feel})")


if __name__ == "__main__":
    main()
