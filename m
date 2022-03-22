From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: use lib.recursiveUpdate instead of // operator
Date: Tue, 22 Mar 2022 12:00:00 +0000
Message-ID: <165259.c1075088329@nixpkgs.nixlore.dev>
In-Reply-To: <165259@nixpkgs.nixlore.dev>
References: <165259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165259#issuecomment-1075088329
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this is an improvement, it'd be better to move to an RFC42-style `settings` option.
