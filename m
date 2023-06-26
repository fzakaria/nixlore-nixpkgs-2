From: "emattiza" <emattiza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update: otel-cli 0.2.0 -> 0.3.0
Date: Mon, 26 Jun 2023 21:19:11 +0000
Message-ID: <235060.c1608278683@nixpkgs.nixlore.dev>
In-Reply-To: <235060@nixpkgs.nixlore.dev>
References: <235060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235060#issuecomment-1608278683
X-GitHub-Login: emattiza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pushed another edit. new integration tests added examples utilizing sleep and echo binaries from coreutils, so added to the package closure and the existing main_test.go PATH substitution
