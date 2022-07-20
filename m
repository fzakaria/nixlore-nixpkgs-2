From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add PAT support
Date: Wed, 20 Jul 2022 08:01:21 +0000
Message-ID: <181823.c1189956113@nixpkgs.nixlore.dev>
In-Reply-To: <181823@nixpkgs.nixlore.dev>
References: <181823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181823#issuecomment-1189956113
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While browsing the runner source code, I noticed that the configuration routine has PAT support built in which does pretty much the same thing like the Python script in this PR—it just isn't mentioned in the docs. Stay tuned for a follow-up PR.
