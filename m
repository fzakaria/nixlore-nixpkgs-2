From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Sat, 19 Feb 2022 13:57:03 +0000
Message-ID: <160246.r887927693@nixpkgs.nixlore.dev>
In-Reply-To: <160246@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#pullrequestreview-887927693
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds on `x84_64-linux` and does not cause any rebuilds.

Also causes no rebuilds ;)
```
$ droidmote --version

DroidMote Server 3.0.6
This software is intended for personal use.
Use for any commercial purpose must be communicated to info@videomap.it

Usage:  droidmote <SERVER PORT> <SERVER PASSWORD>
```

Reviewed-by: NobbZ <NobbZ@users.noreply.github.com>
