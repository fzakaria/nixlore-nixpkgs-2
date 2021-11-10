From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: fix youtube.com download throttling
Date: Wed, 10 Nov 2021 22:37:03 +0000
Message-ID: <145422.c965809174@nixpkgs.nixlore.dev>
In-Reply-To: <145422@nixpkgs.nixlore.dev>
References: <145422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145422#issuecomment-965809174
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silly questions: do Nixpkgs have some deprecation guideline?

Yes, it is good to patch `youtube-dl` in order to maintain it working, however if it is abandoned upstream **and**  there are working alternatives to it (even using the same API iiantw), it becomes boring.
