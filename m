From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Merge nixos-hardware into nixpkgs under `/nixos/hardware`
Date: Sat, 20 Jun 2020 11:24:27 +0000
Message-ID: <91160.rc443123507@nixpkgs.nixlore.dev>
In-Reply-To: <91160.rc443122968@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev> <91160.rc443122968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160#discussion_r443123507
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/hardware/.travis.yml b/nixos/hardware/.travis.yml
> @@ -0,0 +1,3 @@
> +language: nix

Yeah, we can think about how to integrate it into the existing tests later.
