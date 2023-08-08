From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.hickle: disable failing test
Date: Tue, 08 Aug 2023 20:17:55 +0000
Message-ID: <248015.c1670250504@nixpkgs.nixlore.dev>
In-Reply-To: <248015@nixpkgs.nixlore.dev>
References: <248015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248015#issuecomment-1670250504
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 248015` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.qcodes-loop
- python310Packages.qcodes-loop.dist
- python311Packages.qcodes-loop
- python311Packages.qcodes-loop.dist

  4 packages built:

- python310Packages.hickle
- python310Packages.hickle.dist
- python311Packages.hickle
- python311Packages.hickle.dist
