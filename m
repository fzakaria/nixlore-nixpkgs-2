From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.tensorflow-bin_2 fails to install with the updated gast
Date: Wed, 06 Jan 2021 21:40:46 +0000
Message-ID: <108614.c755731208@nixpkgs.nixlore.dev>
In-Reply-To: <108614@nixpkgs.nixlore.dev>
References: <108614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108614#issuecomment-755731208
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are also other dependencies that fail the version checks: scipy==1.4.1 and tensorflow-estimator<2.2.0,>=2.1.0rc0.
