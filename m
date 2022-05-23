From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapGAppsHook taints build environment with wrong/its stdenv
Date: Mon, 23 May 2022 18:32:51 +0000
Message-ID: <172249.c1135007410@nixpkgs.nixlore.dev>
In-Reply-To: <172249@nixpkgs.nixlore.dev>
References: <172249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172249#issuecomment-1135007410
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this had to be unfixed on aarch64-darwin for now: https://github.com/NixOS/nixpkgs/pull/174038
