From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-config is unusable with static libraries and cross compilation
Date: Tue, 04 Jan 2022 10:18:35 +0000
Message-ID: <148117.c1004684432@nixpkgs.nixlore.dev>
In-Reply-To: <148117@nixpkgs.nixlore.dev>
References: <148117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148117#issuecomment-1004684432
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the way this has been fixed changed in <https://github.com/NixOS/nixpkgs/pull/152944> (hopefully for the better), but if there are any new regression it may be due to this PR.
