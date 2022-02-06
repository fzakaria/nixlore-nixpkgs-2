From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Remove some dead packages
Date: Sun, 06 Feb 2022 23:04:37 +0000
Message-ID: <158412.c1030934258@nixpkgs.nixlore.dev>
In-Reply-To: <158412@nixpkgs.nixlore.dev>
References: <158412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158412#issuecomment-1030934258
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

```session
8 packages removed:
deis (†1.13.3) deis (†1.13.4) encryptr (†2.0.0) gpgstats (†0.5) gwt-dnd (†2.6.5) gwt-widgets (†0.2.0) heme (†0.4.2) iops (†0.1)
```

BTW deis and deisctl were duplicates of the same tool.
