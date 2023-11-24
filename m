From: "Turakar" <Turakar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: bump cudaPackages_11 -> cudaPackages_12
Date: Fri, 24 Nov 2023 11:12:29 +0000
Message-ID: <222778.c1825518631@nixpkgs.nixlore.dev>
In-Reply-To: <222778@nixpkgs.nixlore.dev>
References: <222778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222778#issuecomment-1825518631
X-GitHub-Login: Turakar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, what is the state of this? I am currently using `dnf` on Fedora 37 for all CUDA stuff, but I encounter issues with the upgrade to 38 due to GCC incompatibilities with CUDA on Fedora 38. This led me to maybe try CUDA with Nix, but it seems like we still do not have any CUDA 12 support, although Torch moved to CUDA 12.1 as the new default?
