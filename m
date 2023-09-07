From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs29-macport
Date: Thu, 07 Sep 2023 11:08:16 +0000
Message-ID: <253502.c1709957840@nixpkgs.nixlore.dev>
In-Reply-To: <253502@nixpkgs.nixlore.dev>
References: <253502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253502#issuecomment-1709957840
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank I think the issue we're concerned about is still not fixed. `Info.plist` is missing and `emacs{28,29}-macport` is incorrectly built.
