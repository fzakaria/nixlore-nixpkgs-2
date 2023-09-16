From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi fails to start due to libEGL glibc version mismatch
Date: Sat, 16 Sep 2023 16:26:40 +0000
Message-ID: <119329.c1722264546@nixpkgs.nixlore.dev>
In-Reply-To: <119329@nixpkgs.nixlore.dev>
References: <119329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119329#issuecomment-1722264546
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there's been a re-emergence of this bug. I will open a new bug report shortly, as it's on 23.05,  but I will link it here. Haven't been able to test on unstable yet.

Essentially, similar error with `glibc` and a subsequent segfault. If I forget to open a bug report, feel free to @ me.
