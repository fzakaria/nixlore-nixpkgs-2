From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Tue, 05 Apr 2022 21:09:00 +0000
Message-ID: <167250.c1089352681@nixpkgs.nixlore.dev>
In-Reply-To: <167250@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#issuecomment-1089352681
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sounds good, I think it makes sense to merge this one first since it will help us to set `cudaPackages = cudaPackages_11_6` when merging https://github.com/NixOS/nixpkgs/pull/167016.
