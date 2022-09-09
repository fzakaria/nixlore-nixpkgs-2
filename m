From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.mongosh: disable telemetry?
Date: Fri, 09 Sep 2022 22:18:50 +0000
Message-ID: <190573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190573
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MongoDB Shell might be phoning home:
https://www.mongodb.com/docs/mongodb-shell/telemetry/

I'm not sure whether this is the case with our package, but this should be
checked, and, if needed, disabled/prevented.

CC package maintainer: @aaronjheng

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190573
