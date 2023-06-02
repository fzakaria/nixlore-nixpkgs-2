From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-pages: set files/dirs as +w when copied during elm-init
Date: Fri, 02 Jun 2023 07:29:34 +0000
Message-ID: <235300.c1573284739@nixpkgs.nixlore.dev>
In-Reply-To: <235300@nixpkgs.nixlore.dev>
References: <235300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235300#issuecomment-1573284739
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think similar problem to what this solves applies to quite a few tools from elmPackages. I have no problem with this fix as is but perhaps it might make sense to think if we can either make it easier for upstreams to avoid this issue or at least for us to patch packages in nixpkgs directly.
