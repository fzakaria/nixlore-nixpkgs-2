From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm{8,11}-ce: init at 20.1.0
Date: Tue, 14 Jul 2020 19:57:05 +0000
Message-ID: <93139.c658382212@nixpkgs.nixlore.dev>
In-Reply-To: <93139@nixpkgs.nixlore.dev>
References: <93139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93139#issuecomment-658382212
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hlolli 
Yeah the polyglot binaries work. I've been able to run simple programs in truffleruby and graalpython.

the wasm binary doesn't crash, but I'm unable to confirm that it runs any wasm file.
I've never worked with wasm before and my minimal emscripten compiled example doesn't run.
