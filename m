From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexplain: init at 1.4
Date: Sat, 17 Sep 2022 15:55:55 +0000
Message-ID: <191465.r1111448662@nixpkgs.nixlore.dev>
In-Reply-To: <191465@nixpkgs.nixlore.dev>
References: <191465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191465#pullrequestreview-1111448662
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds on NixOS unstable
```
$ ./bin/explain -V
libexplain version 1.4.D001
Copyright (C) 2008, 2009, 2010, 2011, 2012, 2013, 2014 Peter Miller
```
- [x] binaries work in so far that `-V` section is output
- [x] license correct

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
