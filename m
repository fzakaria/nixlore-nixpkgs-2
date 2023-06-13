From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pulumi: fix hash
Date: Tue, 13 Jun 2023 13:51:54 +0000
Message-ID: <237553.c1589362311@nixpkgs.nixlore.dev>
In-Reply-To: <237553@nixpkgs.nixlore.dev>
References: <237553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237553#issuecomment-1589362311
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 237553` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pulumiPackages.pulumi-language-go
- pulumiPackages.pulumi-language-nodejs

  18 packages built:

- pulumi
- pulumiPackages.pulumi-language-python
- python310Packages.pulumi
- python310Packages.pulumi-aws
- python310Packages.pulumi-aws-native
- python310Packages.pulumi-aws-native.dist
- python310Packages.pulumi-aws.dist
- python310Packages.pulumi-azure-native
- python310Packages.pulumi-azure-native.dist
- python310Packages.pulumi-command
- python310Packages.pulumi-command.dist
- python310Packages.pulumi-random
- python310Packages.pulumi-random.dist
- python310Packages.pulumi.dist
- python311Packages.pulumi
- python311Packages.pulumi-aws
- python311Packages.pulumi-aws.dist
- python311Packages.pulumi.dist
