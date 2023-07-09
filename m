From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctools-llvm: use cctools assembler on LLVM 11 and x86_64-darwin
Date: Sun, 09 Jul 2023 19:35:00 +0000
Message-ID: <242202.c1627805411@nixpkgs.nixlore.dev>
In-Reply-To: <242202@nixpkgs.nixlore.dev>
References: <242202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242202#issuecomment-1627805411
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank I updated the description since the scope of the PR changed and rebased it on staging-next. The x86_64-darwin stdend still has 460 packages to build on my system before I can confirm there are no issues with the final stdenv.
