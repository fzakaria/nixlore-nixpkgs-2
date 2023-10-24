From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs
Date: Tue, 24 Oct 2023 18:22:25 +0000
Message-ID: <259725.c1777790159@nixpkgs.nixlore.dev>
In-Reply-To: <259725@nixpkgs.nixlore.dev>
References: <259725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259725#issuecomment-1777790159
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or can we move llvm-config to the dev output? I think the same has been done on llvm.

> But it may make $dev much larger, I doubt if circt-dev users need them.

Before I updated this, I'm checking if I can separate circt and llvm.
