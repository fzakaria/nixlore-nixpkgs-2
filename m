From: "Turakar" <Turakar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: bump cudaPackages_11 -> cudaPackages_12
Date: Tue, 28 Nov 2023 10:13:44 +0000
Message-ID: <222778.c1829505614@nixpkgs.nixlore.dev>
In-Reply-To: <222778@nixpkgs.nixlore.dev>
References: <222778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222778#issuecomment-1829505614
X-GitHub-Login: Turakar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! Note that `cudaPackages` is just the default we set, and you can override* it locally. That said, it's definitely the time we bumped the default version, we were just caught up with other stuff

~~Thanks, your suggestion worked! It seems like cuDNN 8.9.2 is not packaged, yet. I think it might be easier for me to go for CUDA 11.8 for now.~~ It is in unstable. Nice :slightly_smiling_face:
