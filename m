From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option coredump with std::bad_alloc
Date: Sun, 11 Oct 2020 18:20:25 +0000
Message-ID: <100081.c706745871@nixpkgs.nixlore.dev>
In-Reply-To: <100081@nixpkgs.nixlore.dev>
References: <100081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100081#issuecomment-706745871
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's more sever then that - it segfaults even when you run `nixos-option --help` if you are only curios - very not user friendly :)

cc @chkno
