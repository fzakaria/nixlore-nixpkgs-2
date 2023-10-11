From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] quartus-prime-lite: improvements & fixes
Date: Wed, 11 Oct 2023 11:20:57 +0000
Message-ID: <257089.c1757463409@nixpkgs.nixlore.dev>
In-Reply-To: <257089@nixpkgs.nixlore.dev>
References: <257089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257089#issuecomment-1757463409
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> qsys-edit needs dejavu_fonts added to its requirements in order to launch and gnumake in order to generate HDL, that needs to be addressed so that works properly. Not a new problem but worth finally fixing.

I'm not familiar with that tool, but the GUI comes up (with seemingly working fonts) both on nixpkgs-unstable and on this PR branch. I suggest making further imrovements in other PRs.

Good to merge or does anyone want to test more?
