From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop -l$NIX_BUILD_CORES
Date: Sat, 24 Sep 2022 17:53:42 +0000
Message-ID: <192447.c1257030075@nixpkgs.nixlore.dev>
In-Reply-To: <192447@nixpkgs.nixlore.dev>
References: <192447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192447#issuecomment-1257030075
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was pushed with the IMO wrong description about getting system load to value 2, but not worth changing history now.

Anyway, I materialized my ideas about an imperfect solution into PR #192799
(doing better than limiting by load seems hard)
