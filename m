From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Thu, 03 Nov 2022 23:11:46 +0000
Message-ID: <199243.c1302777443@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#issuecomment-1302777443
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should users of the currently failing derivations wait until the respective maintainers update their dependencies to support ARM, and then wait a little longer while nixpkgs maintainers provide respective PRs for every individual failing package

Yes. 

> Upstream fixing can be happening in parallel to unblocking currently failing infra tooling needed on MacOS. 

No incentive for people to submit fixes upstream if we paper over it here.
