From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Sun, 07 May 2023 08:44:12 +0000
Message-ID: <226006.c1537360402@nixpkgs.nixlore.dev>
In-Reply-To: <226006@nixpkgs.nixlore.dev>
References: <226006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226006#issuecomment-1537360402
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused.  You marked `libgcrypt_1_8` as vulnerable, so the newly added `gnupg22` also refuses to evaluate by default.
