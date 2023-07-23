From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudlog: pin php version
Date: Sun, 23 Jul 2023 21:09:35 +0000
Message-ID: <244463.c1646959957@nixpkgs.nixlore.dev>
In-Reply-To: <244463@nixpkgs.nixlore.dev>
References: <244463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244463#issuecomment-1646959957
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please consider using the `nixos/` prefix in your commit message when you are modifying a nixos module, not the package itself, in the future.

Here, it should have been `nixos/cloudlog: pin php version`.

See https://github.com/NixOS/nixpkgs/blob/d41a4e2ebe10fa78490916bfc9c8abb7a8737fd8/CONTRIBUTING.md#submitting-changes

Anyhow, thanks!
