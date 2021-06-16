From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: 2.4.1 -> 2.5.0
Date: Wed, 16 Jun 2021 06:10:07 +0000
Message-ID: <125328.c862073592@nixpkgs.nixlore.dev>
In-Reply-To: <125328@nixpkgs.nixlore.dev>
References: <125328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125328#issuecomment-862073592
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai keras-nightly (and the other python dependencies) are not required during the build, as far as I can tell.
