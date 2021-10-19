From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce: 21.2.0 -> 21.3.0
Date: Tue, 19 Oct 2021 22:50:26 +0000
Message-ID: <142243.c947162933@nixpkgs.nixlore.dev>
In-Reply-To: <142243@nixpkgs.nixlore.dev>
References: <142243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142243#issuecomment-947162933
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just realized that the `update.sh` script may generate unnecessary downloads of big chunks of tarballs because it doesn't check first if there is an update.
> 
> Let me fix this first.

Fixed.
