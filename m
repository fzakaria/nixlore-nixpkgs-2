From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 00:14:18 +0000
Message-ID: <222376.c1478751987@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1478751987
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I get that it's possible to maintain custom config, but I'd love to contribute to Nix for everyone to enjoy. Scalr is a special case here because Scalr will almost certainly never be in the official registry due to the fact that they compete with Terraform Cloud. I don't even know if Hashicorp would allow them to publish their module to TFC, but even so, they probably host their own as a safety net so that Hashicorp couldn't remove it. I think for Scalr, all of the values can be derived from their GitHub page, rather than registry.scalr.io.
