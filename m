From: "nixdrin" <nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtimelog: unstable-2020-05-16 -> unstable-2023-10-05 & cleanup
Date: Fri, 08 Dec 2023 14:27:45 +0000
Message-ID: <259395.c1847276727@nixpkgs.nixlore.dev>
In-Reply-To: <259395@nixpkgs.nixlore.dev>
References: <259395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259395#issuecomment-1847276727
X-GitHub-Login: nixdrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed another trivial conflict, this time in `gtimelog/default.nix`. I kept the `format = "setuptools";` line that was added in 02dab4ab5ce6cc7a03736f3937650a161f5b3ae4. No other changes.
