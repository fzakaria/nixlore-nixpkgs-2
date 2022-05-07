From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove stdenv adapter cruft
Date: Sat, 07 May 2022 19:11:11 +0000
Message-ID: <171982.c1120267468@nixpkgs.nixlore.dev>
In-Reply-To: <171982@nixpkgs.nixlore.dev>
References: <171982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171982#issuecomment-1120267468
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, on principle, we should still do deprecation cycles. It shouldn't be too hard, and there is no good thing that this stuff is blocking.

As one that loves cleaning things up and thinks stability is overrated in many quarters, I've nonetheless learned that deprecation cycles are good politics, and polite, and simply the right thing to do. If 9 times out of ten no one is using the thing, but 1 time out of 10 you hear back from a user you missed searching, it is worth it.
