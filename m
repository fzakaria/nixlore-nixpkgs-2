From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starlark: Patch tests to unbreak on aarch64
Date: Fri, 08 Jul 2022 07:35:23 +0000
Message-ID: <180605.c1178657639@nixpkgs.nixlore.dev>
In-Reply-To: <180605@nixpkgs.nixlore.dev>
References: <180605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180605#issuecomment-1178657639
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get why you targeted this at `staging-next`.  It's not a big rebuild and it was needed on `master` (and even 22.05 at a quick glance).
