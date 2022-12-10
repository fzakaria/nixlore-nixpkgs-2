From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: add xdg-utils build dependency
Date: Sat, 10 Dec 2022 21:52:30 +0000
Message-ID: <205543.c1345391812@nixpkgs.nixlore.dev>
In-Reply-To: <205543@nixpkgs.nixlore.dev>
References: <205543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205543#issuecomment-1345391812
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know how this functionality integrates with the use of openconnect as a CLI client? If it tries to open a browser in that case, it might be advisable to turn off this functionality for the openconnect NixOS module.
