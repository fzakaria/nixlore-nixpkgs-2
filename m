From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GameConqueror
Date: Tue, 17 Jan 2023 04:00:56 +0000
Message-ID: <107650.c1384802949@nixpkgs.nixlore.dev>
In-Reply-To: <107650@nixpkgs.nixlore.dev>
References: <107650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107650#issuecomment-1384802949
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgonyea based on this PR https://github.com/NixOS/nixpkgs/pull/189505/files , I think you need to add `gobject-introspection` to `nativeBuildInputs`.
