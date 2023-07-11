From: "tenaf0" <tenaf0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: 15.0.1 -> 20.0.0, enable javaFX and webkit
Date: Tue, 11 Jul 2023 07:21:05 +0000
Message-ID: <239254.c1630285442@nixpkgs.nixlore.dev>
In-Reply-To: <239254@nixpkgs.nixlore.dev>
References: <239254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239254#issuecomment-1630285442
X-GitHub-Login: tenaf0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meanwhile openjdk20 has become packaged and merged -- I have tested @wirew0rm 's version and it seems to work fine as is. If there is interest I can help bump it to version 20.

Even if the darwin packages doesn't build, I would be happy to have it included, as the current version doesn't work at all, on any platform.
