From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copy/move LaTeXML outside of perl-packages
Date: Tue, 06 Apr 2021 09:42:30 +0000
Message-ID: <117740.c813983665@nixpkgs.nixlore.dev>
In-Reply-To: <117740@nixpkgs.nixlore.dev>
References: <117740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117740#issuecomment-813983665
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I feel like rolling any one-of-a-kind additional wrappers is not worth it

That's fair. And `nix-env -u` does not seem to be in good shape anyway.

Since `nix-env -u` was the main reason for asking this, unless there is appetite for a generic `toPerlApplication`, I guess this issue should be closed.
