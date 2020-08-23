From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: replace docker shim with CRI-O
Date: Sun, 23 Aug 2020 13:09:19 +0000
Message-ID: <96084.c678772579@nixpkgs.nixlore.dev>
In-Reply-To: <96084@nixpkgs.nixlore.dev>
References: <96084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96084#issuecomment-678772579
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest adding a nixos test for `cri-o` so it can be tested without kubernetes.
