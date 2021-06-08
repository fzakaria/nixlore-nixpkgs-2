From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage-based packages: cargoBuildFlags is not overridable
Date: Tue, 08 Jun 2021 08:24:59 +0000
Message-ID: <103130.c856567500@nixpkgs.nixlore.dev>
In-Reply-To: <103130@nixpkgs.nixlore.dev>
References: <103130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103130#issuecomment-856567500
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the problem is resolved, as build logs indicate successful application of Cargo build flags when using the example from my original issue report.
