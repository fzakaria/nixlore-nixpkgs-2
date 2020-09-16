From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnscontrol: 3.2.0 -> 3.3.0, add me as maintainer
Date: Wed, 16 Sep 2020 07:03:44 +0000
Message-ID: <97394.c693216145@nixpkgs.nixlore.dev>
In-Reply-To: <97394@nixpkgs.nixlore.dev>
References: <97394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97394#issuecomment-693216145
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to use `buildGoModule` instead of `buildGoPackage`? https://nixos.org/manual/nixpkgs/stable/#ssec-go-modules 1.5K lines of deps seems excessive to me.
