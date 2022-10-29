From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK31: drop gtk2 support
Date: Sat, 29 Oct 2022 11:20:58 +0000
Message-ID: <198064.c1295807363@nixpkgs.nixlore.dev>
In-Reply-To: <198064@nixpkgs.nixlore.dev>
References: <198064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198064#issuecomment-1295807363
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Will do for other PRs, but this PR shouldn't have any rebuilds except for the renaming of `wxGTK31` on Linux, and I think this is confirmed by the output of ofborg-eval.
