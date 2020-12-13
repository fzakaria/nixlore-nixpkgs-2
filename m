From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tarball: backport nixos-search's subsets for JSON generation
Date: Sun, 13 Dec 2020 05:37:53 +0000
Message-ID: <105857.c743955989@nixpkgs.nixlore.dev>
In-Reply-To: <105857@nixpkgs.nixlore.dev>
References: <105857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105857#issuecomment-743955989
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I was worried about being affected would be `nix search` but it seems like that generates its own json.
