From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.3.998 -> 1.10.3.1013
Date: Sun, 31 Oct 2021 01:20:52 +0000
Message-ID: <143919.r793659108@nixpkgs.nixlore.dev>
In-Reply-To: <143919@nixpkgs.nixlore.dev>
References: <143919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143919#pullrequestreview-793659108
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Did a basic testing using the binaries provided by @r-ryantm (this build triggered a rebuild on `clojure-lsp` that also triggered a build on `graalvm11-ce`, so quite a lot of rebuilds).

LGTM, and the binary seems to work fine.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
