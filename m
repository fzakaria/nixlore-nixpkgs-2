From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs: integrate macport into generic drv
Date: Tue, 01 Feb 2022 11:40:07 +0000
Message-ID: <155360.c1026752358@nixpkgs.nixlore.dev>
In-Reply-To: <155360@nixpkgs.nixlore.dev>
References: <155360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155360#issuecomment-1026752358
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting ofborg:

```
access to URI 'ftp://ftp.math.s.chiba-u.ac.jp/emacs/emacs-27.2-mac-8.3.tar.gz' is forbidden in restricted mode
```

You should probably switch to an HTTP URL, preferably with a European or US domain. 

There's also merge conflicts now.
