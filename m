From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaxopt: disable failing tests
Date: Tue, 06 Jun 2023 23:29:51 +0000
Message-ID: <236373.c1579593758@nixpkgs.nixlore.dev>
In-Reply-To: <236373@nixpkgs.nixlore.dev>
References: <236373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236373#issuecomment-1579593758
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 236373` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.bambi
- python310Packages.bambi.dist

  8 packages built:

- python310Packages.blackjax
- python310Packages.blackjax.dist
- python310Packages.jaxopt
- python310Packages.jaxopt.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
