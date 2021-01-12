From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3, i3-gaps: 4.18.3 -> 4.19
Date: Tue, 12 Jan 2021 14:55:10 +0000
Message-ID: <109106.c758709734@nixpkgs.nixlore.dev>
In-Reply-To: <109106@nixpkgs.nixlore.dev>
References: <109106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109106#issuecomment-758709734
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current i3-gaps just overrides the i3 package, we may want to keep a `i3_4_18` package so that i3 is able to build.

related: https://github.com/Airblader/i3/issues/381
