From: "nxy7" <nxy7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: k0s
Date: Wed, 20 Sep 2023 12:54:31 +0000
Message-ID: <247158.c1727670789@nixpkgs.nixlore.dev>
In-Reply-To: <247158@nixpkgs.nixlore.dev>
References: <247158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247158#issuecomment-1727670789
X-GitHub-Login: nxy7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might not be very helpful, but it can maybe be easier to try using k0s with cilium (installed via helm) as CNI and kube-proxy replacement, just to make sure that everything else is working correctly.
