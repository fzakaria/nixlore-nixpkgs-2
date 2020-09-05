From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: Split out "bin" and "man" outputs
Date: Sat, 05 Sep 2020 11:00:28 +0000
Message-ID: <97070.c687591002@nixpkgs.nixlore.dev>
In-Reply-To: <97070@nixpkgs.nixlore.dev>
References: <97070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97070#issuecomment-687591002
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 There's no `liblowdown.so`, see the [Makefile](https://github.com/kristapsdz/lowdown/blob/1705b4a26fbf065d9574dce47a94e8c7c79e052f/Makefile#L104-L120).
