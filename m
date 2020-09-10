From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs: fix permissions
Date: Thu, 10 Sep 2020 19:32:44 +0000
Message-ID: <97656.c690668599@nixpkgs.nixlore.dev>
In-Reply-To: <97656@nixpkgs.nixlore.dev>
References: <97656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97656#issuecomment-690668599
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nfs3.simple` test still doesn't work for me, so I reverted that change in 538e558f48d.
