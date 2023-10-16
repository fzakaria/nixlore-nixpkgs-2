From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sabctools: 7.0.2 -> 7.1.2, fix sabnzbd
Date: Mon, 16 Oct 2023 09:16:01 +0000
Message-ID: <260433.c1764059266@nixpkgs.nixlore.dev>
In-Reply-To: <260433@nixpkgs.nixlore.dev>
References: <260433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260433#issuecomment-1764059266
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python overlays are a bit more complicated than your standard overlay: https://nixos.wiki/wiki/Overlays#Python_Packages_Overlay

You could also switch to `nixos-unstable-small` temporarily since it is present there: https://nixpk.gs/pr-tracker.html?pr=260433
