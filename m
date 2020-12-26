From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/40] all-packages: add plasma-disks
Date: Sat, 26 Dec 2020 21:04:39 +0000
Message-ID: <107666.patch.0c364d57db39@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/0c364d57db39d5ecad88fa207a4d88696156cde3
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc62d9a9bab4..4b596d4e9d78 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15669,7 +15669,7 @@ in
       breeze-gtk breeze-qt5 breeze-grub breeze-plymouth discover kactivitymanagerd
       kde-cli-tools kde-gtk-config kdeplasma-addons kgamma5 kinfocenter kmenuedit
       kscreen kscreenlocker ksshaskpass ksysguard kwallet-pam kwayland-integration
-      kwin kwrited milou oxygen plasma-browser-integration plasma-desktop
+      kwin kwrited milou oxygen plasma-browser-integration plasma-desktop plasma-disks
       plasma-integration plasma-nm plasma-pa plasma-thunderbolt plasma-vault plasma-workspace
       plasma-workspace-wallpapers polkit-kde-agent powerdevil sddm-kcm
       systemsettings xdg-desktop-portal-kde
