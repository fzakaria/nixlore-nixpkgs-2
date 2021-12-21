From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Tue, 21 Dec 2021 02:23:16 +0000
Message-ID: <147986.c998416000@nixpkgs.nixlore.dev>
In-Reply-To: <147986@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#issuecomment-998416000
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Switch to `libvpx` and test, I suspect it will be fine but it's hard to know. Looking at what other distros (e.g. Gentoo) do is also valuable.

I've check that both Gentoo and Debian are using the latest libvpx for firefox. Do require additional testing on our side.
