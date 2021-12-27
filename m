From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/generic: introduce shellDryRun
Date: Mon, 27 Dec 2021 20:24:11 +0000
Message-ID: <151371.c1001739709@nixpkgs.nixlore.dev>
In-Reply-To: <151371@nixpkgs.nixlore.dev>
References: <151371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151371#issuecomment-1001739709
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ready. The darwin failures are unrelated, let's try restarting the build
@ofborg build tests.trivial-builders.overriding
