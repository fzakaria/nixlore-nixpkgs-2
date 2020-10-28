From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.10 -> 0.3.12
Date: Wed, 28 Oct 2020 08:51:48 +0000
Message-ID: <101715.c717789645@nixpkgs.nixlore.dev>
In-Reply-To: <101715@nixpkgs.nixlore.dev>
References: <101715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101715#issuecomment-717789645
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this onto staging and the numpy tests execute just fine for me. This is also required (to unblock staging) as in #101780 only the hash was bumped but not the version number.
