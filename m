From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Common lisp update
Date: Wed, 20 Oct 2021 09:36:57 +0000
Message-ID: <142209.c947496083@nixpkgs.nixlore.dev>
In-Reply-To: <142209@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209#issuecomment-947496083
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What SBCL version is Quicklisp using now? Can we bump our default SBCL to 2.1.9? Currently we are still on 2.1.2, I think.

I hadn't noticed this. I'll try switching the default to 2.1.9 and if it works I'll push it on this branch too. Maybe it will help the `caveman` package to magically come back :)
