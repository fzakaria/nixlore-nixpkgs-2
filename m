From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.39 -> 3.1.40
Date: Wed, 31 May 2023 19:18:29 +0000
Message-ID: <235216.c1570797209@nixpkgs.nixlore.dev>
In-Reply-To: <235216@nixpkgs.nixlore.dev>
References: <235216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235216#issuecomment-1570797209
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.1.40 is broken due to https://github.com/emscripten-core/emscripten/issues/19466, will require backport to LLVM.
