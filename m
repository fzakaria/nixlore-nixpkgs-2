From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deadpixi-sam-unstable: fix remote connection and add icon
Date: Fri, 06 May 2022 08:43:10 +0000
Message-ID: <171785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171785
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Added missing desktop icon.
2. Corrected hard ``/usr/bin/ssh`` execution to just ``ssh`` for the shorthand socket forwarding to work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171785
base-commit: 29d63a169a51d49a15afd751101c9682231102b9
