From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't enable packagekit by default
Date: Wed, 17 Aug 2022 15:32:30 +0000
Message-ID: <187132.c1218169749@nixpkgs.nixlore.dev>
In-Reply-To: <187132@nixpkgs.nixlore.dev>
References: <187132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187132#issuecomment-1218169749
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I only see it in `pantheon.nix` and `system-config-printer.nix`. Pantheon makes sense, but the commit message accompanying the line in `system-config-printer.nix` makes it sound like it's required.
