From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable FF for many gamepads
Date: Mon, 24 Jan 2022 09:28:46 +0000
Message-ID: <155613.c1019891677@nixpkgs.nixlore.dev>
In-Reply-To: <155613@nixpkgs.nixlore.dev>
References: <155613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155613#issuecomment-1019891677
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> linuxKernel.kernels: ...

I don't think that attrpath exists. I'd write "linux:" in the commit message.
