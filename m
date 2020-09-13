From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chez-modules: Fix path to csv-site.
Date: Sun, 13 Sep 2020 20:12:46 +0000
Message-ID: <97927.c691719189@nixpkgs.nixlore.dev>
In-Reply-To: <97927@nixpkgs.nixlore.dev>
References: <97927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97927#issuecomment-691719189
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's funny that you mentioned it, I switched from Guix to Nix literally yesterday. I'm not sure how `setupHook`s work yet, but if nobody beats me to it, I'll submit a follow-up PR that makes the packages work in an interactive `nix-shell` (and probably simplifies the build procedures).
