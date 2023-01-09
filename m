From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cachix-agent: disable restartIfChanged
Date: Mon, 09 Jan 2023 15:42:33 +0000
Message-ID: <209884.c1375826388@nixpkgs.nixlore.dev>
In-Reply-To: <209884@nixpkgs.nixlore.dev>
References: <209884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209884#issuecomment-1375826388
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this will help, all deployments are done as a subprocess, so they shouldn't related to restarts. Do you have an example log?
