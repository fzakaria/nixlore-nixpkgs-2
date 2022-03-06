From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmodeler: 0.9.3 -> 0.9.4
Date: Sun, 06 Mar 2022 20:52:23 +0000
Message-ID: <152077.r901118514@nixpkgs.nixlore.dev>
In-Reply-To: <152077@nixpkgs.nixlore.dev>
References: <152077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152077#pullrequestreview-901118514
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I just had a look at this again and did not experience any crashes with the current nixpkgs head; I was able to use pgmodeler normally.

I suspect that there may have been some incompatibility with qt or libc back when I tried this in december. However, as it works now, I think this can be merged.

Reviewed-by: esclear <esclear@users.noreply.github.com>
