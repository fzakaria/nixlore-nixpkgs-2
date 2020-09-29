From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FaustLive does not compile
Date: Tue, 29 Sep 2020 12:56:55 +0000
Message-ID: <99022.c700684137@nixpkgs.nixlore.dev>
In-Reply-To: <99022@nixpkgs.nixlore.dev>
References: <99022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99022#issuecomment-700684137
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the fix, I guess: https://github.com/grame-cncm/faustlive/commit/c16565dc1b616ac0aad7c303c1997fa9e57177ab#diff-5abd81d274b8e78c9c2fcc2821f7a867R78

Can we add it to the derivative as a patch?
