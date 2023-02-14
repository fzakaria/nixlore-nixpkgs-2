From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: publish sbom of rust dependencies
Date: Tue, 14 Feb 2023 19:36:40 +0000
Message-ID: <216355.c1430277103@nixpkgs.nixlore.dev>
In-Reply-To: <216355@nixpkgs.nixlore.dev>
References: <216355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216355#issuecomment-1430277103
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a similar functionality implemented with [cargo-auditable](https://github.com/rust-secure-code/cargo-auditable) (see https://github.com/NixOS/nixpkgs/issues/200563) that is planned to be made the default (see discussions in https://github.com/NixOS/nixpkgs/pull/204686). Would this qualify as SBOM?
