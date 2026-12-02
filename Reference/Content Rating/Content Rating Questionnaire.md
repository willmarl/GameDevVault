# Roblox content rating questionnaire

Every question and answer choice in the Creator Hub **Content rating** form (Experience → Content rating), captured 2026-11-26 by clicking through every branch.

- Indented questions only appear when the option directly above them is selected.
- `( )` = pick one (radio), `[ ]` = check any (checkbox). Each checked box opens its own follow-ups.
- `_Answer:_` lines are blank on purpose: fill them per game, or write a default policy.
- Machine-readable version: [questionnaire.json](questionnaire.json) (same ids). Regenerate both with `python "Reference/Content Rating/build.py"` after editing `raw/`. Answers per game: [[Content Rating]].

## Step 1 — App type

Which of the below would best describe your app? Please note that when answering questions about your app, advertising content should not be considered.

- ( ) Game
- ( ) Social or Communication
- ( ) All Other App Types

_Game and Social or Communication were both crawled and gave an identical step 2 tree. All Other App Types was not crawled._

## Step 2 — IARC questions

Nine sections. The **Roblox guidance** block is the side panel Roblox shows for that section.

### Violence, Blood, or Gory Images

> Please note that this section includes all forms of violence or blood, even mild combat action or avoidance of deliberate environmental hazards.

**Roblox guidance:**

> Standard Roblox avatars count as human or human-like. Non-humanoid models (e.g., animals, robots) are non-human. If both appear, select both.
> Setting. "Fantastical" means an imaginary world (e.g., galaxy, kingdom). "Realistic" means a world similar to the real world (e.g., city street).
> Style. "Childlike" means bright, colorful 3D art. "Pixelated" means Retro or arcade graphics. Select "No" if the style aims to look realistic.
> Camera perspective. If you use Roblox's default camera, select both "Often from a distant perspective" and "Rarely from a close-up perspective." If you've locked the camera to the first person, choose "Often and close up."
> Blood vs. effects. Sparks, hit markers, and screen flashes are not blood. Red particle effects on contact are.

