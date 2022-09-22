From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.moonraker: fix config options location
Date: Thu, 22 Sep 2022 23:38:02 +0000
Message-ID: <192496.c1255660598@nixpkgs.nixlore.dev>
In-Reply-To: <192496@nixpkgs.nixlore.dev>
References: <192496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192496#issuecomment-1255660598
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zhaofengli 
Oof :(
Could you also add PrivateTmp=true to your PR? It's creates logs in /tmp.
