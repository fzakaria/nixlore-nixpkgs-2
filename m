From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 4.2.7 -> 4.2.8
Date: Wed, 05 Oct 2022 00:32:43 +0000
Message-ID: <194519.c1267765210@nixpkgs.nixlore.dev>
In-Reply-To: <194519@nixpkgs.nixlore.dev>
References: <194519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194519#issuecomment-1267765210
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird... says it ran `redmine.passthru.tests` but the logs don't show the NixOS tests.

@ofborg test redmine.mysql redmine.pgsql
