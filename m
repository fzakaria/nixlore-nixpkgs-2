From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitmux: inti at 0.7.10
Date: Thu, 08 Sep 2022 06:52:58 +0000
Message-ID: <154304.c1240299958@nixpkgs.nixlore.dev>
In-Reply-To: <154304@nixpkgs.nixlore.dev>
References: <154304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154304#issuecomment-1240299958
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to build for me
> 
> ```
> error: Function called without required argument "testVersion" at /home/onny/.cache/nixpkgs-review/pr-154304/nixpkgs/pkgs/applications/misc/gitmux/default.nix:1
> ```

Is there a change in ``callPackage`` in relation to ``testVersion``? Anyone know?
