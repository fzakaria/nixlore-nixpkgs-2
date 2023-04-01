From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb 4.2 does not start correctly (with unifi-controller)
Date: Sat, 01 Apr 2023 20:18:52 +0000
Message-ID: <224201.c1493106879@nixpkgs.nixlore.dev>
In-Reply-To: <224201@nixpkgs.nixlore.dev>
References: <224201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224201#issuecomment-1493106879
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is definitely a possibility. Worth to mention might be that mongodb 4.2 didn’t build at all for a while on nixos-unstable on aarch64-linux, but now that it started building again this issue surfaced.
