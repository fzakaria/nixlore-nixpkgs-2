From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: remove chromaprint
Date: Thu, 08 Sep 2022 07:40:25 +0000
Message-ID: <190213.c1240345791@nixpkgs.nixlore.dev>
In-Reply-To: <190213@nixpkgs.nixlore.dev>
References: <190213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190213#issuecomment-1240345791
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The mistune/m2r issue is affecting a _lot_ of projects. Not likely to have an easy fix.

I see.

In this case, this only fixes the tip of the iceberg. We need to mark `chromaprint` broken, and I guess `mistune` (but I am not informed)? Just for reference, are we talking about https://github.com/miyakogi/m2r/issues/66?
