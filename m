From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Docker Desktop
Date: Tue, 02 Aug 2022 11:47:04 +0000
Message-ID: <165363.c1202379244@nixpkgs.nixlore.dev>
In-Reply-To: <165363@nixpkgs.nixlore.dev>
References: <165363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165363#issuecomment-1202379244
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened https://github.com/steinybot/nixpkgs/pull/1 to include the new Linux version of docker-desktop. Packaging efforts are still ongoing though, because it seems an upstream implementation detail doesn't allow specifying the runtime / working directory yet.
https://github.com/docker/desktop-linux/issues/53
