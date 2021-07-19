From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/agetty: allow overriding the login program
Date: Mon, 19 Jul 2021 21:22:33 +0000
Message-ID: <94698.c882869855@nixpkgs.nixlore.dev>
In-Reply-To: <94698@nixpkgs.nixlore.dev>
References: <94698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94698#issuecomment-882869855
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer in the absence of comments for almost a year, since you reviewed this, mind merging this PR?

Note that since I wrote this PR "loginOptions" got independently added to the agetty module, so this PR now is only the very simple loginProgram addition.
