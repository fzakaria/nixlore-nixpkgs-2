From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: fixing aarch64-darwin build
Date: Tue, 08 Nov 2022 11:01:54 +0000
Message-ID: <200156.c1307023537@nixpkgs.nixlore.dev>
In-Reply-To: <200156@nixpkgs.nixlore.dev>
References: <200156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200156#issuecomment-1307023537
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the `gccStdenv` stuff was put together in 2017 (including using clang for `AS`), so who knows how it should be today: a5168fe4570acaed5ff306789be5d038f4b95662
