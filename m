From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Mon, 31 Oct 2022 15:49:46 +0000
Message-ID: <191768.c1297294351@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1297294351
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, summary of what's problematic:

* documentation for certain sub-options from provisioning
* migration guide
* getting rid of default secrets (#198113)
* anything else I'm forgetting right now?

First of all, I'd like to apologize, I missed a few parts upon reviewing this and I'll do my best to not let this happen again.

I'll start a PR to fix up the documentation stuff now.
