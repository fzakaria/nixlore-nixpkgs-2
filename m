From: "Darkspirit" <Darkspirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Wed, 09 Feb 2022 14:53:26 +0000
Message-ID: <157061.c1033844867@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1033844867
X-GitHub-Login: Darkspirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work if you start Firefox with MOZ_DISABLE_RDD_SANDBOX=1 environment variable?
