From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Sat, 30 Sep 2023 00:51:24 +0000
Message-ID: <254845.c1741609327@nixpkgs.nixlore.dev>
In-Reply-To: <254845@nixpkgs.nixlore.dev>
References: <254845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845#issuecomment-1741609327
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way we could first merge #236815

Sure, I'm fine either way. Doubtful that the diff will be appreciably smaller, though. At least rebasing won't be very difficult 😅

It seems the currently listed SGX pkg maintainers are either no longer working on SGX or unresponsive (no problem with either ofc). Wondering what we can do to get these PRs merged. Sadly full testing requires hardware or setting up a cloud VM, both of which are quite painful...

Any thoughts @sbellem?
