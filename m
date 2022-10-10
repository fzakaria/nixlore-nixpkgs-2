From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: KDE: Fix osd dialog position
Date: Mon, 10 Oct 2022 02:55:50 +0000
Message-ID: <194962.c1272729003@nixpkgs.nixlore.dev>
In-Reply-To: <194962@nixpkgs.nixlore.dev>
References: <194962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194962#issuecomment-1272729003
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable has (obviously) already moved way past this and we don’t carry a patched version of 5.93 as we moved straight to 5.94 back in May.

The version you mentioned “5.93.0-4” doesn’t seem to be an official version but simply a vendor version that presumably cherry-picks the commit.

We obviously could also do that, but I will suggest to wait for 22.11 considering this is purely a cosmetic issue.

Unless of course someone with the extra time jumps on it.
