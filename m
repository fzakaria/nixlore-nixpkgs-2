From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager properly
Date: Fri, 21 Oct 2022 13:55:15 +0000
Message-ID: <185761.c1287001884@nixpkgs.nixlore.dev>
In-Reply-To: <185761@nixpkgs.nixlore.dev>
References: <185761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185761#issuecomment-1287001884
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set `networking.networkmanager.enableStrongSwan = true;` instead