- **Q1** (pick one) Does the game contain inferences of, references to, or depictions of violence, blood, or gory images? This includes violence directed at the player's character. Please note that this question does not refer to user-generated content.
  - ( ) Yes
    - **Q2** (check all that apply) Please select all that the game includes:
      - [ ] Violence or implied violence against humans
          > Violence Against Humans
          > The characters must look like humans. If a character looks like a human, it should be treated as a human even if it is unrealistic. Characters that are clad in armor or obscured in some other way, but understood to be human, should also be considered human. Implied violence against humans, such as the shooting of vehicles understood to have humans inside, would also be considered violence against humans.
        - **Q3** (pick one) In what kind of setting (context, storyline) does the violence occur?
          <details><summary>View details</summary>

          > Setting
          > The setting of a game refers to the universe/storyline in which the action takes place.
          > Fantastical: A Fantastical setting is a setting that is not substantially similar to the real world.
          </details>

          - ( ) Fantastical
          - ( ) Realistic
          - _Answer:_ 
        - **Q4** (pick one) Does the game have a pixelated or childlike style?
          <details><summary>View details</summary>

          > Pixelated or Childlike Style
          > A childlike style is more likely to appeal to younger children. Such a style may include (but is not limited to): a fantastical theme, bright colors, playful music, cheerful sounds and/or an overall cartoon-like atmosphere.
          > A pixelated style is one in which characters appear blocky, such as in an early arcade or retro game.
          </details>

          - ( ) Yes, it has a childlike style (e.g., likely to appeal to younger children)
            - **Q5** (pick one) How would you describe the reactions to violence?
              <details><summary>View details</summary>

              > Reactions
              > This refers to how reactions to violent acts are portrayed.
              > Unrealistic: Characters react to violence in a way that is not representative of real life, such as by disappearing or by being so small as to obscure what is happening. The key is the reaction to violent action. If a realistically depicted character reacts to violence in an exaggerated or nonsensical way, this would still be considered an unrealistic portrayal of violence despite the fact that the character may appear "photorealistic" in depiction.
              </details>

              - ( ) Unrealistic
              - ( ) Realistic
              - _Answer:_ 
          - ( ) Yes, it has a pixelated style
            - **Q6** (pick one) How would you describe the reactions to violence?
              <details><summary>View details</summary>

              > Reactions
              > This refers to how reactions to violent acts are portrayed.
              > Unrealistic: Characters react to violence in a way that is not representative of real life, such as by disappearing or by being so small as to obscure what is happening. The key is the reaction to violent action. If a realistically depicted character reacts to violence in an exaggerated or nonsensical way, this would still be considered an unrealistic portrayal of violence despite the fact that the character may appear "photorealistic" in depiction.
              </details>

              - ( ) Unrealistic
              - ( ) Realistic
              - _Answer:_ 
          - ( ) No
            - **Q7** (pick one) How would you describe the reactions to violence?
              <details><summary>View details</summary>

              > Reactions
              > This refers to how reactions to violent acts are portrayed.
              > Unrealistic: Characters react to violence in a way that is not representative of real life, such as by disappearing or by being so small as to obscure what is happening. The key is the reaction to violent action. If a realistically depicted character reacts to violence in an exaggerated or nonsensical way, this would still be considered an unrealistic portrayal of violence despite the fact that the character may appear "photorealistic" in depiction.
              </details>

              - ( ) Unrealistic
              - ( ) Realistic
              - _Answer:_ 
          - _Answer:_ 
        - **Q8** (check all that apply) How is this violence presented in the game?
          <details><summary>View details</summary>

          > Presentation
          > A violent act might be interpreted differently based on how close a player is to the action and how frequently this content occurs. (Tabs: Referred To / Implied / Distant / Close-up)
          > Referred To: Some games might not have violence as part of the primary game mechanic, but instead have a storyline or plot point involving a violent act that is communicated strictly as described - not visually, but referred to via text or dialogue such as a newspaper headline referring to a murder or two characters discussing a foiled assassination plot.
          </details>

          - [ ] Referred to
          - [ ] Implied but not seen
          - [ ] Rarely depicted from a distant perspective
          - [ ] Often depicted from a distant perspective
          - [ ] Rarely depicted from a close-up perspective
          - [ ] Often depicted from a close-up perspective
          - _Answer:_ 
        - **Q9** (pick one) What is the level of blood and/or gore associated with this violence?
          <details><summary>View details</summary>

          > Blood and Gore
          > This section describes how much blood and/or gore is associated with the acts of violence. (Tabs: Mild / Limited, Moderate, High)
          > Mild / Limited: While there is some blood, its use is constrained to very limited and purposeful uses. Examples: infrequent pools of static blood in a crime-solving game indicating that a murder took place at that location; brief puffs of blood in a shooting game that indicate to the player that the target has been hit.
          </details>

          - ( ) None
          - ( ) Mild/Limited
          - ( ) Moderate
          - ( ) High
          - _Answer:_ 
        - **Q10** (pick one) Does the game take place in a realistic or historical war setting?
          <details><summary>View details</summary>

          > Realistic or Historical War Setting
          > Answer "Yes" if the game has a realistic war setting as its main theme. This includes historic and recent as well as ongoing military or political conflicts. This must also be confirmed for products with fictional conflicts or in which some historical facts are altered as long as the setting or storyline is rooted in real life events.
          > Answer "No" if the game only references war in text or dialogue or where only a small portion of the gameplay takes place within a war scenario. War themes set in the distant future or in purely fictional universes without any parallels to history or present should also not be indicated here.
          </details>

          - ( ) Yes
          - ( ) No
          - _Answer:_ 
        - **Q11** (pick one) Can innocent or defenseless characters be seriously injured or killed?
          <details><summary>View details</summary>

          > Violence Towards Vulnerable or Defenseless Characters
          > Innocent characters are bystanders that are not necessarily involved in the game's objective. The uninvolved characters must be visibly vulnerable to the attacks by either being permanently injured or killed. If the game actively encourages the killing of defenseless characters, this must always be confirmed with "Yes." This includes mass killings of innocent characters (pedestrians, shoppers, children in a school).
          > These actions occur "without consequences" when the perpetrator can commit them without penalty or drawback, and "with consequences" when something negative occurs to the perpetrator (e.g., the game restarts after shooting a civilian, police arrest the character).
          </details>

          - ( ) No
          - ( ) Yes, with penalties
          - ( ) Yes, without penalties
          - _Answer:_ 
        - **Q12** (pick one) Are there any fierce sounds, sinister or intimidating characters, or dark overtones associated with this violence?
          <details><summary>View details</summary>

          > Fierce Sounds, Dark Overtones, or Disturbing Elements
          > The violence in the game is accompanied by loud explosions, screams and/or fearsome characters.
          </details>

          - ( ) Yes
          - ( ) No
          - _Answer:_ 
      - [ ] Violence against anything other than humans (e.g., animals, fantasy creatures, robots, vehicles)
          > Violence Against Anything Other Than Humans
          > Violence against anything that does not fit the definition of human should be considered here. This includes monsters, robots, aliens and animals.
        - **Q13** (pick one) In what kind of setting (context, storyline) does the violence occur?
          <details><summary>View details</summary>

          > Setting
          > The setting of a game refers to the universe/storyline in which the action takes place.
          > Fantastical: A Fantastical setting is a setting that is not substantially similar to the real world.
          </details>

          - ( ) Fantastical
          - ( ) Realistic
          - _Answer:_ 
        - **Q14** (pick one) Does the game have a pixelated or childlike style?
          <details><summary>View details</summary>

          > Pixelated or Childlike Style
          > A childlike style is more likely to appeal to younger children. Such a style may include (but is not limited to): a fantastical theme, bright colors, playful music, cheerful sounds and/or an overall cartoon-like atmosphere.
          > A pixelated style is one in which characters appear blocky, such as in an early arcade or retro game.
          </details>

          - ( ) Yes
            - **Q15** (pick one) How would you describe the reactions to violence?
              <details><summary>View details</summary>

              > Reactions
              > This refers to how reactions to violent acts are portrayed.
              > Unrealistic: Characters react to violence in a way that is not representative of real life, such as by disappearing or by being so small as to obscure what is happening. The key is the reaction to violent action. If a realistically depicted character reacts to violence in an exaggerated or nonsensical way, this would still be considered an unrealistic portrayal of violence despite the fact that the character may appear "photorealistic" in depiction.
              </details>

              - ( ) Unrealistic
              - ( ) Realistic
              - _Answer:_ 
          - ( ) No
            - **Q16** (pick one) How would you describe the reactions to violence?
              <details><summary>View details</summary>

              > Reactions
              > This refers to how reactions to violent acts are portrayed.
              > Unrealistic: Characters react to violence in a way that is not representative of real life, such as by disappearing or by being so small as to obscure what is happening. The key is the reaction to violent action. If a realistically depicted character reacts to violence in an exaggerated or nonsensical way, this would still be considered an unrealistic portrayal of violence despite the fact that the character may appear "photorealistic" in depiction.
              </details>

              - ( ) Unrealistic
              - ( ) Realistic
              - _Answer:_ 
          - _Answer:_ 
        - **Q17** (check all that apply) How is this violence presented in the game?
          <details><summary>View details</summary>

          > Presentation
          > A violent act might be interpreted differently based on how close a player is to the action and how frequently this content occurs. (Tabs: Referred To / Implied / Distant / Close-up)
          > Referred To: Some games might not have violence as part of the primary game mechanic, but instead have a storyline or plot point involving a violent act that is communicated strictly as described - not visually, but referred to via text or dialogue such as a newspaper headline referring to a murder or two characters discussing a foiled assassination plot.
          </details>

          - [ ] Referred to
          - [ ] Rarely depicted from a distant perspective
          - [ ] Often depicted from a distant perspective
          - [ ] Rarely depicted from a close-up perspective
          - [ ] Often depicted from a close-up perspective
          - _Answer:_ 
        - **Q18** (pick one) What is the level of blood and/or gore associated with this violence?
          <details><summary>View details</summary>

          > Blood and Gore
          > This section describes how much blood and/or gore is associated with the acts of violence. (Tabs: Mild / Limited, Moderate, High)
          > Mild / Limited: While there is some blood, its use is constrained to very limited and purposeful uses. Examples: infrequent pools of static blood in a crime-solving game indicating that a murder took place at that location; brief puffs of blood in a shooting game that indicate to the player that the target has been hit.
          </details>

          - ( ) None
          - ( ) Mild/Limited
          - ( ) Moderate
          - ( ) High
          - _Answer:_ 
        - **Q19** (pick one) Do any of these creatures behave or respond like humans?
          <details><summary>View details</summary>

          > Creatures Behave Like Humans
          > Applies when fantasy figures such as aliens or monsters transmit human-like characteristics by audiovisual means of expression, even if they were introduced as nonhuman. An important indicator is the characters' capability of suffering.
          </details>

          - ( ) Yes
          - ( ) No
          - _Answer:_ 
        - **Q20** (pick one) Is any of this violence against real-world animals?
          - ( ) Yes
          - ( ) No
          - _Answer:_ 
        - **Q21** (pick one) Are there any fierce sounds, sinister or intimidating characters, or dark overtones associated with this violence?
          <details><summary>View details</summary>

          > Fierce Sounds, Dark Overtones, or Disturbing Elements
          > The violence in the game is accompanied by loud explosions, screams and/or fearsome characters.
          </details>

          - ( ) Yes
          - ( ) No
          - _Answer:_ 
      - [ ] Disturbing or gory images without a violent act shown.
        - **Q22** (pick one) How explicitly depicted are these disturbing or gory images?
          <details><summary>View details</summary>

          > Disturbing or Gory Images without a Violent Act Shown
          > Post-action visuals such as coming upon a dead body. While no violent act is shown, the images suggest that a violent act has taken place. (Tabs: Limited / Moderate / Graphic Detail)
          > Limited Detail: Limited injuries may be shown, such as minimal cuts and bruising.
          </details>

          - ( ) Limited Detail
          - ( ) Moderate Detail
          - ( ) Graphic Detail
          - _Answer:_ 
      - [ ] Blood that isn't directly related to a violent act (e.g., blood on clothing, blood in the background, blood resulting from performing surgery)
        - **Q23** (pick one) What best describes this type of blood in the game:
          <details><summary>View details</summary>

          > Blood Unrelated to Violent Acts
          > Situations where there is blood, but it is not directly connected to a violent action, e.g. blood on a character's shirt or blood from performing surgery.
          </details>

          - ( ) Small and infrequent
          - ( ) Large or frequent
          - _Answer:_ 
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

