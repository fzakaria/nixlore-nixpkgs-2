From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: make rlwrap optional in wrapper
Date: Thu, 10 Aug 2023 09:33:14 +0000
Message-ID: <248207.c1672883722@nixpkgs.nixlore.dev>
In-Reply-To: <248207@nixpkgs.nixlore.dev>
References: <248207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248207#issuecomment-1672883722
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without enabling option -> bin/bb(no rlwrap)
> With this option enabled -> bin/bb(no rlwrap), bin/bb-rlwrap (or whatever name it may be)

If we are going this route though, there is no reason to not enabling this to default.
