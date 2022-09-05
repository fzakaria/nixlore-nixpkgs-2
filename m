From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediatomb: wait for network-online.target + fix test
Date: Mon, 05 Sep 2022 15:15:16 +0000
Message-ID: <156232.c1237191999@nixpkgs.nixlore.dev>
In-Reply-To: <156232@nixpkgs.nixlore.dev>
References: <156232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156232#issuecomment-1237191999
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mediatomb test is now removed.

I was also able to remove the "hostnames are not supported" section, since gerbera has been updated in the meantime.