### Fear

**Roblox guidance:**

> Scary vs. horrifying. "Scary" means unsettling to young children (dark environments, spooky sounds, a dark haunted-house atmosphere). "Horrifying" means strong dread or terror (any type of jump scare, sustained tension).
> Sound design matters. Intense audio like screams and eerie music can affect the rating even without visuals.
> First person camera. First-person games can intensify fear effects and are rated accordingly.

- **Q24** (pick one) Does the game contain pictures or sounds likely to be scary, horrifying, or disturbing? Please note that this question does not refer to user-generated content.
  - ( ) Yes
    - **Q25** (check all that apply) Please select all that the game includes:
      - [ ] Scary elements
          > Scary Elements
          > Players do not actually see or hear anything specifically violent but because of the sounds or depictions the overall theme may be frightening to young children (e.g., haunting or aggressive music, entering a haunted house, background screams or rustling in the undergrowth).
        - **Q26** (pick one) How frequent are the scary elements?
          - ( ) Rare
          - ( ) Often
          - _Answer:_ 
      - [ ] Horrifying elements
          > Horrifying Elements
          > Sequences that elicit a strong sense of threat, dread or terror, e.g. terrified human characters in danger, or 'jump scares' in which threatening characters suddenly appear. VR/first-person survival/horror games typically create these strong feelings of threat or dread.
        - **Q27** (pick one) How frequent are the horrifying elements?
          - ( ) Rare
          - ( ) Often
            - **Q28** (pick one) Is there an intense and unrelenting sense of imminent threat?
              <details><summary>View details</summary>

              > Intense and Unrelenting Sense of Imminent Threat
              > Games featuring constant and intense sequences of horror, e.g. characters being chased by others that intend to eat or tear them apart, humans relentlessly threatened with imminent death if caught, or restrained characters threatened with torture.
              </details>

              - ( ) Yes
              - ( ) No
              - _Answer:_ 
          - _Answer:_ 
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

### Sexuality, Suggestiveness, or Dating Games

**Roblox guidance:**

> Roblox Community Standards prohibit sexual content, real-world dating games, nudity, and sexual violence. If your game includes any of this content, please update your game.

