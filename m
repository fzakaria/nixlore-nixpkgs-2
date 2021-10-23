From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] containerd: 1.5.4 -> 1.5.7
Date: Sat, 23 Oct 2021 10:48:06 +0000
Message-ID: <142356.c950133554@nixpkgs.nixlore.dev>
In-Reply-To: <142356@nixpkgs.nixlore.dev>
References: <142356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142356#issuecomment-950133554
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm this seems to have caused the output from `dockerTools.pullImage` to change, requiring stable users to update all their hashes.
