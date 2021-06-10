From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Thu, 10 Jun 2021 18:39:34 +0000
Message-ID: <125308.c858892406@nixpkgs.nixlore.dev>
In-Reply-To: <125308@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#issuecomment-858892406
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will the plugins continue to work when linked to `~/.config/obs-studio/plugins/` or do they **have** to be added with `wrapOBS`? I'll probably update the obs module in home-manager either way but it'd be good to know if this is a breaking change there
