From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xfce.mkXfceDerivation: fix homepage
Date: Sun, 13 Jun 2021 21:02:39 +0000
Message-ID: <126787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126787
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/about` redirects to a sign in page, so link to the repo's root instead.

Example: https://gitlab.xfce.org/xfce/thunar/about

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126787
base-commit: fa6c491d688582325f79240f0bca1b083f747055
