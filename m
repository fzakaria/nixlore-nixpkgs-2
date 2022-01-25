From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: allow capset with components using ping command
Date: Tue, 25 Jan 2022 17:46:47 +0000
Message-ID: <156738.r862654615@nixpkgs.nixlore.dev>
In-Reply-To: <156738@nixpkgs.nixlore.dev>
References: <156738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156738#pullrequestreview-862654615
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on `x86_64-linux`, it fixed the coredumps I previously had with `wake_on_lan`.

Thanks for the debug & fix!

Reviewed-by: newAM <newAM@users.noreply.github.com>
