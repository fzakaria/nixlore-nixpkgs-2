From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafana-image-renderer: 3.4.0 -> 3.6.1 (CVE-2022-31176)
Date: Wed, 31 Aug 2022 00:18:24 +0000
Message-ID: <189040.patch.d8f80a07c60c@nixpkgs.nixlore.dev>
In-Reply-To: <189040@nixpkgs.nixlore.dev>
References: <189040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189040/commits/d8f80a07c60c27ddd7f1c1083118b36d17e82bf1
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4ada975204705bb70d77bd196d2b969668fc540)
---
 .../grafana-image-renderer/default.nix        |    4 +-
 .../grafana-image-renderer/package.json       |   59 +-
 .../grafana-image-renderer/yarn.lock          | 3182 +++++++++++------
 .../grafana-image-renderer/yarn.nix           | 2844 ++++++++++-----
 4 files changed, 4154 insertions(+), 1935 deletions(-)

[nixlore: this patch is 452208 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/grafana-image-renderer/default.nix b/pkgs/servers/monitoring/grafana-image-renderer/default.nix
diff --git a/pkgs/servers/monitoring/grafana-image-renderer/package.json b/pkgs/servers/monitoring/grafana-image-renderer/package.json
diff --git a/pkgs/servers/monitoring/grafana-image-renderer/yarn.lock b/pkgs/servers/monitoring/grafana-image-renderer/yarn.lock
diff --git a/pkgs/servers/monitoring/grafana-image-renderer/yarn.nix b/pkgs/servers/monitoring/grafana-image-renderer/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d8f80a07c60c27ddd7f1c1083118b36d17e82bf1.patch
