From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules/bundler-env: Replace makeWrapper with makeBinaryWrapper to make bundled ruby apps work on macOS
Date: Tue, 08 Mar 2022 14:29:27 +0000
Message-ID: <161298.c1061837336@nixpkgs.nixlore.dev>
In-Reply-To: <161298@nixpkgs.nixlore.dev>
References: <161298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161298#issuecomment-1061837336
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitively interesting but it seems to have some possible big implications (e.g.: all Ruby applications).

I can merge it but I definitively want someone else to review this.

@bergkvist Are you planning similar changes for other interpreted languages (e.g.: Python) 🤔 ?
