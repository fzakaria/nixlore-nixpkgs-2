From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nextcloud26: init at 26.0.0
Date: Wed, 22 Mar 2023 20:31:22 +0000
Message-ID: <222372.c1480222037@nixpkgs.nixlore.dev>
In-Reply-To: <222372@nixpkgs.nixlore.dev>
References: <222372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222372#issuecomment-1480222037
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also needs a manual backport (i.e. backport pf `pkgs.nextcloud26`), but without the breaking stuff (i.e. changed defaults). Happy to take care of that soonisherer (what's it called if it's soon, but after the soonish from the latest comment? :thinking: )
