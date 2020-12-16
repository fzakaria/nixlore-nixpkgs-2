From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 16 Dec 2020 13:16:53 +0000
Message-ID: <105026.c746271532@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-746271532
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that no native stable build has been produced yet, so you will need to use the beta or nightly channel until Rust 1.49 is released.

Source: https://github.com/rust-lang/rust/issues/73908#issuecomment-734918768

So we have to decide if we want to package a nightly rust for now, or wait until the release of rust 1.49.
