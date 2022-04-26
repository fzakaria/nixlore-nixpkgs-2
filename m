From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vit: 2.1.0 -> 2.2.0
Date: Tue, 26 Apr 2022 17:01:52 +0000
Message-ID: <169204.c1110038710@nixpkgs.nixlore.dev>
In-Reply-To: <169204@nixpkgs.nixlore.dev>
References: <169204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169204#issuecomment-1110038710
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really use vit anymore. I tried running this update but didn't get far, it just ran into https://github.com/vit-project/vit/issues/322 with my tw config:
```
~/.vit/config.ini doesn't exist, create? (y/n): n
urwid.display_common.AttrSpecError: Unrecognised color specification 'inverse' in foreground ('inverse')
```
So I can say it at least runs?
