From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] AWS C/C++ library bumps
Date: Tue, 08 Mar 2022 13:49:29 +0000
Message-ID: <160281.c1061797236@nixpkgs.nixlore.dev>
In-Reply-To: <160281@nixpkgs.nixlore.dev>
References: <160281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160281#issuecomment-1061797236
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see aws-c-common breaking on x86_64-darwin: https://hydra.nixos.org/job/nixpkgs/trunk/aws-c-common.x86_64-darwin

That's a blocker for the `nixpkgs-unstable` channel.
