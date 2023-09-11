From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add vilsol, telepresence2: 2.6.4 -> 2.15.1
Date: Mon, 11 Sep 2023 14:15:02 +0000
Message-ID: <254561.c1713978380@nixpkgs.nixlore.dev>
In-Reply-To: <254561@nixpkgs.nixlore.dev>
References: <254561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254561#issuecomment-1713978380
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we're a package repository and linux distribution. building packages is what we do. and if there isn't a very good reason not to, we build everything from source for a bunch of reasons. the fact that upstream offers pre-built binaries (which we have to patch(elf)) is not a good reason. if you can prove that this does actually significantly decrease the maintenance burden, that could maybe be one.
