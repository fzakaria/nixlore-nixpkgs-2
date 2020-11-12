From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add `cargoHash` for SRI hashes of vendored deps
Date: Thu, 12 Nov 2020 20:22:52 +0000
Message-ID: <103118.c726320796@nixpkgs.nixlore.dev>
In-Reply-To: <103118@nixpkgs.nixlore.dev>
References: <103118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103118#issuecomment-726320796
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message is mixing buildRustCrate and buildRustPackage. I am not sure what the relation is. I usually do only care about buildRustCrate as I am not really happy with our FOD abuse.
