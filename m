From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-louvain: init at 0.15
Date: Wed, 23 Jun 2021 15:16:51 +0000
Message-ID: <127818.c866927927@nixpkgs.nixlore.dev>
In-Reply-To: <127818@nixpkgs.nixlore.dev>
References: <127818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127818#issuecomment-866927927
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if it had none, wouldn't it be better to run `checkPhase` nonetheless? Upstream could add them later. Anyway, I'd like to enable them in https://github.com/NixOS/nixpkgs/pull/127926.
