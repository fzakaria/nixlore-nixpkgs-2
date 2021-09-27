From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Mon, 27 Sep 2021 12:23:02 +0000
Message-ID: <136214.c927821708@nixpkgs.nixlore.dev>
In-Reply-To: <136214@nixpkgs.nixlore.dev>
References: <136214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136214#issuecomment-927821708
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the full output of `nix-env -iA nixos.awscli2` on an older version of the `unstable` channel: https://gist.github.com/cptMikky/fbea4287747057f4c10a1c9237d0a559

With the latest channel (`nixos-21.11pre318500.51bcdc4cdaa`) the build comes through successfully!
