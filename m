From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: fix build of libdeltachat
Date: Thu, 27 Oct 2022 20:35:58 +0000
Message-ID: <198114.c1294035217@nixpkgs.nixlore.dev>
In-Reply-To: <198114@nixpkgs.nixlore.dev>
References: <198114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198114#issuecomment-1294035217
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @link2xt I found https://github.com/deltachat/deltachat-core-rust/commit/7598c50dbaa2abcbd417d96a02743269f666597b which turns them into warnings again. I'll apply that as a patch instead.
