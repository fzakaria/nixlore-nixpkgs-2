From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: enable tests
Date: Tue, 29 Mar 2022 00:17:32 +0000
Message-ID: <166012.c1081274229@nixpkgs.nixlore.dev>
In-Reply-To: <166012@nixpkgs.nixlore.dev>
References: <166012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166012#issuecomment-1081274229
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect a port 8080 collision on ofborg's darwin x86_64 run...

@ofborg build python39Packages.gdal python310Packages.gdal
