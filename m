From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 24 Nov 2021 16:50:49 +0000
Message-ID: <122420.c978053865@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-978053865
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless there are any objections from you all about its importance for this round, in the interest of simplicity (and @AkihiroSuda's notes above about its non-production use anyway) I'm inclined to remove the proxy helper support and revert to my v2 branch before further updates.

It sounds like it's not important for our main goal of running NixOS tests on Darwin, so that makes sense to me.
