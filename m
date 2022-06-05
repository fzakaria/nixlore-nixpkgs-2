From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-scrobbler: 0.4.95 -> 0.5.0
Date: Sun, 05 Jun 2022 16:32:58 +0000
Message-ID: <174228.c1146844248@nixpkgs.nixlore.dev>
In-Reply-To: <174228@nixpkgs.nixlore.dev>
References: <174228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174228#issuecomment-1146844248
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchfromgithub does not download .git so there is no version information anyway:
```
mpris-scrobbler --help
MPRIS scrobbler daemon, version (unknown)
```
