From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Fri, 27 Nov 2020 22:28:38 +0000
Message-ID: <103941.c735002948@nixpkgs.nixlore.dev>
In-Reply-To: <103941@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#issuecomment-735002948
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@poita66 If you can show that the previous (current `master`) version also segfaults in `nix-review`, then at least it's not a regression, so we could merge it irrespective of that (and if you find that, it'd be great to add a comment in the code because I'll definitely forget it for the next upgrade :) ).
