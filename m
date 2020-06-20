From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Sat, 20 Jun 2020 01:54:58 +0000
Message-ID: <89453.c646919707@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-646919707
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO `useVend` could be slightly more fitting, so we could describe it as: "Whether to use [vend](https://github.com/nomad-software/vend) instead of `go mod vendor` to vendorize the go module dependencies".
But I don't have a strong opinion about it.
