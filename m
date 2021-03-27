From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 8.1.4 -> 9.4.0
Date: Sat, 27 Mar 2021 12:34:22 +0000
Message-ID: <116220.c808726115@nixpkgs.nixlore.dev>
In-Reply-To: <116220@nixpkgs.nixlore.dev>
References: <116220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116220#issuecomment-808726115
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently testing this commit cherry-picked ontop of 20.09 and just realised, that this causes dhcpcd to timeout and restart in an endless loop. Converting to draft for now.
