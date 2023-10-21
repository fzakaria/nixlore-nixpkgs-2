From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Sat, 21 Oct 2023 05:39:41 +0000
Message-ID: <258614.c1773679000@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1773679000
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rrbutani I'm not sure how I could safely unsquash the commits.

@fgaz I don't have any RISC-V hardware and I don't think many others do as well. It's possible your setup could be misconfigured though but I think for this PR, it's safe to ignore that failure for the merge. We can patch it if it turns out to be a reproducible issue that isn't specific to your configuration.
