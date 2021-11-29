From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] nixStable: 2.4 -> 2.3.16
Date: Mon, 29 Nov 2021 06:48:20 +0000
Message-ID: <147511.c981335623@nixpkgs.nixlore.dev>
In-Reply-To: <147511@nixpkgs.nixlore.dev>
References: <147511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147511#issuecomment-981335623
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `nixosTests.boot.*` do time out consistently, so something like that is probably needed.
