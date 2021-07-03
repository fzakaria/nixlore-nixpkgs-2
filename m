From: "dbarrosop" <dbarrosop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: issues with neovim 0.5.0 on an M1 macbook
Date: Sat, 03 Jul 2021 11:15:43 +0000
Message-ID: <129099.c873391698@nixpkgs.nixlore.dev>
In-Reply-To: <129099@nixpkgs.nixlore.dev>
References: <129099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129099#issuecomment-873391698
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that did the trick. It is weird as I can install luajit with no issue so maybe this is just an issue with the build setup rather than with the lua interpreter?
