From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: use ozone-platform-hint=auto
Date: Sun, 17 Sep 2023 23:16:01 +0000
Message-ID: <255676.c1722593272@nixpkgs.nixlore.dev>
In-Reply-To: <255676@nixpkgs.nixlore.dev>
References: <255676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255676#issuecomment-1722593272
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, maybe we could use auto but keep the check for the environment variable? Though at that point what's the difference between auto and wayland