- **Q29** (pick one) Does the game contain inferences of, references to, or depictions of sexuality, sexual violence, suggestiveness, dating games, revealing attire, or nudity? Please note that this question does not refer to user-generated content.
  - ( ) Yes
    - **Q30** (check all that apply) Please select all that the game includes:
      - [ ] Sexual Activity - Includes both moving and still images of sexual activity
        - **Q31** (pick one) How often do sexual acts occur?
          - ( ) Rarely
          - ( ) Often
          - _Answer:_ 
        - **Q32** (pick one) What is the duration of these scenes?
          - ( ) Brief
          - ( ) Prolonged
          - _Answer:_ 
        - **Q33** (check all that apply) How would you describe the depiction of these scenes? Please check all that apply.
          <details><summary>View details</summary>

          > Depictions of Sexual Activity (Tabs: Obscured / Innuendo, Shown with No Nudity, Partial Nudity, Full Frontal Nudity)
          > Obscured / Innuendo: select if the sex act is either entirely off-camera or completely blocked from view.
          </details>

          - [ ] Obscured/Innuendo - Sex act is either entirely off-camera or completely blocked from view
          - [ ] Shown with No Nudity - Characters are depicted in a sexual act but no nudity is shown
          - [ ] Shown with Partial Nudity - Breasts, Buttocks
          - [ ] Shown with Full Frontal Nudity
          - _Answer:_ 
        - **Q34** (pick one) Do any of these sex acts feature characters that appear to be younger than 18?
          - ( ) Yes
          - ( ) No
          - _Answer:_ 
      - [ ] Suggestive/Sexual Themes or References
        - **Q35** (check all that apply) How would you describe the suggestive/sexual themes contained in the game? Please check all that apply.
          - [ ] Suggestive references and innuendo in text, dialogue, or heard
              > Suggestive References or Innuendo
              > Suggestive or provocative references that can be indirect. Romantic dialogue such as "I'm in love" or "She's the prettiest girl I've ever seen" would NOT be considered suggestive.
          - [ ] Overtly sexual situations or visually depicted innuendo
              > Overtly Sexual Situations
              > Situations that are sexual but do not culminate in the depiction of a sex act (lap dances, before/after bedroom scenes, scantily clad characters in sexually suggestive poses, scenes creating sexual tension).
          - [ ] References to sexual activity without descriptive detail
              > References to Sex without Detail
              > References to sex or sexuality that do not go into descriptive or graphic detail.
          - [ ] References to sexual activity with descriptive detail
              > References to Sex with Detail
              > References to sex or sexuality that go into descriptive or graphic detail.
          - [ ] Sexual situations involving those who appear to be under 18
              > Under 18 Sexual Situations
              > Characters in the game appear to be children or young teenagers in overtly sexual situations.
          - _Answer:_ 
      - [ ] Dating Games – Interactive dating, marriage, or other romantic relationships between game characters
        - **Q36** (pick one) Are these dating games prominently featured or a strong focus of the product?
          - ( ) Yes
          - ( ) No
          - _Answer:_ 
      - [ ] Nudity or Revealing Outfits
        - **Q37** (check all that apply) Please select all that the game includes:
          - [ ] Revealing Outfits
            - **Q38** (pick one) How frequently are revealing outfits depicted?
              - ( ) Rarely
              - ( ) Often
              - _Answer:_ 
            - **Q39** (pick one) Are these revealing outfits ever depicted in an erotic or provocative setting or context?
              <details><summary>View details</summary>

              > Erotic/Provocative Setting or Context
              > The character appears in an erotic/provocative setting, or close-ups or other accentuation of body parts in an erotic/provocative manner.
              </details>

              - ( ) Yes
              - ( ) No
              - _Answer:_ 
            - **Q40** (pick one) Do these outfits ever appear to be out-of-place, such as a bikini worn on the battlefield or solely wearing undergarments in public?
              - ( ) Yes
              - ( ) No
              - _Answer:_ 
          - [ ] Nudity
            - **Q41** (check all that apply) Please select all that the game includes:
              - [ ] Human Buttocks
                - **Q42** (pick one) How frequently do the human buttocks appear?
                  - ( ) Rarely
                  - ( ) Often
                  - _Answer:_ 
              - [ ] Nipple-less Breasts or Breasts with Minimal Coverage, e.g., pasties, long hair
                - **Q43** (pick one) How frequently do the nipple-less breasts appear?
                  - ( ) Rarely
                  - ( ) Often
                  - _Answer:_ 
              - [ ] Female Fantasy Creatures' Breasts, e.g., harpies
                - **Q44** (pick one) How frequently do the fantasy creatures' breasts appear?
                  - ( ) Rarely
                  - ( ) Often
                  - _Answer:_ 
              - [ ] Female Human Breasts with Nipples
                - **Q45** (pick one) How frequently do the female human breasts with nipples appear?
                  - ( ) Rarely
                  - ( ) Often
                  - _Answer:_ 
              - [ ] Genitalia
                - **Q46** (pick one) How frequently does the genitalia appear?
                  - ( ) Rarely
                  - ( ) Often
                  - _Answer:_ 
              - _Answer:_ 
            - **Q47** (pick one) Is any of this content in an erotic, provocative setting or context?
              <details><summary>View details</summary>

              > Erotic/Provocative Setting or Context
              > The character appears in an erotic/provocative setting, or close-ups or other accentuation of body parts in an erotic/provocative manner.
              </details>

              - ( ) Yes
              - ( ) No
              - _Answer:_ 
          - _Answer:_ 
      - [ ] Depictions of or References to Sexual Violence
        - **Q48** (pick one) How is the sexual violence in the game presented?
          - ( ) Visually depicted
          - ( ) Referred to only
          - _Answer:_ 
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

