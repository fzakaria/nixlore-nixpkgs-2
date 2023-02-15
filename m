From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvAdapters: add useMoldLinker
Date: Wed, 15 Feb 2023 20:28:10 +0000
Message-ID: <216383.c1431987669@nixpkgs.nixlore.dev>
In-Reply-To: <216383@nixpkgs.nixlore.dev>
References: <216383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216383#issuecomment-1431987669
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds good. The wrapper could also "promote" one of the `ld.*` if there is no `ld`.
