From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Wed, 14 Oct 2020 15:05:02 +0000
Message-ID: <95542.c708464292@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-708464292
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 Gotcha, that's fine then.

> It does seem like future work could build off this to always build the sysroot as a separate derivation, allowing the same rustc to be used for native and cross-compiled builds.

Exactly!

@Kloenk You're always free to test it but I was just asking for code review :). We should write that small blog os test soon too.
