From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zigbee2mqtt: enable nixpkgs-update to find update script
Date: Mon, 07 Nov 2022 19:47:41 +0000
Message-ID: <200075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200075
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
The automated PR here is broken because the update script was not used:
https://github.com/NixOS/nixpkgs/pull/199207

This is my attempt at fixing the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/200075
base-commit: db76c8377c352e25ee27846c06039ac9f7a0f341
