From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipe: 7.2.23 -> 7.2.24
Date: Mon, 20 Jun 2022 14:01:33 +0000
Message-ID: <178236.c1160487188@nixpkgs.nixlore.dev>
In-Reply-To: <178236@nixpkgs.nixlore.dev>
References: <178236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178236#issuecomment-1160487188
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's already a new release ;)
> https://github.com/otfried/ipe/releases/tag/v7.2.25

The new version requires QtSpell which does not seem to be packaged yet. I'll accept this PR to fix the build issue and someone else can tackle the update later.
