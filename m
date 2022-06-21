From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omnisharp-roslyn: use buildDotnetModules
Date: Tue, 21 Jun 2022 13:55:41 +0000
Message-ID: <178004.r1013652396@nixpkgs.nixlore.dev>
In-Reply-To: <178004@nixpkgs.nixlore.dev>
References: <178004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178004#pullrequestreview-1013652396
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, once again thank you for the work :+1:

Result of `nixpkgs-review pr 178004` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- openvino
- python310Packages.openvino
- python39Packages.openvino

  3 packages built:

- nimlsp
- nuget-to-nix
- omnisharp-roslyn

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
