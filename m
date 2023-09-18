From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Add HP drivers on 6.1+
Date: Mon, 18 Sep 2023 09:26:20 +0000
Message-ID: <255846.c1723048371@nixpkgs.nixlore.dev>
In-Reply-To: <255846@nixpkgs.nixlore.dev>
References: <255846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255846#issuecomment-1723048371
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the mass ping - I'm still new to code contributions and I was curious as to the "sync branch" button does - turned out it included everyone else's commits and dragged them into the PR. 

I have social anxiety, so imagine my reaction to after I realized what I've done seconds later.  

Either way, as previously mentioned in the other PR, I've managed to compile the kernel via my fork by directly linking it to my nixos flake - and I can use the `hp-wmi` module with this change.
