From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: use pam_faillock instead of pam_tally
Date: Sun, 03 Jan 2021 15:12:48 +0000
Message-ID: <108325.c753631848@nixpkgs.nixlore.dev>
In-Reply-To: <108325@nixpkgs.nixlore.dev>
References: <108325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108325#issuecomment-753631848
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, we currently don't have some that test the pam_{tally,faillock} functionality.
