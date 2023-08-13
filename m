From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nvidia: allow compute workloads
Date: Sun, 13 Aug 2023 19:30:13 +0000
Message-ID: <248801.c1676443679@nixpkgs.nixlore.dev>
In-Reply-To: <248801@nixpkgs.nixlore.dev>
References: <248801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248801#issuecomment-1676443679
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated.

Interesting side-effect I observed is that NVIDIA Offload works regardless of the other offload configuration being implemented or not - at least on Wayland (Hyrpland).
