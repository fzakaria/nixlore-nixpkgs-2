From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkYarnPackage: fix meta
Date: Tue, 22 Nov 2022 10:13:37 +0000
Message-ID: <202328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202328
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correctly inherit meta attributes from `package.json`. See https://github.com/NixOS/nixos-search/issues/571

---
GitHub: https://github.com/NixOS/nixpkgs/pull/202328
base-commit: 5ab18b18ed158e2daf924b2a40fc91224804abd2
