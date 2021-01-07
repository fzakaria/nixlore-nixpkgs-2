From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build with multipath tcp support
Date: Thu, 07 Jan 2021 13:02:46 +0000
Message-ID: <108627.c756103282@nixpkgs.nixlore.dev>
In-Reply-To: <108627@nixpkgs.nixlore.dev>
References: <108627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108627#issuecomment-756103282
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>it increases the chance of a kernel crash

only if the code is being used.

I'm guessing the mptcp support itself can't be compiled as a module?
