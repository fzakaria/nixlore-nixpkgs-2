From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager forgets everything
Date: Sat, 23 Sep 2023 23:45:39 +0000
Message-ID: <255837.c1732434266@nixpkgs.nixlore.dev>
In-Reply-To: <255837@nixpkgs.nixlore.dev>
References: <255837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255837#issuecomment-1732434266
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have dconf enabled? `programs.dconf.enable = true;`

Enabling dconf did it!
CC: @siryoussef
