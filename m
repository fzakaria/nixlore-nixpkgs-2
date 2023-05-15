From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Mon, 15 May 2023 08:22:56 +0000
Message-ID: <231960.c1547408304@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1547408304
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [rustc documentation](https://doc.rust-lang.org/nightly/rustc/codegen-options/index.html#linker-flavor) also mentions that it always uses `-flavor` with lld.
