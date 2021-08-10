From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] firefox: 90.0.2 -> 91.0; firefox-esr-91: init at 91.0esr; firefox-bin: 90.0.2 -> 91.0
Date: Tue, 10 Aug 2021 09:48:43 +0000
Message-ID: <133305.c895889603@nixpkgs.nixlore.dev>
In-Reply-To: <133305@nixpkgs.nixlore.dev>
References: <133305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133305#issuecomment-895889603
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports should get at least some testing.  It won't even configure!
```
ERROR: Requested 'nspr >= 4.32' but version of NSPR is 4.30.0
```
