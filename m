From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 `nixos-install` process does not work with `environment.systemPackages`
Date: Mon, 07 Jun 2021 00:15:52 +0000
Message-ID: <125860.c855488839@nixpkgs.nixlore.dev>
In-Reply-To: <125860@nixpkgs.nixlore.dev>
References: <125860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125860#issuecomment-855488839
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I'm not sure if that's related but it is at least another data point to suggest that nixos-up should install home-manager some other way. I'm a bit concerned that home-manger is pushing so many people towards the channel installation. My understanding is that channels are known to be suboptimal and are on the way out. I wish it wasn't the recommended home-manager installation method.
