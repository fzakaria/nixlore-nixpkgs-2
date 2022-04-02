From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cvc5: init at 1.0.0 & symfpu: init at 8fbe139b
Date: Sat, 02 Apr 2022 23:45:02 +0000
Message-ID: <166740.c1086743139@nixpkgs.nixlore.dev>
In-Reply-To: <166740@nixpkgs.nixlore.dev>
References: <166740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166740#issuecomment-1086743139
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

p.s. did you have a go at enabling the tests for `cvc5`? A quick try suggests a small amount of `LD_LIBRARY_PATH`/`DYLD_LIBRARY_PATH` manipulation may be needed, but might not be too difficult.
