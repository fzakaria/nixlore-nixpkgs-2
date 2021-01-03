From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 02:23:06 +0000
Message-ID: <108275.r560665331@nixpkgs.nixlore.dev>
In-Reply-To: <108275@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#pullrequestreview-560665331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After you moved the plugins we now have two times plugins in the path. I think it should be dropped from the nix file.
