From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Update python3Packages.google*
Date: Sun, 15 Aug 2021 13:04:06 +0000
Message-ID: <133298.c899047441@nixpkgs.nixlore.dev>
In-Reply-To: <133298@nixpkgs.nixlore.dev>
References: <133298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133298#issuecomment-899047441
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this targeting staging?!

It felt that this would trigger a massive rebuild in the first place. Looks like that older PR are indeed targeting `master`. Thanks for switching the target branch.
