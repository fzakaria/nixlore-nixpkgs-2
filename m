From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:36:20 +0000
Message-ID: <109461.c761047544@nixpkgs.nixlore.dev>
In-Reply-To: <109461@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#issuecomment-761047544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split ``init: experimental yosys-{bluespec, ghdl} plugins`` into two commits like ``yosys-bluespec: init at X``.

TLDR: Why did you revert the merge? Maybe just revert the individual commits?
