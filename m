From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support onewire component
Date: Sun, 13 Feb 2022 22:00:51 +0000
Message-ID: <159906.c1038449277@nixpkgs.nixlore.dev>
In-Reply-To: <159906@nixpkgs.nixlore.dev>
References: <159906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159906#issuecomment-1038449277
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you trying the python310 version? Because I can't get it to pass the tests, tried on multiple machines.

@ofBorg build python310Packages.pi1wire
