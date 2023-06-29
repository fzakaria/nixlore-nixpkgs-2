From: "ocelik94" <ocelik94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [vmware-guest] Graphical Issues in NixOS as VMware Guest Machine (mostly chromium and vscode)
Date: Thu, 29 Jun 2023 10:12:29 +0000
Message-ID: <239598.c1612780381@nixpkgs.nixlore.dev>
In-Reply-To: <239598@nixpkgs.nixlore.dev>
References: <239598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239598#issuecomment-1612780381
X-GitHub-Login: ocelik94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possibility is the version of xf86videovmware which nixos is using. In Arch it is 13.4.0 and nixos is uing 13.3.0

Also I am starting to face this issue with kernel 5_10. Up to 5_4 there are no issues
