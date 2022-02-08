From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lswt: init at 1.0.4
Date: Tue, 08 Feb 2022 00:22:52 +0000
Message-ID: <158529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158529
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

lswt is useful for writing scripts that interact with existing windows, such as "raise or run". It currently only works with river afaik since sway uses an older version of the protocol (@Leon-Plickat?)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

ping @colemickens @imMaturana

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158529
base-commit: 79dbdc2138de65160b500b98bcd7f5b11f1bac04
