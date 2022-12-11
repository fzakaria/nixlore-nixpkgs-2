From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-bin-unwrapped: 107.0b9 -> 108.0b9
Date: Sun, 11 Dec 2022 22:22:01 +0000
Message-ID: <201526.r1212763794@nixpkgs.nixlore.dev>
In-Reply-To: <201526@nixpkgs.nixlore.dev>
References: <201526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201526#pullrequestreview-1212763794
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've built & run the `f4e55630539a4481e` commit, and it looks good to me.  Starts up successfully, browser displayed, and expected version is reported on CLI.

```
$ ./result/bin/firefox --version
Mozilla Firefox 108.0b9
```

Reviewed-by: mfenniak <mfenniak@users.noreply.github.com>
