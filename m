From: "aquarial" <aquarial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift-plasma-applet: add patch for compatibility with redshift 1.12 update
Date: Thu, 10 Jun 2021 07:10:43 +0000
Message-ID: <101471.c858373510@nixpkgs.nixlore.dev>
In-Reply-To: <101471@nixpkgs.nixlore.dev>
References: <101471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101471#issuecomment-858373510
X-GitHub-Login: aquarial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed this is still an issue after running `sudo nix-channel --update   &&   sudo nixos rebuild --switch`

Rebased the pullrequest onto master. Still no upstream src version release so still have to inline the patch.
