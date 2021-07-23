From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove bash version compatibility hack
Date: Fri, 23 Jul 2021 03:21:05 +0000
Message-ID: <130596.c885372026@nixpkgs.nixlore.dev>
In-Reply-To: <130596@nixpkgs.nixlore.dev>
References: <130596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130596#issuecomment-885372026
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat when you have a moment, I would like to see if that PR builds correctly.
(I've tried the build jobs on master and it worked). Last time even if the tests passed, it caused a regression, so I want to make sure I'm not breaking something with this PR.
When you have a moment, no rush. (once this PR is passed, I can have a go at the PR that introduced breakage with newline in flags).
