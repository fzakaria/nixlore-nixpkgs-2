From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kodi: updates
Date: Wed, 23 Jun 2021 00:20:55 +0000
Message-ID: <127173.c866423652@nixpkgs.nixlore.dev>
In-Reply-To: <127173@nixpkgs.nixlore.dev>
References: <127173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127173#issuecomment-866423652
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I blew away my `~/.kodi` directory and everything worked. I'm not sure what to say. It seems `kodi` downloaded some `python` dependencies against my wishes... maybe that was messing with things :man_shrugging: 

I think I need to set my `~/.kodi/addons` directory read-only so it will just let `nixpkgs` manage addons! :angry: 

Thank you very much for your testing @minijackson :heart:
