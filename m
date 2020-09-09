From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyrebird: init at 1.1.0
Date: Wed, 09 Sep 2020 05:53:10 +0000
Message-ID: <96895.c689323223@nixpkgs.nixlore.dev>
In-Reply-To: <96895@nixpkgs.nixlore.dev>
References: <96895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96895#issuecomment-689323223
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A warning for all possible reviewers: This PR was branched of while the [fontconfig font cache issue](https://github.com/NixOS/nixpkgs/issues/97418) was present in master. If the system behaves weird after `nix-review`, run `fc-cache -r`.
