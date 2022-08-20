From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: scp to non NixOS host not possible
Date: Sat, 20 Aug 2022 13:40:05 +0000
Message-ID: <187589.c1221317025@nixpkgs.nixlore.dev>
In-Reply-To: <187589@nixpkgs.nixlore.dev>
References: <187589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187589#issuecomment-1221317025
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably an upstream issue (it looks like it doesn't honour `$PATH`).
