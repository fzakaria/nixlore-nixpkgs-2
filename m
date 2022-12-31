From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sat, 31 Dec 2022 17:43:30 +0000
Message-ID: <208483.c1368257532@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#issuecomment-1368257532
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review and your feedback. My only interest in extract "almost untouched" code was for an ease maintenance. But I understand this is more difficult to review then.

So, following your guidelines I have removed generated sources.nix code and also some dead code for static or debug builds.
