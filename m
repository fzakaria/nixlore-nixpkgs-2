From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 02 Apr 2023 06:15:36 +0000
Message-ID: <209870.c1493236168@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1493236168
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/209870/commits/8b5d412b99315c59c90b04f83c9f686cb671e850 should be good to drop as well. Also, we can incorporate https://github.com/NixOS/nixpkgs/pull/223634 as it will end up rebuilding the world on staging anyway.
