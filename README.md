# The Mirror World #

## Summary ##

**A paragraph-length pitch for your game.**
After a long day, you see a ghastly version of you in the mirror who says he needs your help. 
He’s stuck on the other side of the mirror and wants to get out! Only you can help him buy the 
stuff necessary to create the conditions for him to come back. On your way to the store, you find 
many obstacles blocking your way. Certain objects are impossible to pass in your world, but the 
stranger is willing to help you out a bit. By extending some of his consciousness to you, you can 
see into his world and get him to pass through objects and solve puzzles for you. Soon it becomes 
clear that the stranger is not as innocent as he seems. He transforms into a bat, and may or may 
not have taken a bite out of the cashier.

## Project Resources

[Web-playable version of your game.](https://zens159.itch.io/the-mirror-world)
[Trailer](https://youtube.com)  
[Press Kit](https://dopresskit.com/)
[Proposal: make your own copy of the linked doc.](https://docs.google.com/document/d/18O3xWwfZC6x8XCrTep02gv_Cj9EGQRY0rFJ__9EROKo/edit?usp=sharing)

## Gameplay Explanation ##

The game has four playable levels:
- House
- Outside gate area
- 4-way lost forest
- Maze

When you start the game, you are expected to walk around the starting house and interact with the various objects with prompts in the house.

After you get past the house level, you can now swap between the normal world and the mirror world by pressing F.
Your mirror world self can also turn into a bat by pressing E to fly over gaps.

In the outside gate area, you must find the key to unlock the gate that leads to the next level by using your mirror self to assist you.

In the 4-way lost forest, you have to use the clues you learn to find out the right path sequence to take.

In the maze, you must get out before the timer reaches zero.

After you complete the maze, you will reach the ending cutscene.

**Add it here if you did work that should be factored into your grade but does not fit easily into the prescribed roles! Please include links to resources and descriptions of game-related material that does not fit into roles here.**

# External Code, Ideas, and Structure #

If your project contains code that 1) your team did not write, and 2) does not fit cleanly into a role, please document it in this section. Please include the author of the code, where to find the code, and note which scripts, folders, or other files comprise the external contribution. Additionally, include the license for the external code that permits you to use it. You do not need to include the license for code provided by the instruction team.

If you used tutorials or other intellectual guidance to create aspects of your project, include reference to that information as well.

# Team Member Contributions

## Xavier Gonzalez

### UI and Input (Main Role)

- Built the title screen ([`title_screen.gd`](scripts/title_screen.gd), [`title_screen.tscn`](scenes/title_screen.tscn)).
- Created a reusable dialogue box ([`dialogue_box.gd`](scripts/dialogue_box.gd)) and area-based dialogue triggers ([`dialogue_trigger.gd`](scripts/dialogue_trigger.gd)).
- Connected the interact input to dialogue events defined in the level JSON files in [`dialogue/`](dialogue/).

### Player Onboarding and Tutorial Design (Sub-Role)

- Added a proximity prompt to show when an object can be interacted with ([`interact_prompt.tscn`](scenes/interact_prompt.tscn)).

### Contributions outside of roles

- Integrated the separate level scenes and fixed a camera selector bug that prevented the forest level from working correctly.
- Updated the scene loader to keep the player instance persistent while changing levels ([`scene_loader.gd`](scripts/scene_loader.gd)).

### Competency Claim: Code Standards and Review [Developed]

**GitHub Username:** [@xnarwhals](https://github.com/xnarwhals)

**Relevant Game System(s):** Dialogue, interaction input, and scene integration

#### Claim

I am claiming Developed in Code Standards and Review for organizing the dialogue and interaction features into components with clear responsibilities. Dialogue presentation and event flow are handled by [`dialogue_box.gd`](scripts/dialogue_box.gd), world interaction is handled by [`dialogue_trigger.gd`](scripts/dialogue_trigger.gd), and dialogue content is stored separately in level JSON files. I also integrated the separate level scenes and fixed a camera selector issue affecting the forest level.

#### Technical Approach

I kept dialogue presentation, event data, and world interaction separate. The dialogue box loads event definitions from JSON, validates their structure, and handles paging, queuing, and one-time events. A trigger detects when the player enters its area and, on the interact action, asks the dialogue box to start the configured event. This lets a scene select an event without embedding its dialogue text in the trigger script.

- [`dialogue_box.gd`](scripts/dialogue_box.gd) loads event data and manages dialogue state.
- [`dialogue_trigger.gd`](scripts/dialogue_trigger.gd) connects player proximity and interaction input to dialogue events.
- [`dialogue/level_1.json`](dialogue/level_1.json) and the other level files hold the dialogue content.

#### Development and Iteration

I built the flow around reusable triggers and level-specific dialogue data so the same interaction behavior could be used with different events. While integrating the levels, I also corrected a camera selector issue that interfered with the forest scene. This required keeping the scene connections and shared interaction flow aligned as the separate scenes were brought together.

#### Testing and Evaluation

The interaction path is inspectable in the implementation: when the player enters a trigger area, the prompt appears and the interact action then requests the configured dialogue event. The dialogue box rejects unknown event IDs and prevents a one-time event from being replayed after it has been seen.

#### Your Contribution

I implemented the dialogue and trigger flow, connected it to the level dialogue data, and integrated the separate scenes while fixing the forest camera selector issue. The work uses Godot's scene, input, signal, and JSON resource systems.

#### Supporting Evidence

- [`dialogue_box.gd`](scripts/dialogue_box.gd) — event loading, paging, queueing, and one-time event handling.
- [`dialogue_trigger.gd`](scripts/dialogue_trigger.gd) — proximity and interact input behavior.
- [`dialogue/`](dialogue/) — level dialogue event data.
- [`scenes/forest.tscn`](scenes/forest.tscn) — forest level scene integration.

### Competency Claim: Game Systems [Mastery]

**GitHub Username:** [@xnarwhals](https://github.com/xnarwhals)

**Relevant Game System(s):** Dialogue system and world interaction

#### Claim

I am claiming Mastery in Game Systems for building a dialogue system that is simple to use from the levels and structured to support additional events and behavior. Dialogue content is data-driven, triggers request events by ID, and the dialogue box manages the shared runtime flow. This seperation makes it possible to add or change dialogue without duplicating the display and interaction logic.

#### Technical Approach

Each level’s JSON file defines dialogue events, their pages, whether they can run more than once, and optional hooks for event start or finish. [`dialogue_box.gd`](scripts/dialogue_box.gd) loads these definitions and validates the event data. It displays pages, queues events when dialogue is already active, tracks one-time events, and emits signals as events start, change pages, and finish. [`dialogue_trigger.gd`](scripts/dialogue_trigger.gd) only needs an event ID: when the player is in range and presses interact, it requests that event from the dialogue box.

This design keeps the trigger, dialogue content, dialogue presentation, and game responses loosely coupled. The existing hook path can also connect dialogue completion to scene changes, as shown by the `cut_hair_and_fade_to_black` hook in the dialogue box.

#### Development and Iteration

I designed the dialogue system to be straightforward to expand and integrate with other game features. Keeping event content in JSON means level dialogue can be edited independently from the UI script. Reusable triggers let different objects request different events, and the event signals and hooks provide connection points for other systems. I used this shared flow for the dialogue events across the level files rather than implementing separate dialogue behavior in each scene.

#### Testing and Evaluation

The implementation handles multiple cases in the same event flow: invalid dialogue data is reported, unknown event IDs are rejected, duplicate active or queued events are ignored, one-time events are tracked, and new events wait in a queue while another dialogue is open. These behaviors are implemented in [`dialogue_box.gd`](scripts/dialogue_box.gd), while trigger proximity and input are handled in [`dialogue_trigger.gd`](scripts/dialogue_trigger.gd). The separation makes the dialogue system easier to extend without changing every scene that uses it.

#### Your Contribution

I designed and implemented the dialogue box and trigger integration, organized the dialogue content into level JSON files, and connected interaction prompts and input to the event flow. The system uses Godot's JSON resources, signals, input actions, and scene tree.

#### Supporting Evidence

- [`dialogue_box.gd`](scripts/dialogue_box.gd) — dialogue runtime, event validation, queues, signals, and hooks.
- [`dialogue_trigger.gd`](scripts/dialogue_trigger.gd) — world trigger and interaction input.
- [`scenes/dialogue_box.tscn`](scenes/dialogue_box.tscn) — dialogue interface scene.
- [`scenes/interact_prompt.tscn`](scenes/interact_prompt.tscn) — interaction prompt.
- [`dialogue/`](dialogue/) — dialogue content organized by level.

This section be repeated once for each team member. Each team member should provide their name and GitHub user information.

The general structure is 
```
## Team Member 1
### Main Role
	Brief explanation of the role and the scope of work.
### Sub-Role
	Brief explanation of the sub-role and the scope of work.
### Contributions outside of roles.
	Documentation for contributions to the project outside of the main and sub-roles.
### Joint contributions.
	What did you do that was genuinely developed in a group fashion.

###Claim 1 [Area] [Level]
	See the template below.
###Claim 2 [Area] [Level]
	See the template below.
... 

Team Member 2
  ...
...
```



# Template for Claims

The purpose of a competency claim is to demonstrate what you
know and what you are able to do as a gameplay programmer. 
The work you did, your reasoning about that work, and the
process by which you arrived at your implementation are all
of interest to the instruction team.

A good claim is grounded in the work you did over the course
of the project. Make liberal use of the history of your
repository. Links to earlier versions of your code, changes
between versions, discussions with your teammates, and the
resolution of issues are particularly useful. Don't make us
hunt through your repository to find evidence of your work.

You may use the same game system as the basis for multiple
competency claims as long as each claim demonstrates a
distinct competency.

The questions are meant to guide your writing; you do not need
to answer each one individually. Not all questions will be
relevant to all claims.

Be concise sand provide few well-explained technical decisions with
good supporting evidence.

```
### Competency Claim: [Name of Competency] [Level]

**GitHub Username:**   
**Relevant Game System(s):**  

#### Claim

What competency are you claiming? Briefly describe the work you
did on the game that demonstrates this competency. Be specific
about what you are claiming to know and be able to do.

#### Technical Approach

Describe the problem you were trying to solve and how you went
about solving it.

- What were the gameplay and technical considerations?
- What techniques, algorithms, data structures, or software
  design patterns did you make use of?
- Why did you choose this approach? What other approaches did
  you consider?
- How does your work fit into the other systems of the game?

Include links to the relevant portions of the codebase as part
of your explanation. Use links to specific lines of code,
functions, scenes, and resources where appropriate.

#### Development and Iteration

Describe the evolution of your work over the course of the
project. The final implementation is only part of what we are
interested in here. How did you arrive at it?

Some things worth discussing:

- Your initial approach to the problem.
- Problems you encountered and how you went about solving them.
- Changes to your implementation and the reasoning behind them.
- Approaches that did not work out.
- Changes made as a result of playtesting or feedback from
  your teammates.
- Refactoring and integration with other game systems.

Make liberal use of links to commits, comparisons between
commits, pull requests, issues, prototypes, and other artifacts
of your development process. Explain what is of interest in
each of the things you link to.

#### Testing and Evaluation

How do you know your implementation works? Does it accomplish
what you wanted it to from both a technical and a game design
perspective?

Include evidence of testing, debugging, and/or playtesting.
Discuss any interesting edge cases, shortcomings of your
implementation, or problems that remain unsolved.

### Your Contribution

Be clear about what work was yours, particularly when working
on a system with other members of your team.

Identify any significant use of existing code, engine
functionality, third-party libraries, tutorials, or generative
AI. What did you make use of and what did you have to figure
out or implement yourself?

#### Supporting Evidence

Include any additional evidence that would be useful in
assessing your claim that has not already been linked above.

- [Link] - Description of what this demonstrates.
- [Link] - Description of what this demonstrates.
- [Link] - Description of what this demonstrates.
```


# Example Claims

## Competency Claim: Design Patterns Developed

### Claim

I am claiming Developed in Design Patterns for my use of the
Command pattern in our player combat system. I adapted the
pattern from our first exercise to handle attacks that can
be initiated by either player input or enemy AI.

### Technical Approach

Initially, our player controller handled movement, input,
and attacks. As we started implementing different weapons,
the player controller became difficult to work with. Adding
a weapon meant adding more conditionals to the input handling
code.

I made use of the Command pattern from Exercise 1 to separate
the request for an attack from its execution. Each weapon
provides its own attack command, which is executed by the
character's combat controller.

- [AttackCommand](scripts/combat/attack_command.gd)
- [MeleeAttackCommand](scripts/combat/melee_attack_command.gd)
- [RangedAttackCommand](scripts/combat/ranged_attack_command.gd)
- [CombatController](scripts/combat/combat_controller.gd)

This allowed our AI programmer to use the same attack
commands for enemies without having to make separate
implementations of the attacks.

### Development and Iteration

My [original player controller](LINK_TO_COMMIT) handled
attacks directly. This worked fine when we only had a sword,
but became cumbersome when we added the bow.

In my [first implementation of the Command pattern](LINK_TO_COMMIT),
I created a separate command for each attack. I initially
put the cooldown logic in each command.

During integration with the enemy AI, we found that enemies
could get around the cooldown by creating new instances of
the commands. I discussed this with our AI programmer in
[this issue](LINK_TO_ISSUE).

I moved the cooldown logic into the combat controller.
This also meant that we no longer needed to implement
cooldown behavior separately for each weapon.

The changes can be seen in
[this comparison](LINK_TO_COMMIT_COMPARISON).

### Testing and Evaluation

I created a [combat testing scene](tests/combat_test.tscn)
with a player and an enemy using the same sword and bow
commands.

I tested the following:

- Attacking repeatedly during a cooldown.
- Switching weapons during a cooldown.
- Executing attacks from both player input and enemy AI.

Both characters now respect the attack cooldown regardless
of how the command is initiated.

One limitation is that the combat controller assumes that
a character can only execute one attack at a time. This
would need to change if we wanted to support combinations
of simultaneous attacks.

### Your Contribution

I wrote the command classes and combat controller. Our AI
programmer implemented the enemy's decision-making logic and
helped identify the cooldown problem.

My implementation was based on the Command pattern from
Exercise 1. I also used the Godot documentation to figure
out how to pass references to the characters executing
the commands.

I did not use generative AI for this implementation.

### Supporting Evidence

- [Initial combat implementation](LINK_TO_COMMIT)
- [Combat refactoring pull request](LINK_TO_PULL_REQUEST)
- [Cooldown bug and discussion](LINK_TO_ISSUE)
- [Combat testing scene demonstration](LINK_TO_VIDEO)

## Competency Claim: Design Patterns Mastered

### Claim

I am claiming Mastered in Design Patterns for the design
and implementation of our action execution system. I used
a variation of the Command pattern to support player actions,
enemy actions, interrupted attacks, and the recording and
playback of combat encounters.

One of the more interesting parts of this work was figuring
out what should and should not be represented as a command.

### Technical Approach

Our game is a tactical RPG in which characters can interrupt
one another's actions. We also wanted to give the player the
ability to replay the previous combat encounter.

I identified three requirements that affected the architecture:

- Player input and AI should use the same means of requesting
  an action.
- An action can be interrupted before its effects take place.
- Actions need to be recorded and replayed without depending
  on the original input or AI decisions.

I considered implementing actions using signals, having
each character manage its own action execution, and using
a centralized command execution system.

Signals were useful for communicating the results of
actions, but did not give me a particularly good means of
representing pending actions or maintaining their execution
order. Giving each character its own execution system made
it difficult to resolve interactions between characters.

I settled on a shared action scheduler that operates on
commands containing the data needed to request an action.

- [ActionCommand](scripts/actions/action_command.gd)
- [ActionScheduler](scripts/actions/action_scheduler.gd)
- [CombatState](scripts/combat/combat_state.gd)

Commands do not directly play animations, produce sound,
or manipulate the UI. These systems respond to events
produced by the action scheduler. This separation was
important for being able to test the combat logic without
running the entire game.

The [architecture diagram](docs/action_architecture.png)
shows the relationship between these systems.

### Development and Iteration

My [initial prototype](LINK_TO_COMMIT) represented each
action as a command with execute() and undo() functions.
I had originally planned to implement replay by maintaining
a history of these commands.

This turned out to be a poor fit for our combat system.
Undoing an attack also meant undoing its consequences,
which could include status effects, changes to initiative,
and actions triggered by other characters. Individual
commands ended up needing to know too much about the
other systems.

I documented the problem and proposed an alternative in
[this issue](LINK_TO_ISSUE).

In the [second iteration](LINK_TO_PULL_REQUEST), I removed
undo() and implemented replay by recording action requests
and reconstructing the encounter from its initial state.
I also separated the data describing an action from the
runtime object responsible for executing it.

This introduced another problem. Replaying an encounter
did not always produce the same outcome because combat,
AI, and particle effects were drawing from the same random
number generator.

I made a [small test case](LINK_TO_TEST_COMMIT) that
reproduced the problem and used it to verify my fix. Combat
now has its own seeded random number generator. The seed
and the initial combat state are stored with the action
history.

The final significant change was the introduction of
explicit action states (pending, executing, completed,
and cancelled). Before this change, interrupted actions
sometimes applied damage after they had been cancelled.

- [Interrupted action bug](LINK_TO_ISSUE)
- [Action lifecycle implementation](LINK_TO_PULL_REQUEST)
- [Comparison of initial and final architecture](LINK_TO_COMPARE)

### Testing and Evaluation

I wrote a set of [automated tests](tests/test_action_scheduler.gd)
that exercise the action scheduler independently of the
characters, animations, and UI.

Some of the more useful test cases were:

- Cancelling an attack before its damage is applied.
- Cancelling an action that has already completed.
- Resolving two actions scheduled for the same turn.
- Removing a character that has pending actions.
- Replaying an encounter involving randomized damage
  and status effects.

I also wrote a [replay verification tool](tools/verify_replay.gd)
that compares the combat state after each action in an
original encounter and its replay.

I ran the tool on 100 simulated encounters using different
random seeds. All 100 produced matching combat states after
each action. The [results and instructions for reproducing
them](docs/testing/replay_results.md) are in the repository.

One consequence of the architecture is that commands are
now fairly inexpensive to record, but replaying a long
encounter requires executing all of the preceding actions.
If we were to support jumping to arbitrary points in a
replay, I would investigate periodically storing snapshots
of the combat state.

The replay system also assumes that the game's combat rules
have not changed since the encounter was recorded.

### Your Contribution

I designed the architecture and implemented the command
representation, action scheduler, recording and playback,
and automated tests.

Our AI programmer integrated the enemy decision-making
system with the scheduler. Our technical artist implemented
animation responses to the events emitted by the scheduler.

I reviewed their integration work and made several changes
to the scheduler's interface as a result of
[our discussions](LINK_TO_PULL_REQUEST_DISCUSSION).

I drew from the Command pattern discussed in class and
the chapter in Game Programming Patterns. I used an LLM
to help identify potential edge cases in the action
scheduler. I reviewed these suggestions, selected the
ones applicable to our implementation, and wrote and ran
the corresponding tests myself.

### Supporting Evidence

- [Original architecture proposal](LINK_TO_ISSUE)
- [First implementation](LINK_TO_COMMIT)
- [Action scheduler refactoring](LINK_TO_PULL_REQUEST)
- [Discussion of action ordering and cancellation](LINK_TO_ISSUE)
- [Automated tests](tests/test_action_scheduler.gd)
- [Reproducible replay evaluation](docs/testing/replay_results.md)
- [Final combat system demonstration](LINK_TO_VIDEO)
