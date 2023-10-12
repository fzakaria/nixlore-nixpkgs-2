From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 3.1.45 -> 3.1.47, binaryen: 114 -> 116
Date: Thu, 12 Oct 2023 16:51:00 +0000
Message-ID: <260267.c1759994033@nixpkgs.nixlore.dev>
In-Reply-To: <260267@nixpkgs.nixlore.dev>
References: <260267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260267#issuecomment-1759994033
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius does this look okay? There won't be any more point releases to LLVM 16, so I don't think any of that can get backported at this point, and LLVM 17 is a ways off for stability in nix, I assume.