### Gambling Themes, Simulated Gambling, or Real Gambling

**Roblox guidance:**

> Roblox Community Standards prohibit simulated and real gambling with Robux or real money.
> Gambling themes. Unplayable or non-interactive casino decorations, gambling props, or environments qualify as "gambling themes."

- **Q49** (pick one) Does the game contain gambling, simulations of casino gambling/bingo, or gambling themes? Please note that this question does not refer to user-generated content.
  - ( ) Yes
    - **Q50** (check all that apply) Please select all that the game includes:
      - [ ] Gambling themes
          > Gambling Themes
          > Images and activities typically associated with real-world gambling even if not directly simulating gambling: slot machine graphics, "Jackpot" win screens with raining coins, or other imagery evoking casinos, gambling halls, or racetrack betting.
        - **Q51** (pick one) Are these gambling themes prominently featured or a strong focus of the product?
          - ( ) Yes
          - ( ) No
          - _Answer:_ 
      - [ ] Playable bingo games
        - **Q52** (pick one) Can playing these bingo games reward cash payouts or rewards of significant monetary value?
          <details><summary>View details</summary>

          > Cash Payouts
          > "Cash payouts" refers to real currency to be paid.
          </details>

          - ( ) Yes
            - **Q53** (pick one) Does the game include the ability or requirement to wager, purchase entrance fees, additional chances to win, or any other purchases potentially related to winning cash payouts or rewards of significant monetary value from these bingo games?
              - ( ) Yes
              - ( ) No
              - _Answer:_ 
          - ( ) No
          - _Answer:_ 
      - [ ] Playable casino games, lotteries, or racetrack betting
          > Casinos, Lotteries, or Racetrack Gambling
          > Interactive games normally played in casinos, gambling halls, horse tracks. Any interactive activity associated with gambling in the real world (bingo has its own option). Games that teach card games usually played for money, or how to play the odds in horse racing, must be disclosed. Does not cover betting that is simply part of the storyline or occurs in the background.
        - **Q54** (pick one) Can playing these casino games, lotteries, or racetrack betting games reward cash payouts or rewards of significant monetary value?
          <details><summary>View details</summary>

          > Cash Payouts
          > "Cash payouts" refers to real currency to be paid.
          </details>

          - ( ) Yes
            - **Q55** (pick one) Does the game include the ability or requirement to wager, purchase entrance fees, additional chances to win, or any other purchases potentially related to winning cash payouts or rewards of significant monetary value from these casino games, lotteries, or racetrack betting games?
              - ( ) Yes
              - ( ) No
              - _Answer:_ 
          - ( ) No
          - _Answer:_ 
      - [ ] Any other games that use in-game currency/tokens to play and can reward the same currency through gameplay.
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

### Language

**Roblox guidance:**

> Roblox Community Standards prohibit slurs, hate speech, strong language used in a sexual context. Other strong language is allowed for games targeting 18+ users.
> Answer based on your game content. This includes language in your scripts, dialogue, signs, audio, cutscenes, and whether you allow 'strong language' under your game's Communication Settings.
> Mild vs. strong profanity. IARC distinguishes between mild profanity (e.g., "damn," "hell") and stronger language. Classify any scripted language accurately.

- **Q56** (pick one) Does the game contain any potentially offensive language? Please note that this question does not refer to user-generated content.
  - ( ) Yes
    - **Q57** (check all that apply) Please select all that the game includes:
      - [ ] Minor profanities (e.g., "go to hell")
        - **Q58** (pick one) How frequently do minor profanities occur?
          - ( ) Rarely
          - ( ) Often
          - _Answer:_ 
      - [ ] Moderate swearing or other language or gestures that could be considered moderately or significantly offensive
          > Moderate Swearing or Offensive Gestures
          > Examples include "shit," "asshole," and using the middle finger.
        - **Q59** (pick one) How frequently does moderate swearing occur?
          - ( ) Rarely
          - ( ) Often
          - _Answer:_ 
      - [ ] Discriminatory language (against race, religion, sex, etc...)
        - **Q60** (pick one) How frequently does discriminatory language occur?
          - ( ) Rarely
          - ( ) Often
          - _Answer:_ 
      - [ ] Sexual expletives
          > Sexual Expletives
          > Examples include "fuck" and "cunt."
        - **Q61** (pick one) How frequently do sexual expletives occur?
          - ( ) Rarely
          - ( ) Often
          - _Answer:_ 
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

### Controlled Substance

**Roblox guidance:**

> Roblox Community Standards prohibit depictions or references to illegal drugs or tobacco in any game. Alcohol is allowed in games 18+.
> Fantasy drugs. This refers to fictional substances that mimic real world illegal or illicit drugs. This does not include health potions, speed boosts, or power ups that don't resemble real-world substances.
> Alcohol. Decorative references, like bars, potion shops, or background bottles that visually reference alcohol qualify, even if players can't interact with them.

