From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The keyboard layout does not change after modifying config
Date: Wed, 09 Mar 2022 07:34:06 +0000
Message-ID: <151462.c1062632254@nixpkgs.nixlore.dev>
In-Reply-To: <151462@nixpkgs.nixlore.dev>
References: <151462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151462#issuecomment-1062632254
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out to be an issue with Gnome. When running pure X11, the selected keyboard layout works.
https://discourse.nixos.org/t/the-keyboard-layout-does-not-change-after-modifying-config/16666/11
https://discourse.nixos.org/t/problem-with-xkboptions-it-doesnt-seem-to-take-effect/5269/13
