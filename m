From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix build with musl
Date: Thu, 24 Nov 2022 07:04:51 +0000
Message-ID: <202618.c1326036886@nixpkgs.nixlore.dev>
In-Reply-To: <202618@nixpkgs.nixlore.dev>
References: <202618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202618#issuecomment-1326036886
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! Would it be possible to use `fetchpatch` instead so we don't have to vendor the patch, or does it not apply without changes?