- **Q62** (pick one) Does the game contain any reference to or use of drugs, alcohol, or tobacco? Please note that this question does not refer to user-generated content.
  - ( ) Yes
    - **Q63** (check all that apply) Please select all that the game includes:
      - [ ] Illegal or Recreational Drugs
          > Illegal or Recreational Drugs
          > Drugs that are typically illegal, or used without medical justification. Must be real, not fantasy drugs.
        - **Q64** (check all that apply) Illegal or Recreational Drugs
          <details><summary>View details</summary>

          > Illegal or Recreational Drugs (Tabs: Reference / Use / Encourages/Glamorizes)
          > Reference: text, dialogue, lyrics, and/or images of illegal/recreational drugs.
          </details>

          - [ ] Reference
          - [ ] Use
            - **Q65** (pick one) Is the use of illegal or recreational drugs interactive?
              <details><summary>View details</summary>

              > Interactive Use of Illegal Drugs
              > The player's input may influence actions and/or the character can actively choose to use drugs or control the drug use (e.g. choosing to light a joint, controlling the amount consumed). Simply touching or running past a depiction of a drug typically does not count.
              </details>

              - ( ) Yes
              - ( ) No
              - _Answer:_ 
            - **Q66** (pick one) Is the use of illegal or recreational drugs related to incentives or rewards?
              <details><summary>View details</summary>

              > Incentives for Illegal Drugs
              > The player is given a reward like a special ability (super-speed), a more powerful weapon, or easier progress from using the drug. A storyline referencing the drug trade typically does not count.
              </details>

              - ( ) Yes
              - ( ) No
              - _Answer:_ 
          - [ ] Encourages/Glamorizes
          - [ ] Detailed Instruction for Use
          - _Answer:_ 
      - [ ] Fantasy Drugs
          > Fantasy Drugs
          > Drugs that do not exist in real life but mirror the effects of real-world drugs. Drug slang ("getting high," "junkie," "dealer") or paraphernalia (vials, syringes, bongs) usually indicate this. Healing/health potions and mushroom power-ups are NOT fantasy drugs without these references.
        - **Q67** (check all that apply) Fantasy Drugs
          <details><summary>View details</summary>

          > Fantasy Drugs (Tabs: Reference / Use / Encourages/Glamorizes)
          > Reference: text, dialogue, lyrics, and/or images of fantasy drugs.
          </details>

          - [ ] Reference
          - [ ] Use
          - [ ] Encourages/Glamorizes
          - _Answer:_ 
        - **Q68** (pick one) How frequently do fantasy drugs occur?
          - ( ) Rarely
          - ( ) Often
          - _Answer:_ 
      - [ ] Medical Drugs
          > Medical Drugs
          > Drugs not typically illegal but available for medical purposes. Even if abused, if they can be made available for medical purposes they count as medical drugs.
        - **Q69** (check all that apply) Medical Drugs
          <details><summary>View details</summary>

          > Medical Drugs (Tabs: Reference / Use / Encourages/Glamorizes)
          > Reference: text, dialogue, lyrics, and/or images of medical drugs.
          </details>

          - [ ] Reference
          - [ ] Use
          - [ ] Encourages/Glamorizes
          - _Answer:_ 
        - **Q70** (pick one) How frequently do medical drugs occur?
          - ( ) Rarely
          - ( ) Often
          - _Answer:_ 
      - [ ] Alcohol
        - **Q71** (check all that apply) Alcohol
          <details><summary>View details</summary>

          > Alcohol (Tabs: Reference / Use / Encourages/Glamorizes)
          > Reference: text, dialogue, lyrics, and/or images of alcohol.
          </details>

          - [ ] Reference
          - [ ] Use
            - **Q72** (pick one) Can the player ever use alcohol in a first-person perspective?
              - ( ) Yes
              - ( ) No
              - _Answer:_ 
          - [ ] Encourages/Glamorizes
          - _Answer:_ 
        - **Q73** (pick one) How frequently does this alcohol content occur?
          - ( ) Rarely
          - ( ) Often
          - _Answer:_ 
      - [ ] Tobacco
        - **Q74** (check all that apply) Tobacco
          <details><summary>View details</summary>

          > Tobacco (Tabs: Reference / Use / Encourages/Glamorizes)
          > Reference: text, dialogue, lyrics, and/or images of tobacco products.
          </details>

          - [ ] Reference
          - [ ] Use
            - **Q75** (pick one) Can the player ever use tobacco in a first-person perspective?
              - ( ) Yes
              - ( ) No
              - _Answer:_ 
          - [ ] Encourages/Glamorizes
          - _Answer:_ 
        - **Q76** (pick one) How frequently does this tobacco content occur?
          - ( ) Rarely
          - ( ) Often
          - _Answer:_ 
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

### Crude Humor

**Roblox guidance:**

> Roblox Community Standards prohibit realistic depictions and descriptions of vomit or feces.
> Developer content only. Answer based on your game content (sound effects, visual gags, scripted animations). Player behavior and chat do not apply.
> Sound effects count. Belching and flatulence audio qualify even without visual depictions.

- **Q77** (pick one) Does the game contain any bodily functions such as belching, flatulence, or vomiting when used for humorous purposes? Please note that this question does not refer to user-generated content.
  - ( ) Yes
    - **Q78** (check all that apply) What bodily functions are used for humorous purposes in the game? Please check all that apply.
      - [ ] Mucus, belching, flatulence sounds
      - [ ] Flatulence (with depiction of "flatulence cloud"), whimsical depictions of feces ("poo coils"), vomiting
      - [ ] Urination, urine, realistically depicted feces
      - [ ] Act of human defecation visually depicted
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

### Digital Purchases, Cash Convertible Rewards, or NFTs

**Roblox guidance:**

> Robux purchases count. If players buy items, passes, or currency in your game using Robux, select "Yes" for digital purchases.
> Paid random items. If purchases result in randomized rewards (egg hatching, mystery boxes, gacha), this qualifies as a purchase that includes a random element. Select "Yes."
> Paid item trading. If players can trade purchased items with each other, select "Yes."

