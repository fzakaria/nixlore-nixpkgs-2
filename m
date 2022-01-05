From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: add support for aarch64-darwin
Date: Wed, 05 Jan 2022 07:46:33 +0000
Message-ID: <152800.c1005453232@nixpkgs.nixlore.dev>
In-Reply-To: <152800@nixpkgs.nixlore.dev>
References: <152800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152800#issuecomment-1005453232
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos it works with my project's testsuite, it's a standalone binary on macos that nix downloads from release page so I'm not sure how that can segfault (the only idea is a mismatch between chromedriver and chrome version)
