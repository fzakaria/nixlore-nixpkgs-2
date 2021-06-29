From: "Ivan Tkachev" <ivan.tkachev@annalect.omd.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 29 Jun 2021 14:22:34 +0000
Message-ID: <128632.patch.d7b66a7a010e@nixpkgs.nixlore.dev>
In-Reply-To: <128632@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632/commits/d7b66a7a010edfb0b659d44317cfbf3421420cd3
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apache-airflow/default.nix |  218 +-
 .../apache-airflow/package.json               |   80 +
 .../python-modules/apache-airflow/yarn.lock   | 7740 +++++++++++++++
 .../python-modules/apache-airflow/yarn.nix    | 8485 +++++++++++++++++
 4 files changed, 16434 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/development/python-modules/apache-airflow/package.json
 create mode 100644 pkgs/development/python-modules/apache-airflow/yarn.lock
 create mode 100644 pkgs/development/python-modules/apache-airflow/yarn.nix

[nixlore: this patch is 679510 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
diff --git a/pkgs/development/python-modules/apache-airflow/package.json b/pkgs/development/python-modules/apache-airflow/package.json
diff --git a/pkgs/development/python-modules/apache-airflow/yarn.lock b/pkgs/development/python-modules/apache-airflow/yarn.lock
diff --git a/pkgs/development/python-modules/apache-airflow/yarn.nix b/pkgs/development/python-modules/apache-airflow/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d7b66a7a010edfb0b659d44317cfbf3421420cd3.patch
