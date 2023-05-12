From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: 0.1.2 -> 0.1.8
Date: Fri, 12 May 2023 16:49:10 +0000
Message-ID: <231498.r1424854449@nixpkgs.nixlore.dev>
In-Reply-To: <231498@nixpkgs.nixlore.dev>
References: <231498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231498#pullrequestreview-1424854449
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Re-used my _nixos-shell_ from #228422.
I successfully tested the following things :)
- Runner registration
- Basic workflow `runs-on:` some `:host` label I registered beforehand
- Basic workflow `runs-on:` some `:docker://` labels I registered beforehand

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
