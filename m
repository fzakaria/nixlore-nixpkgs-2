From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wireless: don't attempt fallback on WPA3 only networks
Date: Fri, 04 Feb 2022 07:50:31 +0000
Message-ID: <158085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158085
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix issue #158063

###### Things done

- [x] Tested with `nixosTests.wpa_supplicant`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc: @rhoriguchi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158085
base-commit: 07875d32d5e067ffd440c5631facd0213233501a
