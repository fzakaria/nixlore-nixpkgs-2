From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch kills bluetooth keyboard
Date: Sun, 19 Jul 2020 08:06:28 +0000
Message-ID: <93461.c660606208@nixpkgs.nixlore.dev>
In-Reply-To: <93461@nixpkgs.nixlore.dev>
References: <93461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93461#issuecomment-660606208
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure it's the kernel and not the `bluetooth` service? For me it's enough to restart that to lose connections for a couple seconds.
