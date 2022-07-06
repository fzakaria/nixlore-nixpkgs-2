From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] skawarePackages.*: Summer 2022 releases
Date: Wed, 06 Jul 2022 16:43:38 +0000
Message-ID: <179668.c1176444426@nixpkgs.nixlore.dev>
In-Reply-To: <179668@nixpkgs.nixlore.dev>
References: <179668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179668#issuecomment-1176444426
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As it stands the manpages [don't _exactly_ match the execline-2.9.0.1 documentation](https://github.com/skarnet/execline/commit/28b89edabbd5ee76147a4aa2ccef94ab60d28c0d#diff-f37c36067a01c281dbc085e84557a8da28499206c460d70d565d3629155a4ea2R22).

I think this is fine.  The man pages are a different package, and it doesn't make sense to hold back on important bug fixes just because the man page package hasn't released yet.  Is this the only reason this PR is a draft?
