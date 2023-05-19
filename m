From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Fri, 19 May 2023 18:56:53 +0000
Message-ID: <217428.c1555098764@nixpkgs.nixlore.dev>
In-Reply-To: <217428@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#issuecomment-1555098764
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a note for a parallel emscripten change, #229718 (not merged as of this comment) would bump underlying emscripten from 3.1.24 to 3.1.39, which in turn requires LLVM 16 instead of 14.
