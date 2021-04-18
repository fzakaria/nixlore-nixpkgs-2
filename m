From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asterisk: 13.38.0 -> 13.38.2, 16.15.0 -> 16.17.0, 17.9.0 -> 17.9.3, 18.1.0 -> 18.3.0
Date: Sun, 18 Apr 2021 12:49:52 +0000
Message-ID: <119789.c821986890@nixpkgs.nixlore.dev>
In-Reply-To: <119789@nixpkgs.nixlore.dev>
References: <119789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119789#issuecomment-821986890
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the build of `asterisk-module-sccp`. I have no clue what asterisk nor this module do. Bumping the module to latest 4.3.3 didn't fix the problem for me. Any idea how to proceed here?
