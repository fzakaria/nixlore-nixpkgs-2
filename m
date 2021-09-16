From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] apr: add patch for CVE-2021-35940
Date: Thu, 16 Sep 2021 23:03:48 +0000
Message-ID: <138171.c921320320@nixpkgs.nixlore.dev>
In-Reply-To: <138171@nixpkgs.nixlore.dev>
References: <138171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138171#issuecomment-921320320
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What did you build in #136194?

Full `nixpkgs-review`, macos 10.15 & nixos x86_64.

I think the "things to do" template is missing because it's intended for the submitter to fill it out, and in this case the submitter is a bot.

I tend to list what I've tested before approving or merging PRs. I worry that it's easy for us to get into habits of just "eyeballing it" if that's what we appear to see others doing.
