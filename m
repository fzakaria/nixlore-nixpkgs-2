From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cod: disable failing test
Date: Sun, 10 Jul 2022 03:05:05 +0000
Message-ID: <180908.c1179645354@nixpkgs.nixlore.dev>
In-Reply-To: <180908@nixpkgs.nixlore.dev>
References: <180908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180908#issuecomment-1179645354
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related to the error that makes it fail on darwin (and why it was marked broken):

    cod: error: "/private/tmp/nix-build-cod-0.1.0.drv-0/go/bin/cod daemonize" error: exit status 2

or is it a different one?
