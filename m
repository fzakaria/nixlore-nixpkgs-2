From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: 0.11.0 -> 0.11.1
Date: Fri, 25 Aug 2023 07:21:39 +0000
Message-ID: <251309.r1595084553@nixpkgs.nixlore.dev>
In-Reply-To: <251309@nixpkgs.nixlore.dev>
References: <251309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251309#pullrequestreview-1595084553
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Binary builds on x86_64 GNU/Linux.

tested:
- `ast-grep --version` outputs `ast-grep 0.11.1`
- `ast-grep run --pattern '<various patterns>'` seems to work as expected.

LGTM

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
