From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.scapy: remove coverage,tox dependency
Date: Thu, 17 Nov 2022 21:41:01 +0000
Message-ID: <201409.r1185134293@nixpkgs.nixlore.dev>
In-Reply-To: <201409@nixpkgs.nixlore.dev>
References: <201409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201409#pullrequestreview-1185134293
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm sure this makes sense but why not provide a short reasoning for this in the commit message body? Based on the current commit message I'm not sure if those are old dependencies that aren't required anymore, if they're optional for code coverage stats, etc (I could of course take a closer look but I really shouldn't have to). The bar for commit messages in Nixpkgs is low but it still makes me sad that many authors don't explain their reasoning for a change. See https://cbea.ms/git-commit/ if you're interested.

It's not a big deal and you can ignore me but I'll still select "request changes" as this is frustrating/annoying me.
