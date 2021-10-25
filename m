From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Mon, 25 Oct 2021 17:56:11 +0000
Message-ID: <141684.c951165366@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-951165366
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we got a regression on Linux also (peertube) does anybody know of a reproducer on Linux that is comparably fast to build (still with https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/replace-dependency.nix). Because then we **could** try to bisect coreutils.
