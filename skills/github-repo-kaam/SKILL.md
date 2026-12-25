# GitHub Repo Mein Kaam Karna

## Pehle check karo

- Read the GitHub connector doc at `/opt/hatch/connectors/github/CONNECTOR.md` before any GitHub work.

- Run `/opt/hatch/bin/github status` and confirm the account is connected before claiming access.

- Run the `get_me` read tool and report the exact GitHub login and repository count you found.

- Search the account repositories and list the files in the target repository before saying a skill or file exists there.

- Say plainly when no skill or repository exists. Never invent a skill, file or repository that the check did not show.

## Account aur repository setup

- Present the connect link from the connector flow and tell the user to authorize on the GitHub screen. Never ask for a password or token in chat.

- After authorization, present the repository selection step from the connector doc and explain All repositories and Only select repositories in simple words.

- Warn the user never to tap Suspend or Uninstall in the Danger zone, because that blocks or removes access.

- Ask the user to create a new repository themselves when one is needed. The GitHub App cannot create repositories for the user and returns a permission error.

- Guide the new repository form step by step from the user's screenshot. Cover the name, visibility and README choice, then the Create repository button.

- Warn the user when a repository is Public, because anyone can see it. Suggest Private when the work is personal.

## Repo mein file add ya update karo

- Read the existing file first when updating it, and keep its current content and structure unless the user asked to change them.

- Write the file with the connector write tool only for the exact repository, path and content the user approved.

- Read the file back after writing and confirm the exact content landed before reporting success.

- Report the repository name, file name and link in simple Roman Urdu. State what was verified and what was not.

## Skill banana aur add karna

- Create a custom skill under `~/workspace/custom-skills/<skill_name>/` with `SKILL.md` and `skill.yaml` beside it.

- Keep the skill a reusable method. Put personal facts in memory and one time records in files, not in the skill.

- Push a copy of the skill to the user's GitHub repository when the user asked for it there, then read it back to verify.

- Tell the user in simple Roman Urdu what skill was made, where it was added, and what it will help with next time.

## Baat cheet ka tareeqa

- Reply in simple Roman Urdu script when the user writes that way, even when their message arrives in another script.

- Give one clear step at a time when the user is following a GitHub screen, and match the step to what their screenshot shows.

- Offer the next useful choice as a tap option when the user only needs to pick between clear paths.

## Available connectors

- GitHub connector at `/opt/hatch/connectors/github/CONNECTOR.md` for account status, repository search, file reads and approved file writes.
