From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undefined variable 'mkOptionType'
Date: Wed, 27 Jan 2021 18:44:30 +0000
Message-ID: <110911.c768493055@nixpkgs.nixlore.dev>
In-Reply-To: <110911@nixpkgs.nixlore.dev>
References: <110911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110911#issuecomment-768493055
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this was fixed in https://github.com/NixOS/nixpkgs/pull/101139, which doesn't seem to be included in the commit you're using (cfed29bfcb2).

Please run the `nix-info -m` command given in the issue template so we know where nixpkgs comes from
