From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] krb5: 1.19.3 -> 1.20
Date: Thu, 07 Jul 2022 17:58:19 +0000
Message-ID: <180531.c1178008513@nixpkgs.nixlore.dev>
In-Reply-To: <180531@nixpkgs.nixlore.dev>
References: <180531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180531#issuecomment-1178008513
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels like another one of those packages that could do with some `passthru.tests` pointing at some important reverse dependencies. Hard for non-experts to have a clue where to start reviewing otherwise.
