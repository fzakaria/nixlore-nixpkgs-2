From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Sun, 12 Feb 2023 17:05:57 +0000
Message-ID: <103997.c1427082611@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-1427082611
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question about "environments" they ususally tend to not have any version. what should happen to [pkgs/misc/my-env/default.nix ](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/my-env/default.nix)? what about patches?
