From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Mon, 18 Oct 2021 18:05:38 +0000
Message-ID: <142015.c946029661@nixpkgs.nixlore.dev>
In-Reply-To: <142015@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#issuecomment-946029661
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if simpledrm needs to be m then simplefb could also be left in just in case, maybe just one if-clause for all-hardware.nix? Is there some news that could be used to warn people, probably nothing actually visible to users like gentoo news?
