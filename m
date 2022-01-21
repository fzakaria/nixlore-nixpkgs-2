From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix library patching and use proot to enable cnsetuputil2
Date: Fri, 21 Jan 2022 20:32:56 +0000
Message-ID: <156090.c1018838867@nixpkgs.nixlore.dev>
In-Reply-To: <156090@nixpkgs.nixlore.dev>
References: <156090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156090#issuecomment-1018838867
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, an alternative to proot is libredirect: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/libredirect/default.nix Although, I don't know it would better in this case or not.
