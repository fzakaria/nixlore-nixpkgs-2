From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: add -fcommon workaround
Date: Sun, 05 Jun 2022 19:22:36 +0000
Message-ID: <176428.c1146869156@nixpkgs.nixlore.dev>
In-Reply-To: <176428@nixpkgs.nixlore.dev>
References: <176428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176428#issuecomment-1146869156
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is hacking around a serious bug in an upstream library. Could we backport the fix to our version of that library instead?
