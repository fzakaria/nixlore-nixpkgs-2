From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE won't build on i686
Date: Wed, 02 Nov 2022 16:23:14 +0000
Message-ID: <195710.c1300822619@nixpkgs.nixlore.dev>
In-Reply-To: <195710@nixpkgs.nixlore.dev>
References: <195710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195710#issuecomment-1300822619
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is time to let go of i686-linux. Keeping it around for wine/steam is fine, but we haven't even been able to build firefox for i686-linux since 2020.
