From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client 3.0.3 crashes
Date: Fri, 13 Nov 2020 14:03:33 +0000
Message-ID: <103680.c726781930@nixpkgs.nixlore.dev>
In-Reply-To: <103680@nixpkgs.nixlore.dev>
References: <103680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103680#issuecomment-726781930
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion Unfortunately I'm not familiar with `home-manager`, but let's try and figure this out.

* Can you find out the exact channel version of the last configuration before the crash?
* Is it normal that you have `nixpkgs-21.03pre` and `nixos-19.03` channels enabled at the same time?
