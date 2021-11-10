From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package naming rules
Date: Wed, 10 Nov 2021 12:05:50 +0000
Message-ID: <145344.c965067546@nixpkgs.nixlore.dev>
In-Reply-To: <145344@nixpkgs.nixlore.dev>
References: <145344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145344#issuecomment-965067546
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then why `vim_configurable` rather `vim.configurable` 

we could probably do that with passthru attributes

> or `vim-configurable`?

iirc in 2007 when vim_configurable was added, package names didn't support `-`
