From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Mon, 26 Oct 2020 17:34:14 +0000
Message-ID: <100660.c716709553@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#issuecomment-716709553
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar thank you for the review.

I'm hoping we can get this in soon; it's seen quite a few revisions. Improvements can continue to happen in subsequent pull-requests. It's definitely a place that **will help** others who want to use Java + Nix.

The documentation is pretty thorough but does expect minimal understanding of how Java works which I consider acceptable since each language-support documentation isn't meant to expect 0 understanding of the language it's building upon.
(This is with respect to the portion involving _CLASSPATH_)

I'm happy to explain things 1:1 over some comments but I would like to push back a little on expecting 0 knowledge in the documentation.
