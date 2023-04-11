From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.5.0?=
Date: Tue, 11 Apr 2023 12:17:32 +0000
Message-ID: <225735.c1503225063@nixpkgs.nixlore.dev>
In-Reply-To: <225735@nixpkgs.nixlore.dev>
References: <225735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225735#issuecomment-1503225063
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl @Alizter Is this too hacky? I had hard needs of camomile 2.0 and lambdasoup 1.0. With Microsoft GitHub issue #224318 (https://github.com/NixOS/nixpkgs/issues/224318), I put the camomile 2.0 in a separate file. I assume lambdasoup will eventually get a bump.

One could argue for `ocamlPackages.camomile_2` or something, but I don't know.