- **Q79** (pick one) Does the game include the purchase or sale of digital goods, cash rewards, gift cards, play-to-earn features, convertible cryptocurrency rewards, or the issuance of transferable digital assets (e.g., NFTs)?
  - ( ) Yes
    - **Q80** (check all that apply) Please select all that the game includes:
      - [ ] Purchases of digital goods
          > Digital Purchases
          > Purchases for digital goods completed directly from within the game, typically additional content or premiums (unlocking levels or power-ups for a fee, premium upgrades, downloadable songs).
        - **Q81** (pick one) Can these purchases include random items where the purchaser doesn't know what specific items or features they will receive (e.g., loot boxes), the purchase of items that will be used to create or unlock an unknown item or feature (e.g., a key to unlock a loot box, material used to craft a random item), items that can improve the rate of earning random items (e.g., random drop boosts), or any other chance-based purchases?
          <details><summary>View details</summary>

          > Random Prizes
          > Example: purchasing a treasure chest that may include one of five different items.
          </details>

          - ( ) Yes
          - ( ) No
          - _Answer:_ 
        - **Q82** (pick one) Does the game have a system for players to trade items with each other using real money or in-game currency purchased with real money? (e.g. auction house, item exchange)
          - ( ) Yes
          - ( ) No
          - _Answer:_ 
      - [ ] Cash Convertible Rewards - Cash rewards, real-world items of significant monetary value, convertible cryptocurrency rewards or other play-to-earn mechanics
        - **Q83** (pick one) Does the game include the ability or requirement to wager, purchase entrance fees, additional chances to win, boosts, or any other purchases potentially related to earning or winning cash rewards or rewards of significant monetary value?
          - ( ) Yes
          - ( ) No
          - _Answer:_ 
      - [ ] Issuance (e.g., minting) of transferable digital assets (e.g., NFTs)
        - **Q84** (pick one) Is the issuance of these digital assets a significant or promoted aspect of the product?
          - ( ) Yes
          - ( ) No
          - _Answer:_ 
        - **Q85** (pick one) Does the game contain an integrated marketplace for these assets or promote/feature a particular marketplace for these assets?
          - ( ) Yes
          - ( ) No
          - _Answer:_ 
        - **Q86** (pick one) Does the game include the ability or requirement to make any purchases related to the issuance or earning of these digital assets?
          - ( ) Yes
          - ( ) No
          - _Answer:_ 
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

### Miscellaneous

**Roblox guidance:**

> Safety tools. Roblox provides a built-in chat system, counts, platform-level blocking, reporting, moderation, and can limit chat to friends only. These answers are marked "Yes."
> Roblox does not allow the sharing of precise location. This answer is marked "No."
> Roblox Community Standards prohibit any depiction, reference to, or iconography of terrorist or extremist organizations, as well as content that recreates or imitates real-world sensitive events. If your game includes any of this content, please update your game.

- **Q87** (pick one) Does the game natively allow users to interact or exchange content with other users through voice communication, text, or sharing images or audio?
  <details><summary>View details</summary>

  > Online Interaction or Content Exchange
  > Answer "Yes" if users can freely exchange content they have created: communicate between users, comment, share photos, etc. Only consider the game's native services, not secondary apps. Multiplayer functionality by itself (no means for communication or sharing) does not require "Yes".
  </details>

  - ( ) Yes
    - **Q88** (pick one) Does the game include the ability to block users or user-generated content?
      - ( ) Yes
      - ( ) No
      - _Answer:_ 
    - **Q89** (pick one) Does the game include the ability to report users or user-generated content?
      - ( ) Yes
      - ( ) No
      - _Answer:_ 
    - **Q90** (pick one) Does the game include chat moderation?
      - ( ) Yes
      - ( ) No
      - _Answer:_ 
    - **Q91** (pick one) Can interactions in the game be limited to invited friends only?
      - ( ) Yes
      - ( ) No
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 
- **Q92** (pick one) Does the game share the user's current and precise physical location with other users?
  <details><summary>View details</summary>

  > Displays User's Location to Others
  > Answer "Yes" only if the game transmits the user's current, precise location to other people (players could find each other in the real world). Broad location (city, country) is not precise. Using location only for server selection or default language is "No".
  </details>

  - ( ) Yes
  - ( ) No
  - _Answer:_ 
- **Q93** (pick one) Does the game contain any swastikas, other Nazi symbols or propaganda deemed unconstitutional in Germany?
  <details><summary>View details</summary>

  > Nazi Symbols or References
  > "YES" if: the Nazi swastika, SS-runes, "Heil Hitler" / Hitlergruß, glorifying portraits or busts of Hitler, Nazi propaganda songs. "NO" for the Iron Cross, the Reichskriegsflagge without swastika, or mentioning Hitler/the Nazi regime in a non-glorifying context.
  </details>

  - ( ) Yes
  - ( ) No
  - _Answer:_ 
- **Q94** (pick one) Does the game contain any content that can substantially erode the national identity of the Republic of Korea by describing anti-national acts or distorting historical facts?
  - ( ) Yes
  - ( ) No
  - _Answer:_ 
- **Q95** (pick one) Does the game advocate committing acts of terrorism?
  <details><summary>View details</summary>

  > Advocacy of Real-World Terrorism
  > The game advocates or praises a real-world terrorist act or instructs how to commit terrorism. High threshold: does not include games where the player fights terrorists or fictional "terrorist" characters in the plot.
  </details>

  - ( ) Yes
  - ( ) No
  - _Answer:_ 
- **Q96** (pick one) Does the game contain realistic descriptions of crimes (e.g., robbery, kidnapping) or techniques that can be used in criminal offenses?
  - ( ) Yes
    - **Q97** (pick one) Are these crimes or criminal techniques likely to be imitated by children or youths?
      - ( ) Yes
      - ( ) No
      - _Answer:_ 
    - **Q98** (pick one) Are there detailed descriptions of techniques that could be used in criminal offenses?
      <details><summary>View details</summary>

      > Criminal Instruction
      > Very detailed, specific instruction that would let players commit a real-world crime (e.g. how to make a Molotov cocktail or break into a car). Playing a fictional criminal character typically does not count.
      </details>

      - ( ) Yes
      - ( ) No
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

