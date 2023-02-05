From: "Riley" <asonix@asonix.dog>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/doc/manual/release-notes/rl-2305.section.md
Date: Sun, 05 Feb 2023 23:03:19 +0000
Message-ID: <214834.patch.b303e3e22cb5@nixpkgs.nixlore.dev>
In-Reply-To: <214834@nixpkgs.nixlore.dev>
References: <214834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214834/commits/b303e3e22cb57cead23b30de9c0766c41b2a07cc
X-GitHub-Login: asonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jairo Llopis <973709+yajo@users.noreply.github.com>
---
 nixos/doc/manual/release-notes/rl-2305.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index f6de399cd33b..c4c930fb106a 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -257,4 +257,4 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The option `services.prometheus.exporters.pihole.interval` does not exist anymore and has been removed.
 
-- `k3s` can now be configured with an EnvironmentFile for it's systemd service, allowing secrets to be provided without ending up in the Nix Store.
+- `k3s` can now be configured with an EnvironmentFile for its systemd service, allowing secrets to be provided without ending up in the Nix Store.
