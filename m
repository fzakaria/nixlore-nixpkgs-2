From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.34-210 -> 2.35-163
Date: Sat, 23 Jul 2022 09:29:11 +0000
Message-ID: <182538.c1193094744@nixpkgs.nixlore.dev>
In-Reply-To: <182538@nixpkgs.nixlore.dev>
References: <182538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182538#issuecomment-1193094744
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit: in the patches of `#!/bin/bash`, why don't we make that hunk to have no context, so that we don't have to update it every year?  The risk of applying it wrongly seems pretty non-existent here.
