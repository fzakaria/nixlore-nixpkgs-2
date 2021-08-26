From: "danirabbit" <danirabbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pantheon-tweaks
Date: Thu, 26 Aug 2021 17:24:50 +0000
Message-ID: <115222.c906600122@nixpkgs.nixlore.dev>
In-Reply-To: <115222@nixpkgs.nixlore.dev>
References: <115222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115222#issuecomment-906600122
X-GitHub-Login: danirabbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak I would not recommend packaging this tweaks app. It regularly breaks since it references gsettings that aren't considered API. That's just my personal opinion though

I'm not familiar with NixOS options or what that means so I can't really offer an opinion there
