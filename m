From: "anhdle14" <anhdle14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.8-pyOpenSSL-20.0.0 (and thus `azure-cli`)fails to build on nixos-unstable-small
Date: Tue, 15 Dec 2020 00:46:16 +0000
Message-ID: <106863.c744907329@nixpkgs.nixlore.dev>
In-Reply-To: <106863@nixpkgs.nixlore.dev>
References: <106863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106863#issuecomment-744907329
X-GitHub-Login: anhdle14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#106773
I have to manually patch it during `setup.py`, but I think this should fix the problem.
