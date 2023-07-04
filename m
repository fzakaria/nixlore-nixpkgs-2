From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code is broken after an update (again)
Date: Tue, 04 Jul 2023 12:42:54 +0000
Message-ID: <241337.c1620181177@nixpkgs.nixlore.dev>
In-Reply-To: <241337@nixpkgs.nixlore.dev>
References: <241337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241337#issuecomment-1620181177
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like a wayland issue have you exported NIXOS_OZONE... etc ? if you are hit by this, you could write a test for it
