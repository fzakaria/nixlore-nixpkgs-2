From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terraform/terragrunt packaging: terragrunt would still download all the plugins/providers
Date: Fri, 13 Nov 2020 08:27:06 +0000
Message-ID: <103631.c726600366@nixpkgs.nixlore.dev>
In-Reply-To: <103631@nixpkgs.nixlore.dev>
References: <103631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103631#issuecomment-726600366
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another one, in this configuration terragrunt would trigger terraform 0.12.29 instead of 0.13.* version, which is unexpected for sure.
