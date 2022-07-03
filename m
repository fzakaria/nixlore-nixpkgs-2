From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 3.8.1 - 4.0.0
Date: Sun, 03 Jul 2022 19:30:09 +0000
Message-ID: <180012.c1173158286@nixpkgs.nixlore.dev>
In-Reply-To: <180012@nixpkgs.nixlore.dev>
References: <180012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180012#issuecomment-1173158286
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lua does changes from version to version, so if they advise using 5.4 it's better to do it. I just tested it and it builds fine.

~~You could open a new PR for bumping `lua` *alias* to latest (5.4). And ask `lua` users/maintainers to provide feedback on it.~~

~~I don't think we should be locking versions in advance, as that might not be necessary or desirable.~~
