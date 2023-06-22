From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting XAUTHORITY breaks wrappers
Date: Thu, 22 Jun 2023 11:15:32 +0000
Message-ID: <239054.c1602460594@nixpkgs.nixlore.dev>
In-Reply-To: <239054@nixpkgs.nixlore.dev>
References: <239054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239054#issuecomment-1602460594
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I was wondering where should we forward that file (if at all)? Like, should we add an argument to every bwrap call? I'm not perfectly sure how to approach this (because I didn't write the original code).
