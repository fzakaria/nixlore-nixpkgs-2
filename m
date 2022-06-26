From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: add fonts.fontconfig.hinting.style option
Date: Sun, 26 Jun 2022 11:16:32 +0000
Message-ID: <179175.c1166498701@nixpkgs.nixlore.dev>
In-Reply-To: <179175@nixpkgs.nixlore.dev>
References: <179175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179175#issuecomment-1166498701
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh... It seems this was purposely removed, but not sure why.

Edit: this seems to be a long time ago. Maybe `fontconfig.hinting.style` was removed from Fontconfig code base, maybe it was only supported by one of those forks we used to have (e.g. Fontconfig Ultimate), but now it is definitively supported by Fontconfig upstream itself.
