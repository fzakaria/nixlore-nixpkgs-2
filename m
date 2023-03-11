From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium maintenance
Date: Sat, 11 Mar 2023 22:50:28 +0000
Message-ID: <213862.c1465043581@nixpkgs.nixlore.dev>
In-Reply-To: <213862@nixpkgs.nixlore.dev>
References: <213862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1465043581
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiler bug in LLVM <= 15. Requires LLVM 16 or higher (unreleased). See also https://github.com/llvm/llvm-project/issues/48582.
