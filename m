From: "jali-clarke" <jali-clarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-pages: init at 2.1.11
Date: Sun, 29 May 2022 05:55:00 +0000
Message-ID: <174985.c1140383048@nixpkgs.nixlore.dev>
In-Reply-To: <174985@nixpkgs.nixlore.dev>
References: <174985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174985#issuecomment-1140383048
X-GitHub-Login: jali-clarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk So it seems that the current `master` of `elm-pages` is broken (i.e. the executable doesn't work, regardless of whether it's packaged with `nix`) and there does not seem to be a backport process for the `v2.1.11` version.  Would it be ok in this situation to accept the PR as-is?  Or is there a preferable course of action that I should take?
