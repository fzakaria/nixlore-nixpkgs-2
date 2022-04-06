From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: update all packages
Date: Wed, 06 Apr 2022 13:13:14 +0000
Message-ID: <167375.r933471405@nixpkgs.nixlore.dev>
In-Reply-To: <167375@nixpkgs.nixlore.dev>
References: <167375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167375#pullrequestreview-933471405
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Aliases aren't necessary (or standard) when removing only specific versions (see also linuxPackages). It's quite clear to anyone getting the error what the resolution for a missing asterisk_13 would be.

Reviewed-by: yorickvP <yorickvP@users.noreply.github.com>
