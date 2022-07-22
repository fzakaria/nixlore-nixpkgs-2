From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: symlink unsymlinked binaries from -unwrapped
Date: Fri, 22 Jul 2022 19:26:21 +0000
Message-ID: <182385.r1048313392@nixpkgs.nixlore.dev>
In-Reply-To: <182385@nixpkgs.nixlore.dev>
References: <182385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182385#pullrequestreview-1048313392
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have needed these binaries before and had to resort to a weird hack to find them. This seems like a good change for discoverability and there are indeed cases where it's necessary. I tested and this does successfully replace my hack.

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
