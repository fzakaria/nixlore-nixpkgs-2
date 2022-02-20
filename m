From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 111: seafile-server-8.0.8: 1 advisory [5.9]
Date: Sun, 20 Feb 2022 10:10:26 +0000
Message-ID: <160710.c1046204302@nixpkgs.nixlore.dev>
In-Reply-To: <160710@nixpkgs.nixlore.dev>
References: <160710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160710#issuecomment-1046204302
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure to understand this advisory: the [referenced patch](https://github.com/haiwen/seafile-server/pull/520) has been merged in v8.0.8, which is the current version on nixos-21.11 (updated in #155927).
The CVE report states that the vulnerability is present in community edition up to **excluding** v8.0.8.
