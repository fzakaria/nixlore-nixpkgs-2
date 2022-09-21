From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.python3.pkgs.watchdog: fix build
Date: Wed, 21 Sep 2022 12:53:49 +0000
Message-ID: <192227.c1253669447@nixpkgs.nixlore.dev>
In-Reply-To: <192227@nixpkgs.nixlore.dev>
References: <192227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192227#issuecomment-1253669447
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm running `pkgsMusl.python3.pkgs.watchdog`:

1. Fails at master
  ![image](https://user-images.githubusercontent.com/5861043/191508760-90b9dd1a-949d-4ffd-8389-8e83b589d331.png)

2. Builds fine with this PR.
