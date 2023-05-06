From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove KVM assumption
Date: Sat, 06 May 2023 19:14:51 +0000
Message-ID: <229361.c1537205446@nixpkgs.nixlore.dev>
In-Reply-To: <229361@nixpkgs.nixlore.dev>
References: <229361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229361#issuecomment-1537205446
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra.nixos.org: I don't think we really utilize the tag there.  All our linux builders support it and we also have `nixos-test` feature that probably covers very similar set of jobs on Hydra.
