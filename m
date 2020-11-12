From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add `cargoHash` for SRI hashes of vendored deps
Date: Thu, 12 Nov 2020 19:27:15 +0000
Message-ID: <103118.c726289747@nixpkgs.nixlore.dev>
In-Reply-To: <103118@nixpkgs.nixlore.dev>
References: <103118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103118#issuecomment-726289747
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose that we just add `cargoHash` as a supported attribute first and update the documentation when SRI hashes become endorsed as the default for nixpkgs.

@andir any opinion on this?
