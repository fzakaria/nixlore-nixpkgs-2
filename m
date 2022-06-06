From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.firefox{,-esr} fails on hydra
Date: Mon, 06 Jun 2022 06:51:51 +0000
Message-ID: <176502.c1147109718@nixpkgs.nixlore.dev>
In-Reply-To: <176502@nixpkgs.nixlore.dev>
References: <176502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176502#issuecomment-1147109718
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I think you can just remove the `-> None` and it'll typecheck fine.
