From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Make backport bot link to criteria, make `CONTRIBUTING.md` more prominent
Date: Sat, 26 Jun 2021 02:46:03 +0000
Message-ID: <128163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128163
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Discussion on NixOS dev chat that:

* Automation tools should instruct their users clearly what tasks are still on the user, linking to the rules instead of requiring that users know their location by heart.
* The `CONTRIBUTING.md` file should not be hidden in `.github`.

###### Things done

- [ ] Somebody needs to figure out how to check that the updated bot config is valid syntax (if that is possible pre-merge).

---

CC from the discussion: @alyssais @lovesegfault @Ma27 @risicle @ryantm @samueldr @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128163
base-commit: e85975942742a3728226ac22a3415f2355bfc897
