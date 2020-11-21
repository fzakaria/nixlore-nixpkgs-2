From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] terraform-providers: build automated providers with Go module
Date: Sat, 21 Nov 2020 00:29:57 +0000
Message-ID: <103822.r535856997@nixpkgs.nixlore.dev>
In-Reply-To: <103822@nixpkgs.nixlore.dev>
References: <103822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103822#pullrequestreview-535856997
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but I'll defer to @kalbasit on go packaging

```
https://github.com/NixOS/nixpkgs/pull/103822
19 packages built:
terraform-full terraform-providers.archive terraform-providers.aws terraform-providers.digitalocean terraform-providers.dns terraform-providers.external terraform-providers.google terraform-providers.google-beta terraform-providers.helm terraform-providers.http terraform-providers.ibm terraform-providers.local terraform-providers.null terraform-providers.random terraform-providers.template terraform-providers.tls terraform_0_11-full terraform_plugins_test terragrunt
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
