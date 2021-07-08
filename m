From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: set build machine scheme to SSH
Date: Thu, 08 Jul 2021 16:24:06 +0000
Message-ID: <127949.c876575903@nixpkgs.nixlore.dev>
In-Reply-To: <127949@nixpkgs.nixlore.dev>
References: <127949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127949#issuecomment-876575903
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nix/pull/4938 has been merged, the example in the PR will soon start working. It's probably still a good idea to ensure the build machines use SSH though. Alternatively, perhaps other store types should be supported explicitly.
