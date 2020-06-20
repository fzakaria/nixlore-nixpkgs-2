From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] Unfortunately all the table has to be modified to have the changes rendered correctly
Date: Sat, 20 Jun 2020 11:12:12 +0000
Message-ID: <91160.patch.e785e2a3cb88@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/e785e2a3cb8843b17863753938241216e66d16a2
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md | 54 +++++++++++++++++++++++++++---------------------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/README.md b/README.md
index 2ae1fe43f988..b5fcb93ef274 100644
--- a/README.md
+++ b/README.md
@@ -22,34 +22,34 @@ imports = [
 
 ## Profiles
 
-| Model                             | Path                                       |
-| --------------------------------- | ------------------------------------------ |
-| [Acer Aspire 4810T][]             | `<nixos-hardware/acer/aspire/4810t>`       |
-| Airis N990                        | `<nixos-hardware/airis/n990>`              |
-| Apple MacBook Air 4,X             | `<nixos-hardware/apple/macbook-air/4>`     |
-| Apple MacBook Air 6,X             | `<nixos-hardware/apple/macbook-air/6>`     |
-| [Apple MacBook Pro 10,1][]        | `<nixos-hardware/apple/macbook-pro/10-1>`  |
-| Apple MacBook Pro 12,1            | `<nixos-hardware/apple/macbook-pro/12-1>`  |
-| [Dell XPS 15 9550][]              | `<nixos-hardware/dell/xps/15-9550>`        |
-| [Inverse Path USB armory][]       | `<nixos-hardware/inversepath/usbarmory>`   |
-| Lenovo IdeaPad Z510               | `<nixos-hardware/lenovo/ideapad/z510>`     |
-| Lenovo ThinkPad T410              | `<nixos-hardware/lenovo/thinkpad/t410>`    |
-| Lenovo ThinkPad T440p             | `<nixos-hardware/lenovo/thinkpad/t440p>`   |
-| Lenovo ThinkPad T460s             | `<nixos-hardware/lenovo/thinkpad/t460s>`   |
-| Lenovo ThinkPad X140e             | `<nixos-hardware/lenovo/thinkpad/x140e>`   |
-| Lenovo ThinkPad X220              | `<nixos-hardware/lenovo/thinkpad/x220>`    |
-| Lenovo ThinkPad X230              | `<nixos-hardware/lenovo/thinkpad/x230>`    |
-| Lenovo ThinkPad X250              | `<nixos-hardware/lenovo/thinkpad/x250>`    |
-| Lenovo ThinkPad X270              | `<nixos-hardware/lenovo/thinkpad/x270>`    |
-| [Microsoft Surface Pro 3][]       | `<nixos-hardware/microsoft/surface-pro/3>` |
-| PC Engines APU                    | `<nixos-hardware/pcengines/apu>`           |
-| [Raspberry Pi 2][]                | `<nixos-hardware/raspberry-pi/2>`          |
-| [Samsung Series 9 NP900X3C][]     | `<nixos-hardware/samsung/np900x3c>`        |
-| [Purism Librem 13v3][]            | `<nixos-hardware/purism/librem/13v3>`      |
-| Supermicro A1SRi-2758F            | `<nixos-hardware/supermicro/a1sri-2758f>`  |
-| Supermicro X10SLL-F               | `<nixos-hardware/supermicro/x10sll-f>`     |
-| [Toshiba Chromebook 2 `swanky`][] | `<nixos-hardware/toshiba/swanky>`          |
+| Model                             | Path                                         |
+| --------------------------------- | -------------------------------------------- |
+| [Acer Aspire 4810T][]             | `<nixos-hardware/acer/aspire/4810t>`         |
+| Airis N990                        | `<nixos-hardware/airis/n990>`                |
+| Apple MacBook Air 4,X             | `<nixos-hardware/apple/macbook-air/4>`       |
+| Apple MacBook Air 6,X             | `<nixos-hardware/apple/macbook-air/6>`       |
+| [Apple MacBook Pro 10,1][]        | `<nixos-hardware/apple/macbook-pro/10-1>`    |
+| Apple MacBook Pro 12,1            | `<nixos-hardware/apple/macbook-pro/12-1>`    |
+| [Dell XPS 15 9550][]              | `<nixos-hardware/dell/xps/15-9550>`          |
+| [Inverse Path USB armory][]       | `<nixos-hardware/inversepath/usbarmory>`     |
+| Lenovo IdeaPad Z510               | `<nixos-hardware/lenovo/ideapad/z510>`       |
+| Lenovo ThinkPad T410              | `<nixos-hardware/lenovo/thinkpad/t410>`      |
+| Lenovo ThinkPad T440p             | `<nixos-hardware/lenovo/thinkpad/t440p>`     |
+| Lenovo ThinkPad T460s             | `<nixos-hardware/lenovo/thinkpad/t460s>`     |
+| Lenovo ThinkPad X140e             | `<nixos-hardware/lenovo/thinkpad/x140e>`     |
+| Lenovo ThinkPad X220              | `<nixos-hardware/lenovo/thinkpad/x220>`      |
+| Lenovo ThinkPad X230              | `<nixos-hardware/lenovo/thinkpad/x230>`      |
+| Lenovo ThinkPad X250              | `<nixos-hardware/lenovo/thinkpad/x250>`      |
+| Lenovo ThinkPad X270              | `<nixos-hardware/lenovo/thinkpad/x270>`      |
 | [Lenovo ThinkPad X1 gen6][]       | `<nixos-hardware/lenovo/thinkpad/x1/6th-gen>`|
+| [Microsoft Surface Pro 3][]       | `<nixos-hardware/microsoft/surface-pro/3>`   |
+| PC Engines APU                    | `<nixos-hardware/pcengines/apu>`             |
+| [Raspberry Pi 2][]                | `<nixos-hardware/raspberry-pi/2>`            |
+| [Samsung Series 9 NP900X3C][]     | `<nixos-hardware/samsung/np900x3c>`          |
+| [Purism Librem 13v3][]            | `<nixos-hardware/purism/librem/13v3>`        |
+| Supermicro A1SRi-2758F            | `<nixos-hardware/supermicro/a1sri-2758f>`    |
+| Supermicro X10SLL-F               | `<nixos-hardware/supermicro/x10sll-f>`       |
+| [Toshiba Chromebook 2 `swanky`][] | `<nixos-hardware/toshiba/swanky>`            |
 
 [Acer Aspire 4810T]: acer/aspire/4810t
 [Apple MacBook Pro 10,1]: apple/macbook-pro/10-1
