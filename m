From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonVPN official GUI client
Date: Sat, 23 Oct 2021 04:04:32 +0000
Message-ID: <140367.c950052933@nixpkgs.nixlore.dev>
In-Reply-To: <140367@nixpkgs.nixlore.dev>
References: <140367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140367#issuecomment-950052933
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build the missing two libraries (`protonvpn-nm-lib` and `proton-client`) and I'm building the application almost from scratch.

It works as expected (login, connect to a server successfully, enabling Netblock, Secure Core and Killswitch; filtering countries). Going to set the PR, but for sure it might require some improvements.
