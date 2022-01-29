From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux bump default LLVM to 11
Date: Sat, 29 Jan 2022 21:59:52 +0000
Message-ID: <142593.c1024994460@nixpkgs.nixlore.dev>
In-Reply-To: <142593@nixpkgs.nixlore.dev>
References: <142593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142593#issuecomment-1024994460
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My motivation for using the default is an assumption that most things that explicitly specify LLVM 11 probably do so because the default isn't recent enough.
