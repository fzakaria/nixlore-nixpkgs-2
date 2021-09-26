From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mypy:_0.812_=E2=86=92_0.910?=
Date: Sun, 26 Sep 2021 08:19:53 +0000
Message-ID: <134312.c927257626@nixpkgs.nixlore.dev>
In-Reply-To: <134312@nixpkgs.nixlore.dev>
References: <134312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134312#issuecomment-927257626
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see that here and in #130173 it looks like change is completed and appears the checks have passed, but PR is still listed as a draft? Is there some kind of issue that prevents this or #130173 to be merged?

As @mweinelt noted, there's a couple of remaining issues which are why I left this as draft for now.
I've been delving in `mypy` annotation-finding code to try and debug this, but no success so far.
