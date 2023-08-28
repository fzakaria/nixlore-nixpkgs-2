From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apache-airflow: 2.6.3 -> 2.7.0
Date: Mon, 28 Aug 2023 16:40:17 +0000
Message-ID: <252005.patch.9d98e4cdc12a@nixpkgs.nixlore.dev>
In-Reply-To: <252005@nixpkgs.nixlore.dev>
References: <252005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252005/commits/9d98e4cdc12ab1760e81ac7d2ccc5c62227e3d6f
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-airflow/package.json      |   26 +-
 .../servers/apache-airflow/python-package.nix |   24 +-
 pkgs/servers/apache-airflow/yarn.lock         | 2423 ++++++++---------
 pkgs/servers/apache-airflow/yarn.nix          | 1968 ++++++-------
 4 files changed, 2212 insertions(+), 2229 deletions(-)

[nixlore: this patch is 326560 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/apache-airflow/package.json b/pkgs/servers/apache-airflow/package.json
diff --git a/pkgs/servers/apache-airflow/python-package.nix b/pkgs/servers/apache-airflow/python-package.nix
diff --git a/pkgs/servers/apache-airflow/yarn.lock b/pkgs/servers/apache-airflow/yarn.lock
diff --git a/pkgs/servers/apache-airflow/yarn.nix b/pkgs/servers/apache-airflow/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9d98e4cdc12ab1760e81ac7d2ccc5c62227e3d6f.patch
