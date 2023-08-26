From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing KDE Plasma overrides user defined defaultFonts
Date: Sat, 26 Aug 2023 17:31:46 +0000
Message-ID: <157018.c1694418060@nixpkgs.nixlore.dev>
In-Reply-To: <157018@nixpkgs.nixlore.dev>
References: <157018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157018#issuecomment-1694418060
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to this, KDE **also** does not appear to honor the global sub-pixel antialiasing settings. These can of course be fixed on a per-user basis via System Settings, but I have yet to find out how to get that setting to stick on SDDM and the Plasma screenlocker.

FWIW my monitor has a funny pixel layout with W,R,G,B laid out in a diamond pattern so any subpixel antialiasing looks distranctingly awful.
