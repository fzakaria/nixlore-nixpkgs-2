From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: remove fixCmakeFiles
Date: Thu, 06 Jul 2023 13:41:02 +0000
Message-ID: <232522.c1623703663@nixpkgs.nixlore.dev>
In-Reply-To: <232522@nixpkgs.nixlore.dev>
References: <232522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232522#issuecomment-1623703663
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a darwin person, but AFAIK sandbox is still not enabled in there by default and `/usr` and `/opt` paths seem in use on those systems (for non-nix stuff).
