From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Thu, 27 Jul 2023 20:14:55 +0000
Message-ID: <244159.c1654499847@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1654499847
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For compose please see and test #245782.

Note the issue also likely exist for buildx, the corresponding upstream PR is https://github.com/docker/buildx/pull/1953
Feel free to take a look, I will not have time to deal with it before this week end.
