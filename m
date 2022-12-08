From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: fixup integration test mod name
Date: Thu, 08 Dec 2022 03:23:48 +0000
Message-ID: <204053.c1341935314@nixpkgs.nixlore.dev>
In-Reply-To: <204053@nixpkgs.nixlore.dev>
References: <204053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204053#issuecomment-1341935314
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> - build-rust-crate: fixup integration test mod name
> + buildRustCrate: fixup integration test mod name
> ```

Done. Also rebased on most recent master. Checked that the repro in the OP still works.
