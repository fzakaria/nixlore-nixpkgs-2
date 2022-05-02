From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: no strict z3 version
Date: Mon, 02 May 2022 18:36:35 +0000
Message-ID: <171196.c1115230596@nixpkgs.nixlore.dev>
In-Reply-To: <171196@nixpkgs.nixlore.dev>
References: <171196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171196#issuecomment-1115230596
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to pass `--no-smt` option to `scripts/tests.sh`? (as described at https://github.com/ethereum/solidity/blob/develop/docs/installing-solidity.rst#building-from-source)
