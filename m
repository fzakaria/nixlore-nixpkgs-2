From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: Make /tmp on ramdisk usable again
Date: Wed, 13 Jan 2021 19:01:00 +0000
Message-ID: <107497.c759652971@nixpkgs.nixlore.dev>
In-Reply-To: <107497@nixpkgs.nixlore.dev>
References: <107497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107497#issuecomment-759652971
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am really sorry for the problems. My testing was based on 20.09 (which does include `systemd.additionalUpstreamSystemUnits`) so I missed that detail. @ajs124 has a promising fix in #108881 however.
