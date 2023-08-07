From: "SkyLeite" <SkyLeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / Can't launch Dota 2
Date: Mon, 07 Aug 2023 18:41:47 +0000
Message-ID: <229284.c1668404946@nixpkgs.nixlore.dev>
In-Reply-To: <229284@nixpkgs.nixlore.dev>
References: <229284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229284#issuecomment-1668404946
X-GitHub-Login: SkyLeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have `amdvlk` in `hardware.opengl.extraPackages`? If so, try removing it.

I do not.

Ended up opening an issue in the steam-runtime repository as well. It might not be related to NixOS after all. https://github.com/ValveSoftware/Dota-2/issues/2406
