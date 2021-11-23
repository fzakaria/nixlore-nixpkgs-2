From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PYBITMESSAGE not installing on NIXOS 21.05
Date: Tue, 23 Nov 2021 08:34:11 +0000
Message-ID: <147100.c976270997@nixpkgs.nixlore.dev>
In-Reply-To: <147100@nixpkgs.nixlore.dev>
References: <147100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147100#issuecomment-976270997
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BitMessage is not compatible with Python 3 and since Python 2.7 is unsupported for almost 2 years (since January 2020) we will have to wait until the upstream releases new version that fixes that.
