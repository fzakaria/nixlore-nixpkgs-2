From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sat, 15 Aug 2020 07:03:49 +0000
Message-ID: <89793.c674360063@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-674360063
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC we repeatedly had quite some problems with binutils updates in the past several years, so yes... I most likely wouldn't aim for 20.09 #95475.  But I can't see anything preventing merge to staging soon after the fork-off in a few weeks, provided that a separate jobset looks good (perhaps except that during September some people will still prefer to work more on polishing 20.09).
