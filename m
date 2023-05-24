From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: make kernel packages overridable
Date: Wed, 24 May 2023 17:56:31 +0000
Message-ID: <230498.c1561701332@nixpkgs.nixlore.dev>
In-Reply-To: <230498@nixpkgs.nixlore.dev>
References: <230498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230498#issuecomment-1561701332
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I am aware of extend and friends. I wonder if we can find a way to implement a method to override both kernel/user derivations at the same time since one of them is under linuxPackages.
