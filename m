From: "darkone23" <darkone23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Thu, 11 May 2023 17:17:13 +0000
Message-ID: <180175.c1544387711@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-1544387711
X-GitHub-Login: darkone23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also running into these deadlocks on nixpkgs-unstable.

edit: see mentioned below that this might be related to wireguard. 
I use tailscale - might try to play around with whether removing that setup makes any difference on this issue for me.
