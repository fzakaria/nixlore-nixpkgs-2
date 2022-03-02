From: "kf5grd" <kf5grd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: add Apple Intel support
Date: Wed, 02 Mar 2022 14:51:12 +0000
Message-ID: <160531.c1057014933@nixpkgs.nixlore.dev>
In-Reply-To: <160531@nixpkgs.nixlore.dev>
References: <160531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160531#issuecomment-1057014933
X-GitHub-Login: kf5grd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to me like it'd just be better overall if we were building the ui here instead of unpacking a pre-built ui. i started trying to do that with this package at one point, but i might not be familiar enough with building react/electron apps. i don't remember the issues i ran into but i haven't succeeded at getting it to build yet.
