From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: disable LTO by default due to segfaults with wayland
Date: Fri, 23 Oct 2020 01:09:00 +0000
Message-ID: <101434.c714845246@nixpkgs.nixlore.dev>
In-Reply-To: <101434@nixpkgs.nixlore.dev>
References: <101434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101434#issuecomment-714845246
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did dig a bit more and it seems like Fedora also started disabling LTO with the release of Firefox82 https://src.fedoraproject.org/rpms/firefox/c/65fabb34c1267a295007bc97b53cedc5a79e4154?branch=master
