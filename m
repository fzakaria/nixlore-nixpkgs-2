From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] headless: Don't use deprecated vesa.
Date: Wed, 22 Jun 2022 17:45:34 +0000
Message-ID: <178610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178610
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This option is deprecated as per https://github.com/NixOS/nixpkgs/pull/76481. So I applied recommendation.

###### Things done
I didn't test since the value was already to false. The recommendation was merged so it seem safe to apply.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178610
base-commit: 6c189d264e232c76ab5d8a48d639e637ffd31fd7
