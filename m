From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 01:49:56 +0000
Message-ID: <176464.c1149360668@nixpkgs.nixlore.dev>
In-Reply-To: <176464@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#issuecomment-1149360668
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remember that gobject-introspection has to be in both buildInputs and nativeBuildInputs
