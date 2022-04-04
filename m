From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure that `torchvision` uses the same `cudatoolkit` version as `pytorch`
Date: Mon, 04 Apr 2022 14:55:28 +0000
Message-ID: <166948.c1087661222@nixpkgs.nixlore.dev>
In-Reply-To: <166948@nixpkgs.nixlore.dev>
References: <166948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166948#issuecomment-1087661222
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing this now in https://github.com/NixOS/nixpkgs/pull/167016 however we're missing `cudaArchList`.
