
# Day 1 - Git and GitHub Collaboration

## Training Objective

Understand Git and GitHub workflows and learn how to manage code changes effectively.

## 1. Topics Covered

- Version Control
- Git vs GitHub
- Local and Remote Repositories
- Git Staging Area
- Commits and Commit History
- Branching and Merging
- Merge Conflicts
- Pull Requests
- GitHub Issues
- .gitignore

## 2. Key Learnings

1. Git is a distributed version control system. It tracks changes locally, while a remote repository allows developers to share and synchronize their work.

2. Staging selects the changes to include in the next commit. A commit saves those staged changes as a snapshot in the repository history.

3. Branches allow developers to work independently. Merging combines changes, while merge conflicts occur when Git cannot automatically reconcile competing changes.

## 3. Recall Answers

### 1. When should you use `fetch`, `pull`, `merge`, or `rebase`?

- **`git fetch`:** To download remote updates and inspect them safely without changing your working branch.
- **`git pull`:** To fetch remote changes and immediately integrate them into your current branch.
- **`git merge`:** To combine branch histories while preserving exact commit history (especially on shared branches).
- **`git rebase`:** To replay local, unpushed commits onto a new base for a linear history before opening a PR.

### 2. What causes a merge conflict?

A merge conflict occurs when two branches modify the same line of a file differently (or one deletes a file the other modifies), requiring manual resolution after removing conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`).

### 3. What is the purpose of a Pull Request?

A Pull Request proposes integrating a feature branch into a target branch (like `main`), providing a checkpoint for code review, discussion, and automated CI checks before merging.

### Additional Concept - .gitignore

The .gitignore file specifies files and directories that Git should ignore when tracking changes. It is commonly used to exclude generated files, build outputs, logs and sensitive local configuration files.

## 4. Commands Practiced

| Command | Purpose |
|---|---|
| `git status` | Check working tree status |
| `git branch` | List local branches |
| `git branch --show-current` | Display current branch |
| `git switch -c day-1` | Create and switch to a new branch |
| `git switch day-1` | Switch to an existing branch |
| `git switch -c conflict-demo` | Create and switch to a branch |
| `git add README.md` | Stage a specific file |
| `git add conflict.txt` | Stage conflict resolution changes |
| `git commit -m "message"` | Create a commit |
| `git log --oneline` | View compact commit history |
| `git log --oneline --graph --all` | Inspect branch and merge history |
| `git diff README.md` | Inspect changes in README |
| `git merge conflict-demo` | Merge another branch |
| `git push -u origin day-1` | Push branch and set upstream |
| `git pull origin main` | Fetch and integrate remote changes |

## 5. Practical Tasks

### Completed

- Created the GitHub training repository.
- Created GitHub Issue #1 to track Day 1 tasks.
- Created and switched to the `day-1` feature branch.
- Created the `conflict-demo` branch.
- Updated the repository README.
- Practised staging changes using `git add`.
- Created meaningful commits with descriptive messages.
- Inspected commit history using `git log`.
- Created conflicting changes in two branches.
- Reproduced and resolved a merge conflict.
- Verified the resolved conflict file.
- Pushed the feature branch to GitHub.
- Created Pull Request #2.
- Reviewed all three changed files.
- Submitted a PR self-review comment.
- Merged Pull Request #2 into `main`.
- Synchronized the local main branch with GitHub.

## 6. Self-Assessment

| Topic | Status |
|---|---|
| Git and GitHub fundamentals | Completed |
| Local and remote repositories | Completed |
| Staging and commits | Completed |
| Branching and merging | Completed |
| Merge conflicts | Theory and practical completed |
| Pull Request lifecycle | Completed |
| GitHub Issues | Completed |
| .gitignore | Theory completed; practical pending |

## 7. Practical Assessment

- [x] Create two branches with conflicting changes.
- [x] Reproduce a merge conflict.
- [x] Resolve the merge conflict.
- [x] Verify the resolved file.
- [x] Inspect Git commit history.
- [x] Push the feature branch.
- [x] Create Pull Request #2.
- [x] Review changed files.
- [x] Submit PR self-review.
- [x] Merge Pull Request into main.
- [x] Verify final Git history.
- [x] Verify clean working tree.

## 8. Overall Status

B2 Completed - Git and GitHub collaboration workflow successfully demonstrated.

## 9. Final Verification

- Pull Request: #2
- Merge commit: 122e724
- Feature branch: day-1
- Target branch: main
- Working tree: Clean
- Local main branch synchronized with origin/main.

## 10. Issues and Observations

1. Initially worked with the main branch before creating a separate feature branch.
2. Identified the difference between modified and untracked files using `git status`.
3. Practised staging individual files instead of staging all changes.
4. Understood how commits maintain a record of repository changes.
5. Accidentally entered a commit hash as a PowerShell command and understood that commit hashes are identifiers, not executable commands.
6. Used Git's history pager and learned to exit it using `q`.

## 11. Pending Challenges

- Practise .gitignore configuration.
- Complete the independent B3 hands-on lab.
