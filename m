From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of mercurial aborts with assertion failed (size_ < capacity_) in attr-set.hh
Date: Mon, 10 May 2021 20:21:51 +0000
Message-ID: <112465.c837277347@nixpkgs.nixlore.dev>
In-Reply-To: <112465@nixpkgs.nixlore.dev>
References: <112465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112465#issuecomment-837277347
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nix/pull/4411
