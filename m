From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 08 Dec 2020 05:59:16 +0000
Message-ID: <105026.c740397856@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-740397856
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quite a few things depend on Rust which doesn't look like it provides bootstrap tools for aarch64-apple-darwin yes?

IIRC rust is only yet supported on the nightly build. Stable support should come with the next release.
But not sure about any bootstrap tools.
