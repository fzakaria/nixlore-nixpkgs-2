From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ananicy-Cpp workaround doesn't need to be enabled
Date: Sat, 11 Dec 2021 03:53:26 +0000
Message-ID: <150060.c991441931@nixpkgs.nixlore.dev>
In-Reply-To: <150060@nixpkgs.nixlore.dev>
References: <150060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150060#issuecomment-991441931
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to have it conditionally enabled according to enableUnifiedCgroupHierarchy value.

I'll make a pr to do that
Should I also remove the `enableUnifiedCgroupHierarchy = false`?

PS: I added the pkg and module to nixpkgs
