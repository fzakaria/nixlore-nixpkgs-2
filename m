From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 28 Apr 2021 13:14:08 +0000
Message-ID: <117881.c828445336@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-828445336
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed 28 Apr 2021, Michael Raskin wrote:
> 
> I think a patched upstream binary release and non-perfect source build can coexist and both add value. 

Super! I will look into cleaning up the expressions – possibly tomorrow (Thursday) – to file a separate PR.

> Do I understand correctly that LLVM is not broken out right now?

That is correct, both for v1.0.x and v1.5.x.
