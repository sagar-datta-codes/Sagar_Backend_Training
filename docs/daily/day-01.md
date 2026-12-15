# Day 1 – Git and GitHub Collaboration


### Key Learnings

1. Git tracks code changes locally, while GitHub hosts remote repositories for collaboration.
2. Staging selects changes for a commit, and commits maintain repository history.
3. Branches support independent development, while merges and pull requests help integrate and review changes.

### Recall Answers

**1. When should you use fetch, pull, merge or rebase?**
- `fetch`: Downloads remote updates without integrating them.
- `pull`: Fetches and integrates remote changes.
- `merge`: Combines branch histories.
- `rebase`: Replays commits onto a new base.

**2. What causes a merge conflict?**

A merge conflict occurs when Git cannot automatically combine competing changes in different branches.

**3. What is the purpose of a Pull Request?**

A Pull Request proposes merging changes into another branch and allows code review before integration.

---

## Official Example Reproduction

### Practical Work

- Created the GitHub training repository.
- Created GitHub Issue #1.
- Created the `day-1` feature branch.
- Created the `conflict-demo` branch.
- Practised staging and committing changes.
- Created and resolved a merge conflict.
- Created Pull Request #2.
- Reviewed the changed files and submitted a self-review.
- Merged the pull request into `main`.
- Configured and tested `.gitignore` rules.
- Committed and pushed the changes.

### Important Git Commands

| Command | Purpose |
|---|---|
| `git status` | Check repository status |
| `git branch` | List branches |
| `git switch -c branch-name` | Create a branch |
| `git add filename` | Stage changes |
| `git commit -m "message"` | Commit changes |
| `git log --oneline --graph --all` | View commit history |
| `git merge branch-name` | Merge a branch |
| `git push` | Push changes |
| `git pull` | Fetch and integrate changes |
| `git check-ignore -v filename` | Verify ignore rules |

---


## Evidence

- Repository: `Sagar_Backend_Training`
- Pull Request: #2
- Merge commit: `122e724`
- Feature branch: `day-1`
- Target branch: `main`

