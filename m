From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.1.0 -> 7.2.0
Date: Sat, 17 Dec 2022 19:24:47 +0000
Message-ID: <206163.c1356403229@nixpkgs.nixlore.dev>
In-Reply-To: <206163@nixpkgs.nixlore.dev>
References: <206163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206163#issuecomment-1356403229
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's reasonable to expect people to be using a recent version of whatever kernel branch they're using.  It was backported all the way back to 5.10.  Otherwise they're exposing themselves to security issues.
