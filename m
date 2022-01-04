From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64: update bootstrap-files
Date: Tue, 04 Jan 2022 19:28:08 +0000
Message-ID: <151399.c1005108436@nixpkgs.nixlore.dev>
In-Reply-To: <151399@nixpkgs.nixlore.dev>
References: <151399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151399#issuecomment-1005108436
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cleaned up my 16k page aarch64 machine and was able to run `nixpkgs-review pr 151399 -p hello`. Looks like everything was uploaded correctly and the full stdenv bootstrap works (along with `hello` of course).

Looking forward to seeing this land in master! Thanks everyone for tackling this.
