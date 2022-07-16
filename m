From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-obc: init at 1.3.0
Date: Sat, 16 Jul 2022 22:23:43 +0000
Message-ID: <180711.c1186309959@nixpkgs.nixlore.dev>
In-Reply-To: <180711@nixpkgs.nixlore.dev>
References: <180711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180711#issuecomment-1186309959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are we copying this into opt? Can't we copy this under $out/share or something more FHS?
