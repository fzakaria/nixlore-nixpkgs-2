From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging request] NocoDB
Date: Sat, 25 Jan 2025 05:35:30 +0000
Message-ID: <153512.c2613792903@nixpkgs.nixlore.dev>
In-Reply-To: <153512@nixpkgs.nixlore.dev>
References: <153512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153512#issuecomment-2613792903
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI they provide Nix expressions for the package itself and a NixOS module, as well as a flake that exposes both. At this particular moment it seems to be broken though: https://github.com/nocodb/nocodb/issues/10339
