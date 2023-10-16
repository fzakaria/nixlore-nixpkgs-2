From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sabctools: 7.0.2 -> 7.1.2, fix sabnzbd
Date: Mon, 16 Oct 2023 10:59:31 +0000
Message-ID: <260433.c1764225192@nixpkgs.nixlore.dev>
In-Reply-To: <260433@nixpkgs.nixlore.dev>
References: <260433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260433#issuecomment-1764225192
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@levtoji I'm using a separate input and `specialArgs` in my NixOS config (which is in a flake) and `_module.args` in Home Manager to use other versions of nixpkgs alongside my normal.