## Step 3 — Roblox questions

### Social Hangout

- **R1** (pick one) Is the primary theme or activity of this experience a social hangout?
  > Social hangout: Experiences where the primary theme or activity is to talk to or interact with other players using voice or text chat. This includes hangouts, vibe games, socializing spaces, and supportive places like sad rooms.
  > If your title or description includes content referencing social hangouts, your experience will be classified as a social hangout.
  > Do NOT measure: Experiences where the primary theme or activity is roleplay. To be considered a roleplay experience the roleplay components - such as adopting a new role and using in-game items to play your role with - must be central to the experience.
  - ( ) Yes
    - **R2** (pick one) Does your experience include private spaces?
      > Private spaces: Enclosed spaces that meet both of the following two criteria: designed for activities that are personal and secluded (e.g., sleeping, changing clothes, bathing); designed for one person or for a very small number of people (e.g. bathroom stall, bedroom, small tent).
      - ( ) Yes
      - ( ) No
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

### Free-form User Creation

- **R3** (pick one) Does this experience include free-form user creation?
  > Free-form user creation: In-game, free-form drawing or creation (e.g., writing or drawing on a chalkboard, whiteboard, or with spray paint).
  > Do NOT measure: In-experience user creations assembled with 3D assets (e.g., building a house, creating short-form videos, or creating an outfit) or that go through Roblox moderation before being published/replicated. This does not apply to AI APIs (Mesh Generation API, Text Generation API) provided by Roblox.
  - ( ) Yes
  - ( ) No
  - _Answer:_ 

### Sensitive Issues

- **R4** (pick one) Is the primary theme of this experience a sensitive issue?
  > Primary theme: a majority of the content or gameplay refers to the sensitive issue.
  > Sensitive issue: a current sensitive social, political, or religious issue that is both polarizing and emotionally charged.
  > Do NOT measure: Experiences that include content related to sensitive issues or the people implicated by them, but are not primarily themed on that issue (e.g. a religious building in a city role play, guns in first-person shooters, or a national holiday parade in a hangout experience).
  - ( ) Yes
  - ( ) No
  - _Answer:_ 

### Cross-Experience Content

- **R5** (pick one) Does your experience allow users to view content that was captured from other experiences on Roblox?
  - ( ) Yes
  - ( ) No
  - _Answer:_ 

### AI Interaction

- **R6** (pick one) Does your experience allow users to interact with Generative AI components?
  > AI Interaction: Experiences where a user can interact with a Generative AI model in any way where these interactions trigger a response of any kind from the model. This includes text and voice chat, images, 3D generations, avatar movement, etc.
  > Do NOT measure: Experiences developed using AI or Generative AI, but where users do not interact with Generative AI.
  - ( ) Yes
    - **R7** (pick one) What type of interactions does your experience allow between users and a Generative AI model?
      > Extended Interactions: Experiences with at least one of the following criteria: cross-session memory is enabled (context of a user's prior interaction with AI can be saved and loaded into subsequent sessions); the experience's main theme or purpose is for users to continuously interact with a generative AI bot or character, without a time limit.
      > Limited Interactions: All experiences that do not include Extended Interactions.
      - ( ) Limited
      - ( ) Extended
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

### Media Sharing

- **R8** (pick one) Does your experience allow users to share media content (videos, images, text, audio, 3D models) from their gameplay that other users can see?
  - ( ) Yes
    - **R9** (pick one) Does this experience respect the IsContentSharingAllowed policy API?
      > Learn about IsContentSharingAllowed policy API.
      - ( ) Yes
      - ( ) No
      - _Answer:_ 
  - ( ) No
  - _Answer:_ 

### Continuous Media Feed and Autoplay

- **R10** (pick one) Does your experience contain content feeds with continuous loading or audio/video that plays automatically?
  > Continuous Load: Content automatically loads as the user scrolls, providing a continuous flow without requiring the user to engage in any specific interaction such as manual "load more" actions or separate pagination.
  > Autoplay: Media content (video or audio) automatically begins to play when visible, without requiring user interaction or initiation (e.g. selecting a play button).
  > Do NOT measure: Videos and audios that are playing in the background of the gameplay experience and are not the main focus (for example, videos playing on billboards, audio playing as background music).
  - ( ) Yes
  - ( ) No
  - _Answer:_ 

## Step 4 — Preview

Read-only preview, then a Send button that submits. Shows: (1) Roblox content maturity rating + descriptors (used where IARC ratings are not shown); (2) IARC ratings table with columns Rating system / Rating / Interactive elements / IARC descriptors / Roblox descriptors; (3) Regional limitations table (Location / Descriptors / Age Restriction).

**The Send button submits the rating.** Everything before it only autosaves a draft.

Result when every answer is No:

| System | Rating |
|---|---|
| Roblox | Minimal |
| ACB | General |
| ClassInd | All ages |
| DGSC | General Public |
| ESRB | Everyone |
| Generic | 3+ |
| Gmedia | 3 |
| GRAC | For all ages |
| IGRS | 3+ |
| PEGI | PEGI 3 |
| Russia | All ages |
| USK | Everyone |

## Gaps

- Step 2 for **All Other App Types** was not crawled. Game and Social or Communication produced identical trees.
- Some View-details popups have tabs. Only the first tab's text was captured (Presentation, Blood and Gore, Setting, Reactions, Depictions of Sexual Activity, drug Reference/Use tabs).
- Example screenshots inside the popups were not saved.
