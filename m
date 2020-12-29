From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix nixUnstable cross compilation
Date: Tue, 29 Dec 2020 21:32:41 +0000
Message-ID: <107909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107909
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Bump nixUnstable to latest
- Fix cross compilation by disabling documentation generation.

###### Things done

- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107909
base-commit: ba4b4aea566ee8783f9196a6b6cefe64cb9ec491
