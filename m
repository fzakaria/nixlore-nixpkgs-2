From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.adv_cmds: fix build with clang 16
Date: Fri, 14 Jul 2023 23:28:51 +0000
Message-ID: <243540.c1636554759@nixpkgs.nixlore.dev>
In-Reply-To: <243540@nixpkgs.nixlore.dev>
References: <243540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243540#issuecomment-1636554759
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, a tiny one hidden away that plucks out (by linking or copying) just the file that we want.

I pushed an updated commit taking that approach.
