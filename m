From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-feeds: 0.16.2 -> 2.2.0
Date: Sun, 19 Feb 2023 02:04:03 +0000
Message-ID: <217060.c1435816176@nixpkgs.nixlore.dev>
In-Reply-To: <217060@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060#issuecomment-1435816176
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The app builds fine without glib and glib-networking, but there was a previous PR for glib-networking (https://github.com/NixOS/nixpkgs/pull/160198) that added it. How do we know when these sort of libraries are needed?
