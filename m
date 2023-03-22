From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Wed, 22 Mar 2023 08:59:47 +0000
Message-ID: <95901.c1479142869@nixpkgs.nixlore.dev>
In-Reply-To: <95901@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#issuecomment-1479142869
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad.  I overlooked the part that it is just mirroring GRUB entries.
I thought GRUB was being configured to boot BLS entries directly, as in
Fedora/RHEL.

Michele Guerini Rocco ***@***.***> writes:

> @ne9z This PR has nothing to do with grub support for BLS. It's about adding some code to generate the BLS entries when switching to a new NixOS generation.
>
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/95901#issuecomment-1479074888
> You are receiving this because you were mentioned.
>
> Message ID: ***@***.***>
