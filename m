From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, clang-tools: move libcxx before cflags
Date: Fri, 26 Aug 2022 19:17:15 +0000
Message-ID: <185569.c1228832634@nixpkgs.nixlore.dev>
In-Reply-To: <185569@nixpkgs.nixlore.dev>
References: <185569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185569#issuecomment-1228832634
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, the build did not fail for me without this change but I just noticed this is specific to aarch64-darwin... I'll ask whether someone can test this.

@toonn, I'm running the build for `xcbuild` at this commit now on `aarch64-darwin`.
