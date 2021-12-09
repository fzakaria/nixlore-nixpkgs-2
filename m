From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] apache-airflow: convert to sha512 (regenerate via yarn2nix)
Date: Thu, 09 Dec 2021 11:17:27 +0000
Message-ID: <149834.patch.6a64a46113a6@nixpkgs.nixlore.dev>
In-Reply-To: <149834@nixpkgs.nixlore.dev>
References: <149834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149834/commits/6a64a46113a6e409b34097784cd430c4678abc93
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apache-airflow/yarn.nix    | 2120 ++++++++---------
 1 file changed, 1060 insertions(+), 1060 deletions(-)

[nixlore: this patch is 392076 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/apache-airflow/yarn.nix b/pkgs/development/python-modules/apache-airflow/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6a64a46113a6e409b34097784cd430c4678abc93.patch
