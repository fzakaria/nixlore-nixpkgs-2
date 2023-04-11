From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 54 -> 55
Date: Tue, 11 Apr 2023 10:40:13 +0000
Message-ID: <225571.c1503090613@nixpkgs.nixlore.dev>
In-Reply-To: <225571@nixpkgs.nixlore.dev>
References: <225571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225571#issuecomment-1503090613
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know it's not related to this change, but can you please move the `postPatch` phase up to after the `patch` phase in a second commit?

Apart from that change looks good, please confirm on which GNOME version(s) you tested it.
