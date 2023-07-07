From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aldente: init at 1.22
Date: Fri, 07 Jul 2023 20:22:51 +0000
Message-ID: <242000.c1626033629@nixpkgs.nixlore.dev>
In-Reply-To: <242000@nixpkgs.nixlore.dev>
References: <242000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242000#issuecomment-1626033629
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I committed your requested changes and squashed them.

On aarch64-darwin:

```shell
$ nix run nixpkgs#nixpkgs-review -- pr 242000
1 package added:
aldente (init at 1.22)
1 package built:
aldente
```
