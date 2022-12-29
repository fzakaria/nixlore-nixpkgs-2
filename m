From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix isCoercibleToString typo
Date: Thu, 29 Dec 2022 00:13:29 +0000
Message-ID: <207777.c1366993066@nixpkgs.nixlore.dev>
In-Reply-To: <207777@nixpkgs.nixlore.dev>
References: <207777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207777#issuecomment-1366993066
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would have been caught immediately if it wasn't for `with lib;`.
