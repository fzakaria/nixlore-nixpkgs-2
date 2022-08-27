From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, clang-tools: move libcxx before cflags
Date: Sat, 27 Aug 2022 17:11:34 +0000
Message-ID: <185569.c1229229457@nixpkgs.nixlore.dev>
In-Reply-To: <185569@nixpkgs.nixlore.dev>
References: <185569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185569#issuecomment-1229229457
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xcbuild` currently builds on `aarch64-darwin`. Is this only supposed to fix the build when applied along with #161561, or am I missing something here?
