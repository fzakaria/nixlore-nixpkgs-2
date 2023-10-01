From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `opencv4` and `scipy` cause `glibc` version conflicts with `cudaSupport`
Date: Sun, 01 Oct 2023 04:45:08 +0000
Message-ID: <258327.c1741956681@nixpkgs.nixlore.dev>
In-Reply-To: <258327@nixpkgs.nixlore.dev>
References: <258327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258327#issuecomment-1741956681
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that looks to be another need for https://github.com/NixOS/nixpkgs/issues/226165 :(

Tangentially related — does GPU pass through work with NixOS VMs?
