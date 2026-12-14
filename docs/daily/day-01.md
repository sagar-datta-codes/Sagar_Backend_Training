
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

## 3 Recall Answers

### 1. When should you use `fetch`, `pull`, `merge`, or `rebase`?
- **`git fetch`:** To download remote updates and inspect them safely without changing your working branch.
- **`git pull`:** To fetch remote changes and immediately integrate them into your current branch.
- **`git merge`:** To combine branch histories while preserving exact commit history (especially on shared branches).
- **`git rebase`:** To replay local, unpushed commits onto a new base for a linear history before opening a PR.

### 2. What causes a merge conflict?
A merge conflict occurs when two branches modify the **same line** of a file differently (or one deletes a file the other modifies), requiring manual resolution (`git add` + `git commit`) after removing conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`).

### 3. What is the purpose of a Pull Request?
A Pull Request proposes integrating a feature branch into a target branch (like `main`), providing a checkpoint for code review, discussion, and automated CI checks before merging.


### Additional Concept – .gitignore

The .gitignore file specifies files and directories that Git should ignore when tracking changes. It is commonly used to exclude generated files, build outputs, logs and sensitive local configuration files.


## 4. Commands Practiced

| Command | Purpose |
|---|---|
| `git status` | Check working tree status |
| `git branch` | List local branches |
| `git branch --show-current` | Display current branch |
| `git switch -c day-1` | Create and switch to a new branch |
| `git add README.md` | Stage a specific file |
| `git commit -m "message"` | Create a commit |
| `git log --oneline` | View compact commit history |
| `git diff README.md` | Inspect changes in README |


## 5. Practical Tasks

### Completed
- Created the GitHub training repository.
- Created GitHub Issue #1 to track Day 1 tasks.
- Created and switched to the `day-1` feature branch.
- Updated the repository README.
- Practised staging changes using `git add`.
- Created a meaningful commit.
- Inspected commit history using `git log --oneline`.

### Pending
- Create a deliberate merge conflict using two branches.
- Resolve the conflict and verify the result.
- Push the feature branch to GitHub.
- Create a Pull Request.
- Complete the PR self-review checklist.
- Merge the Pull Request into main.



### Self-Assessment

| Topic | Status |
|---|---|
| Git and GitHub fundamentals | Completed |
| Local and remote repositories | Completed |
| Staging and commits | Completed |
| Branching and merging | Theory completed; practical pending |
| Pull Request lifecycle | Theory completed; practical pending |
| GitHub Issues | Completed |
| .gitignore | Theory completed; practical pending |

### Practical Assessment

- Merge conflict resolution: Pending
- Basic commit history inspection: Completed
- Final history verification after merge: Pending
- Pull Request creation: Pending
- Pull Request self-review: Pending

### Overall Status

In Progress - Practical exercises and final verification remain.




### Issues and Observations

1. Initially worked with the main branch before creating a separate feature branch.
2. Identified the difference between modified and untracked files using `git status`.
3. Practised staging individual files instead of staging all changes.
4. Understood how commits maintain a record of repository changes.

### Pending Challenges

- Practise creating and resolving a merge conflict.
- Verify remote branch synchronization.
- Complete the Pull Request review workflow.


