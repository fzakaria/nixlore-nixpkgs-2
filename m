From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-22.05] bun: init at 0.1.1
Date: Sun, 10 Jul 2022 00:43:53 +0000
Message-ID: <180900.c1179629941@nixpkgs.nixlore.dev>
In-Reply-To: <180900@nixpkgs.nixlore.dev>
References: <180900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180900#issuecomment-1179629941
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That... doesn't make any sense.

@ofborg eval

Edit for context: ofborg was spitting out results that didn't make any sense

@06kellyjac do you mind taking a look at this for me when you get a chance? I do not understand what ofborg is choking on. The derivation evaluated fine in the original PR, and it Works On My Machine™️, I don't see where the issue could be but I'm new to working in nixpkgs itself so I may be missing something.
