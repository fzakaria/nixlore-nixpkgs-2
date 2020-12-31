From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver doesn't support multiple GPU setups
Date: Thu, 31 Dec 2020 21:19:49 +0000
Message-ID: <108018.c753175252@nixpkgs.nixlore.dev>
In-Reply-To: <108018@nixpkgs.nixlore.dev>
References: <108018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108018#issuecomment-753175252
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse even though in this case writing the config manually might be preferable (due to the large amount of nvidia-specific stuff), the xserver module remains very much inflexible.

After seeing how powerful nix can be, it just leaves me wishing the xserver module was just a little better :)
