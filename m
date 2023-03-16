From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix overriding rust flags on musl
Date: Thu, 16 Mar 2023 09:58:25 +0000
Message-ID: <221413.c1471640960@nixpkgs.nixlore.dev>
In-Reply-To: <221413@nixpkgs.nixlore.dev>
References: <221413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221413#issuecomment-1471640960
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds reasonable. Let's do this first, and then I re-do #220660?
> Though it is technically not needed anymore, at least to fix the musl firefox build

SGTM.  I still think your PR is a good idea, even if it just ends up setting the linker.
