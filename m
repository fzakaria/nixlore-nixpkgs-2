From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Sun, 21 Jun 2020 22:04:30 +0000
Message-ID: <91213.c647187663@nixpkgs.nixlore.dev>
In-Reply-To: <91213@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#issuecomment-647187663
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, why is this an improvement if the closure size isn't decreased? I assume that at least a perl is still in the closure for e.g. `nixos-generate-config`.
