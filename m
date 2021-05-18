From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: 5 -> 6
Date: Tue, 18 May 2021 15:32:02 +0000
Message-ID: <122759.c843273603@nixpkgs.nixlore.dev>
In-Reply-To: <122759@nixpkgs.nixlore.dev>
References: <122759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122759#issuecomment-843273603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I guess we should make `gtk-sharp-2_0` use `mono5`. Do all depending packages also have to use `mono5` then?
> 
> No one addressed this.

Seems to have been fixed by https://github.com/NixOS/nixpkgs/pull/123521.
