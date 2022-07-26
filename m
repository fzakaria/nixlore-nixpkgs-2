From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscriptenStdenv: document .emscriptencache
Date: Tue, 26 Jul 2022 03:11:32 +0000
Message-ID: <181363.c1194943169@nixpkgs.nixlore.dev>
In-Reply-To: <181363@nixpkgs.nixlore.dev>
References: <181363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181363#issuecomment-1194943169
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wondering if we should consider emscripten a language framework or tool for cross compilation with wasm as target platform. If we treat it as cross compilation, maybe we can wrap packages such as make and cmake to emmake and emcmake.
