From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.openscad-nvim: init at 2022-04-15
Date: Mon, 20 Mar 2023 13:26:52 +0000
Message-ID: <222192.c1476232112@nixpkgs.nixlore.dev>
In-Reply-To: <222192@nixpkgs.nixlore.dev>
References: <222192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222192#issuecomment-1476232112
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not really sure if I should add the `htop`, `openscad` and `zathura` dependency to the plugin or inherit them from the environment. In the PR I burned in the paths to those executables.
