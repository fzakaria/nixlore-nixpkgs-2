From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Wed, 02 Aug 2023 05:18:17 +0000
Message-ID: <243867.c1661510093@nixpkgs.nixlore.dev>
In-Reply-To: <243867@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#issuecomment-1661510093
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the NixOS test broke with _Unable to locate ffmpeg._  That got also backported to 23.05: https://hydra.nixos.org/job/nixos/release-23.05/nixos.tests.owncast.x86_64-linux
