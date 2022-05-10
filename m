From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: fix sha256 for x86_64-linux/aarch64-linux
Date: Tue, 10 May 2022 07:58:52 +0000
Message-ID: <172284.c1122056895@nixpkgs.nixlore.dev>
In-Reply-To: <172284@nixpkgs.nixlore.dev>
References: <172284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172284#issuecomment-1122056895
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a temporary fix? Is there an issue with the fetchAttrs determinism?

(Im not very familiar with Bazel in or out of nixpkgs)



Either way getting this merged to reduce Hydra failures is good
