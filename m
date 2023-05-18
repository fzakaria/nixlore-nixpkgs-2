From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluej: 5.0.3 -> 5.1.0
Date: Thu, 18 May 2023 10:16:33 +0000
Message-ID: <232391.c1552841528@nixpkgs.nixlore.dev>
In-Reply-To: <232391@nixpkgs.nixlore.dev>
References: <232391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232391#issuecomment-1552841528
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this package is currently broken on master because javafx is disabled by default now (it builds, but fails immediately when running).
