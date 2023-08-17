From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: 1.0.83 -> 2023.227.93198
Date: Thu, 17 Aug 2023 12:54:37 +0000
Message-ID: <249324.c1682236501@nixpkgs.nixlore.dev>
In-Reply-To: <249324@nixpkgs.nixlore.dev>
References: <249324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249324#issuecomment-1682236501
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is off with your env version, on a fresh checkout of master it works fine. Your module is from unstable but the rest of the nixpkgs packages are from stable.
