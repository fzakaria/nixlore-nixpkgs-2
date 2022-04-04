From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: Use an own systemd package
Date: Mon, 04 Apr 2022 17:20:04 +0000
Message-ID: <167206.c1087814685@nixpkgs.nixlore.dev>
In-Reply-To: <167206@nixpkgs.nixlore.dev>
References: <167206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167206#issuecomment-1087814685
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.  Not a very big problem as the package is confined to stage-1 and thus will never cause mass-rebuilds
