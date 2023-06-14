From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add `gettext` to nativeBuildInputs
Date: Wed, 14 Jun 2023 20:52:26 +0000
Message-ID: <237406.c1591968354@nixpkgs.nixlore.dev>
In-Reply-To: <237406@nixpkgs.nixlore.dev>
References: <237406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237406#issuecomment-1591968354
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the feedback,
I didn't found any evidence for perl usage in the build or in the source code, even debian does not have it as dep.
also `strictDeps` works without issue to compile.
