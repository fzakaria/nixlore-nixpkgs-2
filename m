From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Evolution with plugins
Date: Mon, 31 Aug 2020 11:12:50 +0000
Message-ID: <92775.c683715498@nixpkgs.nixlore.dev>
In-Reply-To: <92775@nixpkgs.nixlore.dev>
References: <92775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92775#issuecomment-683715498
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the environment of the various `evolution-*` processes it seems that they don't have the environment variable. Are they started by dbus ?
