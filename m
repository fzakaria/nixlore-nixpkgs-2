From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] [20.09] Staging next
Date: Thu, 28 Jan 2021 17:34:36 +0000
Message-ID: <111020.c769252165@nixpkgs.nixlore.dev>
In-Reply-To: <111020@nixpkgs.nixlore.dev>
References: <111020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111020#issuecomment-769252165
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @blitz I don't think it's caused by the zfs update commit. Does it also happen on release-20.09?

No, there it's fine because the included ZFS version is still compatible with linuxPackages_latest (5.9.16).
