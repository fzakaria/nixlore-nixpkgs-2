From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.53.1 -> 3.54.0
Date: Wed, 08 Feb 2023 05:42:30 +0000
Message-ID: <215186.c1422047300@nixpkgs.nixlore.dev>
In-Reply-To: <215186@nixpkgs.nixlore.dev>
References: <215186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215186#issuecomment-1422047300
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pulumi pulumiPackages.pulumi-language-nodejs pulumiPackages.pulumi-language-python python310Packages.pulumi python310Packages.pulumi-aws python310Packages.pulumi-aws-native python310Packages.pulumi-azure-native python310Packages.pulumi-random python311Packages.pulumi python311Packages.pulumi-aws
