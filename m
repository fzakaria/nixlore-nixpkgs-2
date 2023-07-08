From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Sat, 08 Jul 2023 11:51:30 +0000
Message-ID: <241339.c1627172818@nixpkgs.nixlore.dev>
In-Reply-To: <241339@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#issuecomment-1627172818
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry.
This PR isn't ready to merge (because it uses import-from-derivation [IFD], which aren't allowed in nixpkgs).
See the ofborg eval error.

I intended to send you a patch yesterday, but ran out of time.

I marked this as draft, so no one accidentally merges this.

Will try to finish that patch later.
