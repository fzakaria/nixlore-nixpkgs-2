From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: publish sbom of rust dependencies
Date: Tue, 14 Feb 2023 21:51:54 +0000
Message-ID: <216355.c1430423633@nixpkgs.nixlore.dev>
In-Reply-To: <216355@nixpkgs.nixlore.dev>
References: <216355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216355#issuecomment-1430423633
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make more sense to ask the cargo-auditable folks to add support for generating one of the SBOM formats from their metadata, if possible?

does not look like it's an option
https://github.com/rust-secure-code/cargo-auditable/issues/99#issuecomment-1408940406
