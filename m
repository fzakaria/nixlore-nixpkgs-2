From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua5_1, luajit and original luajit behave differently
Date: Fri, 05 Apr 2024 19:57:40 +0000
Message-ID: <189689.c2040538712@nixpkgs.nixlore.dev>
In-Reply-To: <189689@nixpkgs.nixlore.dev>
References: <189689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189689#issuecomment-2040538712
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be fixed on master see those tests https://github.com/NixOS/nixpkgs/blob/6c0dc5723dac06bfa0ebc2f28b3b3a76ad0e9aac/pkgs/development/interpreters/lua-5/tests/default.nix#L42 . I'll let you close once you are confident that fixed the issue
