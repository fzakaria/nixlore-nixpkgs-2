From: "ylecornec" <ylecornec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel: PATH differs between ctx.actions.run and ctx.actions.run_shell
Date: Wed, 17 Nov 2021 13:15:39 +0000
Message-ID: <94222.c971571167@nixpkgs.nixlore.dev>
In-Reply-To: <94222@nixpkgs.nixlore.dev>
References: <94222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94222#issuecomment-971571167
X-GitHub-Login: ylecornec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened the draft PR #146389 which fixed this problem for me, but was not extensively tested.
