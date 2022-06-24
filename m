From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 3.1.10 -> 3.1.14
Date: Fri, 24 Jun 2022 19:04:58 +0000
Message-ID: <178620.c1165853883@nixpkgs.nixlore.dev>
In-Reply-To: <178620@nixpkgs.nixlore.dev>
References: <178620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178620#issuecomment-1165853883
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more change I'd like to make before merge. In testing this PR's release on some test projects, I noticed that https://github.com/WebAssembly/binaryen/pull/4321 fixed an issue I kept running into, which is now merged upstream. I'd like to patch that in too!
