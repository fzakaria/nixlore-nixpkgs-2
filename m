From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert systemd-coredump and polkit static GIDs
Date: Sun, 26 Feb 2023 17:02:57 +0000
Message-ID: <218365.c1445409813@nixpkgs.nixlore.dev>
In-Reply-To: <218365@nixpkgs.nixlore.dev>
References: <218365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218365#issuecomment-1445409813
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small advantage of static identifiers is that when you transfer files to another system, do not need to change their permissions.
