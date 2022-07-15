From: "Olliroxx" <Olliroxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.pycharm: add cython debug speedups
Date: Fri, 15 Jul 2022 21:41:13 +0000
Message-ID: <181600.c1185967119@nixpkgs.nixlore.dev>
In-Reply-To: <181600@nixpkgs.nixlore.dev>
References: <181600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181600#issuecomment-1185967119
X-GitHub-Login: Olliroxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please squash the commits together and can someone using pycharm confirm that this is working as expected?

Commits squashed, it launches, runs hello world in debug mode without any errors, the notification (about the speedups) doesn't pop up and there are some extra `.so` files in the output directory.
