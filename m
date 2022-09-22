From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.23.11 -> 1.23.12
Date: Thu, 22 Sep 2022 01:31:29 +0000
Message-ID: <192315.c1254397663@nixpkgs.nixlore.dev>
In-Reply-To: <192315@nixpkgs.nixlore.dev>
References: <192315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192315#issuecomment-1254397663
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you find that undesirable?

In this case I wouldn't say any nixpkgs-review is helpful, it's mostly just noise. There is only one package that depends on this (and really it shouldn't as I doubt they want something that is sometimes stuck on an older version), ofborg checks everything else.
