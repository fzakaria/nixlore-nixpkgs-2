From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-settings-daemon: fix csd-backlight-helper build, fixes #101128
Date: Thu, 22 Oct 2020 16:20:29 +0000
Message-ID: <101394.c714605993@nixpkgs.nixlore.dev>
In-Reply-To: <101394@nixpkgs.nixlore.dev>
References: <101394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101394#issuecomment-714605993
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

omg it's a circular dependency because cinnamon-session needs cinnamon-settings-daemon and so on :rofl:
