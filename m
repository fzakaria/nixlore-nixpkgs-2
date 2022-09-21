From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: fix cross compile
Date: Wed, 21 Sep 2022 12:47:07 +0000
Message-ID: <190182.c1253661301@nixpkgs.nixlore.dev>
In-Reply-To: <190182@nixpkgs.nixlore.dev>
References: <190182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190182#issuecomment-1253661301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't get that to work. The autoconf script is also not great and hardcodes many things and the --with-tcl flag is not overwriting but appending.
