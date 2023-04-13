From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: allow all lints
Date: Thu, 13 Apr 2023 15:46:58 +0000
Message-ID: <225938.c1507199612@nixpkgs.nixlore.dev>
In-Reply-To: <225938@nixpkgs.nixlore.dev>
References: <225938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225938#issuecomment-1507199612
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no I think the assumption is good, I thought you were worried that having this in `cargoSetupHook` will allow all lints even when not compiling

Oh, I was just talking about the commit message, hence the quotes.

cc @alyssais for the TOML stuff -- should we be setting this somewhere else?
