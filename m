From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hecate: 0.0.1 -> unstable-2022-05-23
Date: Sun, 05 Jun 2022 06:57:56 +0000
Message-ID: <176241.c1146753146@nixpkgs.nixlore.dev>
In-Reply-To: <176241@nixpkgs.nixlore.dev>
References: <176241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176241#issuecomment-1146753146
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronjheng done. It's basically the same as yours only without the recursive and I've also got rid of the deps.nix now that buildGoModule handles that.
