From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoc: 9.1.0 -> 10.2.0
Date: Mon, 27 Jun 2022 19:32:10 +0000
Message-ID: <179254.c1167793596@nixpkgs.nixlore.dev>
In-Reply-To: <179254@nixpkgs.nixlore.dev>
References: <179254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179254#issuecomment-1167793596
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved it by using `buildPackages.asciidoc`, as was the case before this change.
