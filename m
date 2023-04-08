From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: unstable-2022-06-30 -> 1.3-beta2
Date: Sat, 08 Apr 2023 19:11:00 +0000
Message-ID: <225261.r1376794754@nixpkgs.nixlore.dev>
In-Reply-To: <225261@nixpkgs.nixlore.dev>
References: <225261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225261#pullrequestreview-1376794754
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks pretty good I think :)
Compiles and runs on `x86_64-linux`

And I feel like updating to a beta/pre-release makes sense in this case.
 
Just one thing:
From https://nixos.org/manual/nixpkgs/stable/#sec-package-naming

> The `version` attribute *must* start with a digit e.g`"0.3.1rc2".
