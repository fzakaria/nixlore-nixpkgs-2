From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test: colour machine names
Date: Sun, 30 Aug 2020 23:20:43 +0000
Message-ID: <96152.c683483996@nixpkgs.nixlore.dev>
In-Reply-To: <96152@nixpkgs.nixlore.dev>
References: <96152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96152#issuecomment-683483996
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This had to be reverted (#96703) due to conflicts with the revert of #96254, which had broken several tests (#96699). I assume this should be resubmitted when that’s sorted out.
