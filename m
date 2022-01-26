From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 26 Jan 2022 21:10:43 +0000
Message-ID: <141883.rc793050657@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc793003149@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc793003149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r793050657
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvg/default.nix b/pkgs/development/libraries/openvg/default.nix
> @@ -0,0 +1,113 @@
> +# TODO add amanithvg

done, but not pushed to github

openvg is currently broken in qt
https://bugreports.qt.io/browse/QTBUG-98040
