From: "polachok" <polachok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] roxterm: 3.7.5 -> 3.11.1
Date: Fri, 12 Nov 2021 17:31:04 +0000
Message-ID: <145659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145659
X-GitHub-Login: polachok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

3.7.5 segfaults a lot, I've been using 3.11.1 for a day and it hasn't crashed once

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145659
base-commit: e0cd6b7ff51b54a6d44e9c897abb684f2bced40e
