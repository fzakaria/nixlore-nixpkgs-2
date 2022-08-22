From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.0.0180 -> 9.0.0244
Date: Mon, 22 Aug 2022 14:33:37 +0000
Message-ID: <187868.c1222448170@nixpkgs.nixlore.dev>
In-Reply-To: <187868@nixpkgs.nixlore.dev>
References: <187868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187868#issuecomment-1222448170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild count is mostly inflated by vimPlugins.* which are very fast to build. How about we send this directly to master?
