From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: init 3.0.0
Date: Tue, 05 Jan 2021 23:56:28 +0000
Message-ID: <107933.rc552270360@nixpkgs.nixlore.dev>
In-Reply-To: <107933.rc549932685@nixpkgs.nixlore.dev>
References: <107933@nixpkgs.nixlore.dev> <107933.rc549932685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107933#discussion_r552270360
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10836,7 +10836,8 @@ in
>    })
>      ruby_2_5

Since we know it's EOL'd before the next release, it can be done ASAP for unstable. Though I suggest in another PR.
