From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Wed, 05 Apr 2023 23:01:56 +0000
Message-ID: <222254.c1498261759@nixpkgs.nixlore.dev>
In-Reply-To: <222254@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#issuecomment-1498261759
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you think that the pygobject3 will fix this? Still waiting on my virtual machine to install.

@jtojnar knows *way* more about it than I do, so I would defer to what they say. I only mentioned that because adding it locally seemed to be enough to get everything to work (I didn't entirely clear my environment either, just `PATH`, so the whole `wrapGAppsNoGuiHook` might be needed)
