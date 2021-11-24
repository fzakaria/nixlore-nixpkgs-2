From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Wed, 24 Nov 2021 03:29:44 +0000
Message-ID: <146058.c977471237@nixpkgs.nixlore.dev>
In-Reply-To: <146058@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#issuecomment-977471237
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch Ran `nix-build -A sgx-sdk.tests` and everything looks good to me.

If you don't mind I'll also try the derivation with some toy enclaves that I use. I expect to be done with this by Thursday at the latest.

Very nice work!
