From: "nesnera" <nesnera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Wed, 08 Feb 2023 21:13:14 +0000
Message-ID: <213983.c1423246030@nixpkgs.nixlore.dev>
In-Reply-To: <213983@nixpkgs.nixlore.dev>
References: <213983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213983#issuecomment-1423246030
X-GitHub-Login: nesnera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm totally confused.🥴 Now Steam works for me without `hardware.opengl.driSupport32Bit = true;`([config](https://gitlab.com/nesnera/nix_configs/-/blob/98b880db8e07d22a0efd00ac65b544ac47fb602d/profiles/games.nix#L33))
