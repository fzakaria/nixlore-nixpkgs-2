From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] create OCaml team and add to team-list
Date: Sun, 26 Mar 2023 23:13:00 +0000
Message-ID: <223314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223314
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Created an OCaml entry in the team-list file.
- Add @NixOS/ocaml as CODEOWNERS for OCaml ecosystem

@romildo @superherointj @ulrikstrid should I add you to the team-list entry?

Also @vbgl would you like to join the OCaml team and team-list?


In theory, if I have setup the CODEOWNERS file correctly, we can get a notification everytime the mentioned files get edited.

The CODEOWNERS file seems to give an error indicating that NixOS/ocaml doesn't have write permission to the repository. What does this mean for teams? Edit: Ah I see that every member of the team needs to have write permission for this to work. Not sure what to do about that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/223314
base-commit: 38ebcac57c706a6b35da3a34bec4ca643d80923e
