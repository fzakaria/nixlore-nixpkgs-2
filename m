From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: goxlr-utility
Date: Fri, 18 Aug 2023 01:39:18 +0000
Message-ID: <243701.c1683209048@nixpkgs.nixlore.dev>
In-Reply-To: <243701@nixpkgs.nixlore.dev>
References: <243701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243701#issuecomment-1683209048
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving conversation back here to avoid spamming goxlr-utility maintainers :sweat_smile: 

@Sporesirius I made a draft PR that you can find from https://github.com/NixOS/nixpkgs/pull/249860

It's closer to what the official .deb and .rpm packaging is doing, i.e. including some of the relevant resources, shell completion etc. I wouldn't mind adding you as a maintainer but to do that it probably requires adding you to the maintainer list as well. Should be easy to fix if you want to add PR to the branch.
