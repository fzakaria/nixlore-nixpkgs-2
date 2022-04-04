From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure that `torchvision` uses the same `cudatoolkit` version as `pytorch`
Date: Mon, 04 Apr 2022 18:08:17 +0000
Message-ID: <166948.c1087859230@nixpkgs.nixlore.dev>
In-Reply-To: <166948@nixpkgs.nixlore.dev>
References: <166948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166948#issuecomment-1087859230
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an advantage to relating `cudaArchList` to `cudaPackages`? They seem like orthogonal concepts IIUC.
