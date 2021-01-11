From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] writers: add writeRust and deduplicate binary stripping
Date: Mon, 11 Jan 2021 21:12:49 +0000
Message-ID: <109050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109050
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I want to use rust code in nixpkgs, but there sure are other use cases.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109050
base-commit: 3fe3dcd92e309eda64fc39d7ed0cdbcda306474e
