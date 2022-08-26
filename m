From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, clang-tools: move libcxx before cflags
Date: Fri, 26 Aug 2022 09:23:17 +0000
Message-ID: <185569.c1228268525@nixpkgs.nixlore.dev>
In-Reply-To: <185569@nixpkgs.nixlore.dev>
References: <185569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185569#issuecomment-1228268525
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking into this, `xcbuild` indeed builds with these commits. Now I'm verifying it indeed doesn't without them. (Apologies for not getting around to it sooner but I was away for a couple weeks and then nixpkgs-review gave me a hard time, so I'm checking things out manually for now.)
