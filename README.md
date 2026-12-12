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

[Trailer](https://youtu.be/6PtpWYZYhTc)

[Press Kit](https://dopresskit.com/)

[Proposal: make your own copy of the linked doc.](https://docs.google.com/document/d/18O3xWwfZC6x8XCrTep02gv_Cj9EGQRY0rFJ__9EROKo/edit?usp=sharing)

## Gameplay Explanation ##

The game has four playable levels:
- House
- Outside gate area
- 4-way lost forest
- Maze

When you start the game, you are expected to walk around the starting house and interact with the various objects with prompts in the house.

You can now swap between the normal world and the mirror world by pressing F.
Your mirror world self can also turn into a bat by pressing E to fly over gaps.

In the outside gate area, you must find the key to unlock the gate that leads to the next level by using your mirror self to assist you.
(Note for this part: be careful to not softlock yourself with the box! It has been playtested and been a common mistake that we did not have time to fix)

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

## Deema Awni

### World & Level Design

	My role was to build out the world, think of levels, and implement them in ways that would be fun for the user. 
	The scope of my work was designing and implementing background collisions, and helping to think of puzzles that would narratively make sense as well as be fun for the player.

### Narrative Design

	This sub-role was to think of a story that surrounds the game, and implement it while still making it have gameplay that relates to the story.
	The scope of this work was narratively fitting in each level and trying to establish a good flow between them that makes sense for the player.

### Contributions outside of roles.

	I have implemented the dialogue sprites, extra hint triggers that were needed from playtester feedback, and ending triggers/hints that associate with the final maze level.

### Joint contributions.

	I implemented the mirror world for the house while Nick implemented the real world for it. I also implemented the dead end path hints in the lost forest while Bryce implemented most of the puzzle mechanics.

### Claim 1 Design Pattern Mastery

GitHub Username: [@Dkawni](https://github.com/Dkawni) 
Relevant Game System(s): [Maze feature branch](https://github.com/zens159/the-mirror-world/tree/feature/maze), project file structure, collision in teammates' forest levels, [tester-implementation feature branch](https://github.com/zens159/the-mirror-world/tree/feature/tester-implementations)

#### Claim

I am claiming Mastery in Design Patterns for how I structure levels in both the real and mirror world. 

Each environment’s walls are one physics body made of many shapes linked into one staticbody2d. A room’s collision can be moved, switched off or edited as one object.

Each mirror world starts as a clone of the real one, and only the differences are changed. In the [maze](scenes/maze/maze.tscn), both worlds share the same shape resources.

I replaced the [lost forest](scenes/lost_forest/forest.tscn)’s hard-coded background with path-end scenes. Each one has their own hand drawn collisions and an item indicator with a clue note.

#### Technical Approach

(1) There is one staticbody2d that has all of its collisionshape2d children, making it easier to copy paste everything into the mirror world, not needing to redraw all the collision shapes again. It was especially useful while implementing the maze scenes.
The real world maze has 42 shapes, the mirror world maze has 41, and other scenes have collisions as well with the appropriate ‘collisions’ label in the staticbody2d parent. It kept the parent node not too overwhelming since the staticbody was collapsible and could hide all the separately drawn walls.

Alternatives:

I first tried using one body per wall, but it cluttered the scene tree and made the scene feel bigger than it actually was.

Tile-map collisions needed tile-based art, but I hand painted every background image myself, thinking it would be faster and less repetitive than using a tile-map.

(2) I wrote the characters to say that the mirror world was familiar yet different so I could use the same background art, tweaking it slightly for puzzle convenience.
I used this to my advantage throughout the game, specifically when I duplicated the Mirror maze walls for the Real world, and all the house room collisions into the mirror world because it kept the same resource and sizes.

(3) Getting to the end of one of the paths was only a picture, so players were confused when there were no collisions, thinking they could find something in the darkness by continuing to walk around. I implemented each path end to be its own scene so I could fix this problem by adding collisions and also later adding extra hints for the player to have an easier time to figure out the puzzle.

The scenes [path_end_top.tscn](scenes/lost_forest/path_end_top.tscn), [path_end_bottom.tscn](scenes/lost_forest/path_end_bottom.tscn), [path_end_left.tscn](scenes/lost_forest/path_end_left.tscn), and [path_end_right.tscn](scenes/lost_forest/path_end_right.tscn) each have backgrounds, collisions, and an instance of [clue_note.tscn](scenes/lost_forest/clue_note.tscn).

[Clue_note.tscn](scenes/lost_forest/clue_note.tscn) exports a clue texture, one of the three notes that I drew and used as clues. Each path end sets its own clue or leaves it empty for the blank note, so changing a clue can be edited through the inspector and doesn’t require new code.

How my contributions connect to the rest of the game:

Maze: listens to the timer's new [time_up](scripts/timer.gd#L3) signal and to both exits' body_entered ([maze.gd](scripts/maze.gd#L27-L29)). Bryce's [timer](scripts/timer.gd) keeps its old restart behaviour unless a scene turns [restart_on_timeout](scripts/timer.gd#L6) off. Hints also help the player through the maze.

[Vampire](scripts/vampire.gd#L9-L10): now listens to Xavier's [dialogue box](scripts/dialogue_box.gd) (dialogue_started, dialogue_finished) to freeze during dialogue, the same way Nick made the [Human](scripts/human.gd#L13-L14) freeze.

#### Development and Iteration

([PR 2](https://github.com/zens159/the-mirror-world/pull/2)): I initially put 13 StaticBody2D nodes with one rectangle each while trying to implement the maze ([test_room.tscn L164–L244](https://github.com/zens159/the-mirror-world/blob/f7a0bc5/test_room.tscn#L164-L244)).

(local stash that was never pushed to main):  I then was trying to copy paste collision walls but did not specify the parent node I wanted to paste to, so it left some nesting that stayed in my stashed changes before I found a better way to implement collision walls.

Composite ([c5abf4f](https://github.com/zens159/the-mirror-world/commit/c5abf4f)): I finally rebuilt the maze collision walls with each being linked to the same parent staticbody. I was able to copy paste and move those walls to the mirror maze while also being able to tweak it to match the slight difference in the mirror world.

Path ends: the texture swaps became scenes, and then I added their walls.

The direction-to-animation block is copied in [player.gd](scripts/player.gd), [human.gd](scripts/human.gd) and [vampire.gd](scripts/vampire.gd). Both characters now inherit Player, so now they all share the Player function.

#### Testing and Evaluation

Our playtesters from the final game demo night gave me insight into how new players react to each of the backgrounds I drew, and what specifically needed more collision walls.
They allowed me to see that the path ends needed collision walls, the lost forest puzzle needed more hints to solve, and the maze needed hints and to be a bit more fit in with the story.

Weaknesses:

If a real room's walls change, its mirror copy has to be made again.
While the overall staticbody2d parent is labeled, the CollisionShape2D children don't say where each wall is.
The collision in the [forest_box](scenes/forest/forest_box.tscn) puzzle makes it so you can softlock yourself with the crate, needing to replay the game from the start. This is more of a complicated fix, so it is not implemented yet.

#### Your Contribution

the composite collision structure and every shape in it
the mirror maze clone and its moved walls
the house mirror-room layouts (backgrounds, purple filters, first wall copies) and the forest box mirror rooms in progress
turning the path ends into scenes with collisions, and which clue goes on which path
Glowing effects of flowers and item indicator and note hint implementation done with the help of AI assistance
All of the pixel art
All of the dialogue


#### Supporting Evidence

[PR 2](https://github.com/zens159/the-mirror-world/pull/2) maze walls: one body per wall, before.
[c5abf4f](https://github.com/zens159/the-mirror-world/commit/c5abf4f) maze: one body per world, with shared shape resources.
[d2d1216](https://github.com/zens159/the-mirror-world/commit/d2d1216): the same structure in the forest box.
[Texture swaps on main](https://github.com/zens159/the-mirror-world/blob/eda898f/scenes/lost_forest/forest.tscn): the path ends before.
[PR](https://github.com/zens159/the-mirror-world/tree/feature/tester-implementations): extra mirror places, [dialogue sprite](images/dialogue_sprite) implementation, and hints
ECS 179 art folder: https://drive.google.com/drive/u/3/folders/1Mot2khH0m0mm6liOjqA-E27sYm_NMV0Z 
dialogue document: https://docs.google.com/document/d/1nCb21e1KLbVD7v1M6zQtlsY9cOyU8JqGMTORCXDqYfM/edit?tab=t.0#heading=h.s9itypc9mkak 

### Claim 2 Debugging and Testing Mastery
	
GitHub Username: [@Dkawni](https://github.com/Dkawni)
Relevant Game System(s): [Maze](scenes/maze/maze.tscn) (collision in two worlds, timer, ending), [Vampire](scripts/vampire.gd) and [Bat](scripts/bat.gd) input and camera, [forest box](scenes/forest/forest_box.tscn) puzzle, [scene transitions](scripts/scene_loader.gd)

#### Claim

I am claiming Mastery in Debugging and Testing for:

(1) Testing the maze, which took longer than anything else I built. It has 83 collision shapes in two worlds, one world is played with inverted controls, and it runs under a time limit.

(2) Fixing bugs in my code and in teammates' code on main

(3) Tracking down a softlock in the forest box's mirror world.

#### Technical Approach

(1) Every rectangle in the maze had to be checked against bumpy, curved art from each side that was reachable in both real and mirror worlds. The Vampire was harder to check the maze since I had to get used to mirror controls as well, making it easier to get things wrong. The timer also had to be tested to find a good length for players to have a sense of urgency but not too much. The ending would trigger without both human and vampire reaching the end of the maze, which wasn’t by design so I had to fix and test that as well.

(2) The bat key was checked every frame to make sure the human didn’t turn into a bat, only the vampire ([vampire.gd L11](https://github.com/zens159/the-mirror-world/blob/f7a0bc5/scripts/vampire.gd#L11)). With the [follow camera](scripts/camera_follow.gd), turning into a bat left the camera on the hidden Vampire. The camera now follows the Bat ([L45](https://github.com/zens159/the-mirror-world/blob/f7a0bc5/scripts/vampire.gd#L45)). 

(3) The softlock that could happen appeared during playtesting when someone accidentally pushed the crate outside where both the vampire and bat could reach, meaning that the human would never grab the key so they could never progress to the third level. I have tried to add a [softlock prevention body](scenes/forest/forest_box.tscn#L714) with six shapes and enlarging the crate’s collision shape, but it didn’t quite fix the problem, so it is still yet to be solved currently and is something that can weaken the experience of the game.

#### Development and Iteration

I first started every test from the title screen and walked through the house to progress levels.

Then I started to alter the [titlescreen.gd](scripts/title_screen.gd) to load the scene I was currently working on for quicker testing, though it would not trigger cutscenes later on

After playtesters gave valuable feedback, I manually replicated what they were talking about and spent time fixing it while starting from the beginning of the game each time to make sure that nothing else broke in the process of fixing it.

One bug that took a while to get right was the note implementation. The interactions were not done by me, so I thought I could copy the one done already, but it frequently was not compatible with the code I was writing.

It took me many iterations to get the hint system with the notes correct because I first had to implement the different path ending scenes to be able to place them. Then I had to implement and test collisions, and figure out the correct way to trigger the interact button that was done in the house scene.

#### Testing and Evaluation

There is still the softlock problem in the [forest_box](scenes/forest/forest_box.tscn) that we have tried to fix but haven’t done yet. 

Other player feedback was adding more creative elements that suggest that the person you are playing as is slowly losing his mind before you get the sudden twist ending. It requires more time to draw out extra features that were suggested such as an IV bag and blood stained floors, so unfortunately it won’t be part of the game as of this project deadline.

#### Your Contribution

The maze testing, softlock investigation, and changes to how I test

#### Supporting Evidence

[PR 2](https://github.com/zens159/the-mirror-world/pull/2) bat-key fix and camera retargeting.
[Latest PR](https://github.com/zens159/the-mirror-world/tree/feature/tester-implementations) fixing multiple problems and implementing tester feedback

### Claim 3 Evaluation and Iteration Mastery
	
GitHub Username: [@Dkawni](https://github.com/Dkawni)
Relevant Game System(s): [Maze](scenes/maze/maze.tscn) (two-world escape, time limit, ending), [lost forest](scenes/lost_forest/forest.tscn) path ends and [clues](scenes/lost_forest/clue_note.tscn), level order and story flow

#### Claim

I am claiming Mastery in Evaluation and Iteration for the maze and the levels around it.

(1) I played them, judged what wasn't working as a game or as a story, and changed the design. 

(2) The maze started as a one-character level with a restart timer. It's now a two-world escape that both characters have to finish, and each world's route is drawn in the other world. 

#### Technical Approach

The maze had to be fair to navigate, make both worlds necessary, and end the story cleanly.

(1) I sized every rectangle against the hand-drawn walls, so it fits the player without them getting blocked.

Follow camera: the maze art is longer than the initial camera size, so I wrote [camera_follow.gd](scripts/camera_follow.gd). 

The [timer](scripts/timer.gd)'s default was 0 seconds. I set 60 seconds, then lowered it to 45 seconds after play testing (see test mastery claim). 

(2) Before, the maze had one exit in the real world. Now there's one in each world, and the ending starts only when both characters are out ([maze.gd](scripts/maze.gd#L105-L120), plus a new [mirror_exit](scenes/maze/maze.tscn#L618) area).

The first person out waits outside, then it switches to the other world prompting the player to make it out of the maze again by saying "I'm out! Follow my flowers!".

Players would follow the flowers in the world they are in, which deliberately led to the wrong spot. After playtesting, I decided it was not noticeable enough to change worlds, so I had help from AI making the flowers from the other world glow in their world to mark the solution. I decided that it helps convey the crazy nature of the human, seeing both worlds at the same time, and adds to the intensity of the chase not knowing which path to trust.

The Vampire could fly to its exit as the Bat, so the mirror maze could be skipped. So I had the Bat blocked by the maze walls.


#### Development and Iteration

[PR 2](https://github.com/zens159/the-mirror-world/pull/2): 13 one-rectangle bodies in the test room.

local stash: walls ended up nested inside each other, so I rebuilt instead of patching.

[c5abf4f](https://github.com/zens159/the-mirror-world/commit/c5abf4f): the maze got its own scene with the final art, one body per world, with the mirror maze copied from the real one, follow cameras, and the timer.

[d2d1216](https://github.com/zens159/the-mirror-world/commit/d2d1216): 60 s became 45 s, and the forest box got the same collision approach.

[Test implementation PR](https://github.com/zens159/the-mirror-world/tree/feature/tester-implementations): both characters must escape, and running out of time ends the game, the [flowers glow](scenes/maze/flower_reflection.gdshader), and the Bat is blocked. The [corner store](scripts/cornerstore_scene.gd) leads into the maze, the texture swaps became scenes at the end of lost forest paths, and then I added their walls.

#### Testing and Evaluation

During the playtesting, these were the notes that I wrote down from feedback:

some connections between scenes establish connections
- make more clear to the player why things are happening
establish why vampire
put in talking cgs
- from talking sprites folder
fix forest_box softlock in the mirror world when trying to bring the block to the other side of the gap
slap in the face ending
program maze ending to work
put a hint for path at the end so that players don’t waste time following the wrong path
iv bag in the house
interactive things in the house
design the dead end path to be super mental
- more context for not believing everything, implement to other places as well?
prev stage reveals answer for lost forest
- implement the note again

Some of these are touched on in other claims, but there was specifically an iteration of the [lost_forest](scenes/lost_forest/forest.tscn) puzzle that included notes in the beginning which I decided to bring back in the newest PR in order to give players an easier time to figure out the puzzle other than using brute force. 

#### Your Contribution

the [maze collision](scenes/maze/maze.tscn), the [follow camera](scripts/camera_follow.gd) and the [timer](scripts/timer.gd) tuning;
the [path-end](scenes/lost_forest/path_end_top.tscn) walls and the [softlock blocks](scenes/forest/forest_box.tscn#L714);
AI assisted [note hint script](scripts/clue_note.gd) and [glowing flowers](scenes/maze/flower_reflection.gdshader) + [item indicator](images/item_indicator.png)
The art

#### Supporting Evidence

[PR 2](https://github.com/zens159/the-mirror-world/pull/2), [c5abf4f](https://github.com/zens159/the-mirror-world/commit/c5abf4f), mirror shapes 4 and 5, and the timer at 60 s then 45 s.
[7417559](https://github.com/zens159/the-mirror-world/commit/7417559), [8750f7a](https://github.com/zens159/the-mirror-world/commit/8750f7a) and [0df2742](https://github.com/zens159/the-mirror-world/commit/0df2742): teammates' rounds.
[Newest PR](https://github.com/zens159/the-mirror-world/tree/feature/tester-implementations) with various playtesting feedback fixes

### Claim 4 Versioning and Team Development Mastery

GitHub Username: [@Dkawni](https://github.com/Dkawni) 
Relevant Game System(s): [Maze feature branch](https://github.com/zens159/the-mirror-world/tree/feature/maze), project file structure, collision in teammates' forest levels, [tester-implementation feature branch](https://github.com/zens159/the-mirror-world/tree/feature/tester-implementations)

#### Claim

I am claiming Mastery in Versioning and Team Development for six practices:

I developed the maze and extra test fixes on a feature branch and merged it through a pull request.

I kept a linear history by building every commit based off the latest main.

I moved files in a way git tracks as renames.

I changed teammates' levels only by adding to them.

I actively communicated with my teammates and delegated tasks to them

I used the history to trace a lost fix to the commit that removed it.

#### Technical Approach

[feature/maze](https://github.com/zens159/the-mirror-world/tree/feature/maze) kept a half-finished level off main while teammates worked on the house and the forest. It merged as [PR #2](https://github.com/zens159/the-mirror-world/pull/2) later to avoid any conflicts that can appear on main.
When I had to switch branches with unfinished wall edits, I stashed them in GitHub Desktop instead of committing them. That way nested-walls state never reached main because I knew it wasn’t a good solution for collision walls.

The playtest fixes are on [feature/tester-implementations](https://github.com/zens159/the-mirror-world/tree/feature/tester-implementations). Since I knew I would touch everything based on the player feedback we got, I started on another branch so that I could commit and try to playtest with my roommate before finally committing to main and updating the itch.io page.

Starting from the latest main, some of my non-merge commits sit directly on the newest commit main because I knew they would not conflict with what anyone else was working on at the time.

#### Development and Iteration

We frequently met up as a team to discuss how to split up the work efficiently as to not create merge conflicts. If I ever wanted to fix someone else's code or implement tester feedback that I felt was necessary, I would create a new branch.

A hallway change slipped in. [9ef13b2](https://github.com/zens159/the-mirror-world/commit/9ef13b2) also removed the hallway's black curtain ColorRect. Nicholas added a narrower one back in [fc7cef0](https://github.com/zens159/the-mirror-world/commit/fc7cef0). 
Commit size and messages. [c5abf4f](https://github.com/zens159/the-mirror-world/commit/c5abf4f) ("maze finish + other extras") mixes the maze, the corner store, the timer, the title screen and the scene-loading fixes. 

#### Testing and Evaluation

Check github history logs for commits from [Dkawni](https://github.com/zens159/the-mirror-world/commits?author=Dkawni) or Dkawni01

During meetings we would share what we think about how the progress of the game was going and what we would change/add regardless of how much time we had.

#### Your Contribution

the branches, commits, stash, merge, file reorganization and [1c7cff1](https://github.com/zens159/the-mirror-world/commit/1c7cff1).

#### Supporting Evidence

[PR 2](https://github.com/zens159/the-mirror-world/pull/2): the maze, merged through a pull request.
[Newest tester implementation branch PR](https://github.com/zens159/the-mirror-world/tree/feature/tester-implementations) 
[9ef13b2](https://github.com/zens159/the-mirror-world/commit/9ef13b2): 49 history-preserving renames.
[d2d1216](https://github.com/zens159/the-mirror-world/commit/d2d1216) and mirror_forest_space in [c5abf4f](https://github.com/zens159/the-mirror-world/commit/c5abf4f): additions-only changes to teammates' levels.
[1c7cff1](https://github.com/zens159/the-mirror-world/commit/1c7cff1) and [eda898f](https://github.com/zens159/the-mirror-world/commit/eda898f): fixing a teammate's commit, then merging a teammate's concurrent push.


## Nicholas Do
Github username: [@zens159](https://github.com/zens159)

### Technical Producer (Main role)
	- Made the Github and managed the pull requests and solved conflicts
	- Created the Godot project alongside a basic skeleton player and room for other programmers to iterate on
	- Created a SceneLoader autoload and transition areas to allow for customizable switching between rooms
	- Made itch.io page
	- Exported and uploaded the final build to the itch.io page
	- Created the gameplay explanation on the README
	- Connected the merged branches of the other members' work and updated to fit in the main branch
	- Ensured the game was a playable experience from start to finish through extensive testing
	- Extensive bugfixing for others' implementations
	- Organized scenes, assets, and scripts into folders and created folders that corresponded to each level
### Audio (Sub role)
	- Created footstep sound effect and implemented them into the game with proper timing
	- Created a music track that plays throughout the game via MusicManager autoload
### Contributions outside of roles.
	- Refined implementation of existing helper UI for the mirror button and added extra helper UI for controls such as turning into a bat
	- Assisted in implementation of visual effects when in the mirror world
	- Tweaked the dialogue to make the story progression flow easier and make more sense
	- Added progression via dialogue flags to fit the story
	- Added key indicator to steer player in the right direction

### Competency Claim: [Evaluation and Iteration] [Mastered]

**GitHub Username:** [@zens159](https://github.com/zens159)
**Relevant Game System(s):** User Experience

I am claiming Mastered in Evaluation and Iteration for extensive testing and adding [indicators to steer the player in the right direction](https://github.com/zens159/the-mirror-world/commit/57c6c801bcfcb125ff57a38876e143a9d7cba36c), [adding conditions to prevent the player from jumping to scenes preemptively](https://github.com/zens159/the-mirror-world/commit/dde2a2b42afbe3580cd28448ee38f72469109fb6), and [improved the UI to be more helpful and consistent in the view of the player](https://github.com/zens159/the-mirror-world/commit/8750f7a25ee8972c858d0e93a7a3b65b39a5a2e1).

### Technical Approach

While testing the build after all the members' branches have been merged and connected, I noticed that I was able to trigger a 'scissor' dialogue scene early before the story could logically be at that point, and thus made no sense. That dialogue scene would then transition to the next scene, and I realized that it would not make sense with the information given to someone playing the game for the first time.

I then made a "scissor_quest" hook that, when triggering a certain dialogue that tells you to find scissors, you would then only be able to trigger the 'scissor' dialogue scene after you were told to in the earlier dialogue scene.

This was done by analyzing the dialogue code provided by Xavier, and utilizing his hooks that are programmed to run at the end of dialogue scenes. In that hook, I added a boolean variable to the dialogue system that allowed the 'scissor' dialogue to be triggered.

Furthermore, after realizing there was not enough information provided to the player in order to play the game, I added assistive UI to assist first time players by adding control UI and key indicators.

For the control UI, there was initially a button that you could press, but it was attached to the room and not a part of the viewport, so when I tested the game in a room where the camera moves with you, the mirror would not follow. I changed it so that the mirror button would be a part of the viewport.
I additionally added a control indicator for turning into a bat, as that was not a control that was explained in the game as of that point, so the player would not know about the mechanic had it not been on the UI as well.

For the key indicator, when I was testing one of the puzzles, there was no in-game 'tell' that I got a key from a box. To a developer of the game, they would know, but a normal player would not be able to put together that they had gotten a key from the box and would be able to progress. To solve that, I added a key icon on top of the character that appears when you've obtained the key, which gives the player a signal that they've completed a part of the puzzle, and prevents any confusion.

I also [tweaked the dialogue](https://github.com/zens159/the-mirror-world/commit/493593dd7b2cc083e66c61b9f08d57d74cca499c#diff-cbbe4339004c71f4e0f8c599092d9469f110b98c96a0bbbf464736c0520233f0R33) to make more sense in the progression of events through the lens of a first time player.

### Development and Iteration

In order to have a variable be changed after a certain dialogue scene, I initially thought to make my own function that detected whenever a certain dialogue scene finished via checking the global DialogueBox's status for the name of the scene and whether it ends or not.

However, I decided to look through the JSON dialogue files and analyzed the different attributes defined by Xavier, and found out that there was an "on_finish" hook that I looked at. The "on_finish" hook seemed like it was designed for the main purpose of triggering after the dialogue was finished, so I decided to utilize it and was able to find the rest of the code in [dialogue_box.gd](https://github.com/zens159/the-mirror-world/blob/b46b89cabd685594755fb6ba6b0e95337d07c3aa/scripts/dialogue_box.gd#L1). 

I was able to find what I needed easily despite the lack of comments because there was [already an example of a hook that triggered after a dialogue scene ended](https://github.com/zens159/the-mirror-world/blob/b46b89cabd685594755fb6ba6b0e95337d07c3aa/scripts/dialogue_box.gd#L217).
I was considering assigning the boolean variable to the player, but I did not want to risk the localizing the variable to the player, as there were many scenes in the project where the player is a new instance, and at risk of having the variable reset.

I then looked for the code to trigger dialogue, and prevented the player from being able to trigger the 'scissors' one without the flag that indicated that it was looking for the scissors.

During the testing, I noticed that there is no direction that tells you where the scissors are meant to be looked for, so I wrote an [extra dialogue line that hinted at the scissors' location](https://github.com/zens159/the-mirror-world/blob/493593dd7b2cc083e66c61b9f08d57d74cca499c/dialogue/level_1.json#L33) so that the player would know where to look. Without it, the player would be lost and not consider checking an object that was initially uninteractable because they did not unlock the scissor quest condition yet.

For the control UI, I used an already existing bat asset to symbolize the bat ability triggerable with a button displayed on top of it, and put it on the other side of the mirror button.

For the key indicator, I requested an available team member to draw a quick low effort key sprite so that there could be a visual indicator that a key was obtained.

### Testing and Evaluation

I repeatedly tested the progression by ensuring that the prompt for the dialogue scene where you would get the scissors would not appear if you did not trigger the scene where you are told to find the scissors.

I also tested all the other dialogue scenes to see if they were still able to trigger after my changes to ensure that nothing prevented the other scenes from being able to trigger due to the scissors flag.

For the control UI, I made sure you could not see it outside the mirror world and that it didn't show up in CG cutscenes.

For the key indicator, I ensured that it did not linger after the player switches scenes.

During the Final Festival, I watched other people play our game and they were able to use the assistive information I created to get through the game. They knew to go to the bedroom after being told to find the scissors in the bedroom, they knew how to turn into a bat, and they knew that they solved the puzzle as a result of acquiring the key from the box.

### Your Contribution

I altered Xavier's dialogue system to handle the scissor conditional, revamped Bryce's mirror button while preserving the look and functionality of it, and made the bat control UI, and created the key indicator behavior.

### Supporting Evidence

- [Additional dialogue changes](https://github.com/zens159/the-mirror-world/commit/d509a6a13791fe022f0069f26a5e45c1614533bf)
- [Found player was able to move during dialogue when testing; fixed](https://github.com/zens159/the-mirror-world/commit/969ed1b6dfc92cc862645990d25b446db050a7d7)

## Prabhjot Kaur

### Technical Artist (Main Role)

- Learned the basics of tweening through a [Godot Shader playlist I collected](https://www.youtube.com/playlist?list=PLi0vsShsQe8anrkgKZWZJDw2WjRi20qDh) to create [VFX Fading Cycle](scenes/vfx/vfx_fading_cycle.tscn)
- Used the same playlist above to understand how to make use of Particle2D nodes
- Created manager to handle cutscenes/[CGs](images/cg) conditions

### Art Direction (Sub Role)

- Focused heavily on keeping a feeling of creepiness throughout the game by planning out CGs and general color schemes. Brainstormed possible VFX to use though I did not have time to implement all of them.
- Produced [character sprites for dialogue](images/dialogue_sprite) and [CGs](images/cg) that took +20 hours to create

### Contributions outside of roles

- I helped develop the initial narrative idea based off of a general story/game idea I had regarding a vampire and an individual on the other side of the mirror. Although several aspects changed, we kept the general idea of a tragic ending and the characters likenesses.
- Created getter functions for values at the bottom of the [dialogue box script](scripts/dialogue_box.gd)

### Competency Claim: Engine Usage [Mastery]
**Github username:** [@prabhjotkaur4](https://github.com/prabhjotkaur4)

**Relevant Game System(s):** [VFX Fading Cycle](scenes/vfx/vfx_fading_cycle.tscn), [CGManager](scenes/cg_manager.tscn), [ParticleManager](scripts/particle_manager.gd)

#### Claim

I am claiming Mastery for Engine Usage for learning and now understanding how to tween animations and use CPUParticle2D/GPUParticle2D to elevate the game experience.

#### Technical Approach

Through this [playlist of videos I found helpful] (https://www.youtube.com/playlist?list=PLi0vsShsQe8anrkgKZWZJDw2WjRi20qDh) and official GDScript documentation, I learned how to utilize tween for [VFX Fading Cycle](scenes/vfx/vfx_fading_cycle.tscn). I learned how to tweak CPUParticle2D’s parameters to get the desired effect I wanted with the Click and MirrorSwitch under the [ParticleManager scene](scripts/particle_manager.gd).


#### Development and Iteration
I tried out [several different particle textures that I made](images/vfx_shapes). I ultimately decided none of them fit the unsettling energy of the game apart from the eyes, which I utilized on the [title screen scene](scenes/ui/title_screen.tscn)
I used the default particle shape to create a magical ambience in the title screen as if particles are going through the mirror.
Tweening took several different attempts to figure out as it functions differently from the Timer function in terms of knowing when the tween itself is completed, so it took a few commits to figure out. I realized that there were a lot of built-in methods that allowed me to reduce the amount of code needed, which allowed for greater neatness.


#### Testing and Evaluation
I tried out several different particle textures and parameters to get the effect I wanted. I think it does function the way I want it to for the most part. However, for [ParticleManager](scripts/particle_manager.gd), I wish I had more time to properly implement the Click and MirrorSwitch particle to play when players clicked input keys/buttons. That would involve delving into the camera system and ensuring that the particles are based off of the position of the camera rather than a set place on the 2D scene.
The tween works perfectly. I think if I had more time I would have liked to add a way to randomly spawn in the eyes in the title screen, which would be a nice design pattern to use to create other possible VFX like fireflies, etc.

#### Your Contribution
I worked on implementing all the VFX that include CPUParticle2Ds and the [VFX Fading Cycle](scenes/vfx/vfx_fading_cycle.tscn).

#### Supporting Evidence
[Commit starting VFX Experimentation](https://github.com/zens159/the-mirror-world/commit/bdbed9a795838fb40b16676db0509405647fb383)
[Commit of an Implementation of a Tween that was buggy](https://github.com/zens159/the-mirror-world/commit/2099dd3321a3fe0e3a52d604ecce9e4e325a2feb)
[Continued Attempts at Creating a Tween](https://github.com/zens159/the-mirror-world/commit/723539f2e3243acd0a8812b1643e3eeefccd80ca)
[Last commit of adding new VFX Fading Cycle scene to title screen](https://github.com/zens159/the-mirror-world/commit/a6c0a5c72d0cd789fb0711fa3894d4cdd38d4f2e)

### Competency Claim: Interaction Design - Mastery
**Github username:** [@prabhjotkaur4](https://github.com/prabhjotkaur4)

**Relevant Game System(s):**  [VFX Fading Cycle](scenes/vfx/vfx_fading_cycle.tscn), [CGManager](scenes/cg_manager.tscn), [ParticleManager](scripts/particle_manager.gd)

#### Claim
I am claiming Mastery in Interaction Design because I focused heavily on developing visual elements meant to elevate the player’s experience for a more polished game feel and gaming experience.

#### Technical Approach

I implemented CGs/cutscenes
I drew player sprites for dialogue scenes
I created VFX for the Title Screen

#### Development and Iteration

The cutscenes were essential to allowing the player to see the consequences of the actions they had taken. Although that same idea could be achieved through dialogue text, visual elements elevate the game feel as it adds a level of polish. As the corny saying goes, an image is worth a thousand words. It adds to the creepiness that dialogue is not as effective for, and gives more visual elements for them to notice and focus upon. They were originally going to be fully animated but that was unable to occur due to the time crunch presented by other classes. They were also originally going to be somewhat colorless, but the lack of color was too jarring compared to the rest of the game, so I settled on dramatic lighting instead.
I drew player sprites for dialogue scenes since their presence gives players’ a visual indicator that the dialogue box has changed rather than through pure text. This also adds polish to the game as there are more visual elements present, and the player has things to look at that are not just text. I made 6 sprites in total;three for Mirror You (neutral, upset, surprised) and three for You (neutral, upset, surprised).
I created VFX that would increase the unsettling nature of the game, such as the eyes in the title screen of the game and effects under ParticleManager.

#### Testing and Evaluation
The cutscenes were effective in properly conveying the creepiness of the game.
The character sprite implementation was handled by a teammate.
The VFX works mostly as expected. I wish I had more time to implement some of my other ideas.

#### Your Contribution
I developed all the cutscenes, including their implementation. I developed some of the VFX, namely the one on the title screen. I tried creating others though they are not implemented yet.

#### Supporting Evidence
[CG Additions](https://github.com/zens159/the-mirror-world/commit/99d48959095864263dbd8bb43b17208c10566a73)
[Commit starting VFX Experimentation](https://github.com/zens159/the-mirror-world/commit/bdbed9a795838fb40b16676db0509405647fb383)
[Commit of an Implementation of a Tween that was buggy](https://github.com/zens159/the-mirror-world/commit/2099dd3321a3fe0e3a52d604ecce9e4e325a2feb)
[Continued Attempts at Creating a Tween](https://github.com/zens159/the-mirror-world/commit/723539f2e3243acd0a8812b1643e3eeefccd80ca)
[Last commit of adding new VFX Fading Cycle scene to title screen](https://github.com/zens159/the-mirror-world/commit/a6c0a5c72d0cd789fb0711fa3894d4cdd38d4f2e)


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

## Bryce Lee

### Gameplay System Programmer
  I was responsible for desgining and implementing the systems required for the game to function as well as the level design.
  - Designed and programmed two levels, forest_box.tscn and forest.tscn
  - Made reusable gameplay elements including the pushable box that was linked to the same box in the mirror world, a timer that resets the level when it runs out, the mirror ui button, and the purple tint for being in the mirror world.
  - Made functionality for the three playable characters, including the ability to turn into the bat if you are currently on the vampire.
  - Handled all the logic for the world switching and the camera selector

### Gameplay Testing
  This role includes playtesting to find bugs to fix and make gameplay smoother.
  - Fixed a bug that allowed the bat character to pass through level borders
  - Fixed a softlock in the forest level by redesigning the directions needed to complete each part.
  - Reimplemented the mirror element from an actual object in the level to a ui element to make gameplay smoother

### Contributions outside of roles.

	- Suggested a different implementation of the maze level which was eventually used.

### Joint contributions.

	I made the functionality of the characters but the animations and visuals were implemented by others.
