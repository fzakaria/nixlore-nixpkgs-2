From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] castopod: 1.6.4 -> 1.6.5, some fixes
Date: Fri, 27 Oct 2023 09:51:51 +0000
Message-ID: <260518.c1782628477@nixpkgs.nixlore.dev>
In-Reply-To: <260518@nixpkgs.nixlore.dev>
References: <260518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260518#issuecomment-1782628477
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, really nice work !

There is a bug in the module at line 206. The parenthesis is closed and never opened
