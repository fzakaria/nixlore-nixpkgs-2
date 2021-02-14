From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] taskwarrior: 2.5.2 -> 2.5.3
Date: Sun, 14 Feb 2021 00:03:22 +0000
Message-ID: <113056.c778696283@nixpkgs.nixlore.dev>
In-Reply-To: <113056@nixpkgs.nixlore.dev>
References: <113056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113056#issuecomment-778696283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the test fails because the program behind ``/usr/bin/env`` in run_all script is not available.
