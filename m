From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ix: resholve so we do not have to wrap
Date: Wed, 20 Jul 2022 08:39:36 +0000
Message-ID: <181900.c1189994302@nixpkgs.nixlore.dev>
In-Reply-To: <181900@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900#issuecomment-1189994302
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg what's the benefit of using `resholve` instead of wrapping?

Also more generally, if we do it for `ix`, shouldn't we do it for lots of other packages? Then the issue becomes, why not go through an RFC rather than fragmenting nixpkgs further, with no explanation of why each approach is chosen?
