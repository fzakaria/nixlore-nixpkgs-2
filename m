From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: workaround parallel build failure by building .po files sequentially
Date: Sun, 13 Aug 2023 15:27:29 +0000
Message-ID: <248886.c1676392509@nixpkgs.nixlore.dev>
In-Reply-To: <248886@nixpkgs.nixlore.dev>
References: <248886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248886#issuecomment-1676392509
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get six consecutive builds to work without failing. Seems that this solves the issue.

Thanks very much for quick response and a proper fix!

I wonder if the comment should be changed to link to this PR instead of mine?
