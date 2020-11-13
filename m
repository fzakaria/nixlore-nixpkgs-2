From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.opencv4 missing the UMat type
Date: Fri, 13 Nov 2020 17:47:35 +0000
Message-ID: <91791.c726913345@nixpkgs.nixlore.dev>
In-Reply-To: <91791@nixpkgs.nixlore.dev>
References: <91791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91791#issuecomment-726913345
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UMat is still missing even if OpenCV is compiled with -DWITH_OPENCL=OFF, so is that the problem?
