From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-config-5.15.12 does not build
Date: Wed, 05 Jan 2022 21:44:48 +0000
Message-ID: <153493.c1006102676@nixpkgs.nixlore.dev>
In-Reply-To: <153493@nixpkgs.nixlore.dev>
References: <153493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153493#issuecomment-1006102676
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated to `22.05-pre-10185-gb7018f38133` and now everything seems to work? Despite when I tried https://github.com/NixOS/nixpkgs/pull/153525 it errored out with something else.
Honestly not sure why this happened, I'm running a 64 bit system so it should only be building that kernel. 

I'm running an Intel CPU, so that also wasn't it @astatide. If it works for you now feel free to close
