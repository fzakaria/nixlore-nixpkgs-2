From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: don't include testing tools by default
Date: Wed, 02 Dec 2020 07:48:29 +0000
Message-ID: <105559.c737056745@nixpkgs.nixlore.dev>
In-Reply-To: <105559@nixpkgs.nixlore.dev>
References: <105559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105559#issuecomment-737056745
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to install them to a [separate output](https://nixos.org/manual/nixpkgs/stable/#chap-multiple-output) instead?

Well the build takes just a few seconds on my mediocre system, but I can do that if its preferred.
What would be a good name for that output, just "test"?

**edit:** pr is here: https://github.com/NixOS/nixpkgs/pull/105666
