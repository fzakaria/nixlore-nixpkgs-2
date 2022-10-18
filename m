From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lispPackages_new.cl-freetype2: Fix freetype native dependency
Date: Tue, 18 Oct 2022 06:44:27 +0000
Message-ID: <195378.c1281888085@nixpkgs.nixlore.dev>
In-Reply-To: <195378@nixpkgs.nixlore.dev>
References: <195378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195378#issuecomment-1281888085
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package compiles fine on x86_64-linux, didn't try it though.
> 
> I see some packages build failures with `nixpkgs-review` and I'm not aware of the state of lispPackages_new, but given the name I suppose it's a work in progress?

See https://github.com/NixOS/nixpkgs/issues/155851 which I think is relevant. Afaict it's WIP and intended to relpace lispPackages.
