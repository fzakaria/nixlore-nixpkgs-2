From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server doesn't build on aarch64-darwin
Date: Mon, 04 Oct 2021 19:05:54 +0000
Message-ID: <140180.c933771106@nixpkgs.nixlore.dev>
In-Reply-To: <140180@nixpkgs.nixlore.dev>
References: <140180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140180#issuecomment-933771106
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That’s an unrelated issue. That probably was a hardware/environment problem.
> 
> I had exactly the same error when hasskell-ide-ingine was building locally after nixpkgs update, so it seems indeed broken.

Oh, okay. I can reproduce. Thank’s for the report. Will fix this asap.
