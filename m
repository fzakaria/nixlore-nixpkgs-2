From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PACKAGE REQUEST] Sharenix
Date: Fri, 01 Oct 2021 23:12:21 +0000
Message-ID: <139894.c932627500@nixpkgs.nixlore.dev>
In-Reply-To: <139894@nixpkgs.nixlore.dev>
References: <139894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139894#issuecomment-932627500
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Writing an expression for a precompiled library can get a bit of a tricky thing, there are some docs about it on the not so good unofficial wiki and a hint is to use autopatchelf.
