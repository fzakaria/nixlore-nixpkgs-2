From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.25.2+k3s1 -> 1.25.3+k3s1
Date: Fri, 28 Oct 2022 17:32:41 +0000
Message-ID: <197871.c1295268578@nixpkgs.nixlore.dev>
In-Reply-To: <197871@nixpkgs.nixlore.dev>
References: <197871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197871#issuecomment-1295268578
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if bot runs passthru tests because test was broken for multi-node (#198316) and still opened this PR. What happened?

Failed evaluation on CI too:
https://logs.nix.ci/?key=nixos/nixpkgs.197871&attempt_id=1c3d5df9-b300-42df-a747-bfe195ef126c

(This problem is fixed at #198316 still not merged.)
