From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-shutdown: use prebuilt shutdown ramfs derivation
Date: Sat, 18 Feb 2023 06:03:17 +0000
Message-ID: <216866.c1435494681@nixpkgs.nixlore.dev>
In-Reply-To: <216866@nixpkgs.nixlore.dev>
References: <216866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216866#issuecomment-1435494681
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's about what I expected. We should also probably confirm that this correctly fixes the cross compiling situation before we merge.
