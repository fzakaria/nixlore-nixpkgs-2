From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Sat, 25 Sep 2021 12:23:37 +0000
Message-ID: <134618.c927113698@nixpkgs.nixlore.dev>
In-Reply-To: <134618@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#issuecomment-927113698
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test derivations of this branch differ slightly depending on the path of the nixpkgs used for evaluation.
This was fixed in 9ce8df127d6d0b21ec3fc3864625677bb2fa73f6 which can be pulled in via a rebase to master.
