From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Wed, 20 Mar 2024 21:35:18 +0000
Message-ID: <141803.c2010681472@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-2010681472
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH, I'm not sure how much value there is to migrating the filesystem path (unless we splay the paths further to increase granularity). I suspect what users see in practice is the nixos option path
