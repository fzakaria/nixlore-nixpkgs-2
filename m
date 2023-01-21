From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos: fix backticks in Markdown descriptions
Date: Sat, 21 Jan 2023 11:41:19 +0000
Message-ID: <211911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211911
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found by looking for `` `[^ ]*' `` in MD descriptions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211911
base-commit: 3d2dcd7c6eda205a91d379c880ab73ba4f13eb6b
