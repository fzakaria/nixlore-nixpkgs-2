From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: init at 1.15.0
Date: Sun, 26 Mar 2023 14:44:43 +0000
Message-ID: <220440.c1484118336@nixpkgs.nixlore.dev>
In-Reply-To: <220440@nixpkgs.nixlore.dev>
References: <220440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220440#issuecomment-1484118336
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the author doesn't have time to finish https://gitlab.com/valos/Komikku/-/merge_requests/195, you can consider sending a new MR to upstream, fetchpatch it here and open a PR against the gnome branch.

(Is this diff really enough? It looks like your patch does not overlap https://gitlab.com/valos/Komikku/-/merge_requests/195 at all, e.g. does the repo contain various sub-programs?)
