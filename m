From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: 1.4.0 -> 1.4.1
Date: Mon, 22 Feb 2021 20:57:49 +0000
Message-ID: <114021.r595775690@nixpkgs.nixlore.dev>
In-Reply-To: <114021@nixpkgs.nixlore.dev>
References: <114021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114021#pullrequestreview-595775690
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114021#issuecomment-783669389)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-114021]$ ./results/isync/bin/mbsync -h
isync 1.4.1 - mailbox synchronizer
Copyright (C) 2000-2002 Michael R. Elkins <me@mutt.org>
Copyright (C) 2002-2006,2008,2010-2017 Oswald Buddenhagen <ossi@users.sf.net>
Copyright (C) 2004 Theodore Ts'o <tytso@mit.edu>
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
