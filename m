From: "theseer" <theseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.packages.phive: init at 0.15.0
Date: Sun, 13 Mar 2022 11:04:09 +0000
Message-ID: <163986.c1066077196@nixpkgs.nixlore.dev>
In-Reply-To: <163986@nixpkgs.nixlore.dev>
References: <163986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163986#issuecomment-1066077196
X-GitHub-Login: theseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping and thanks for considering to add Phive.

Phive, as all phar.io maintained packages, is using a BSD-3 license.  It seems to me that the (minor) differences in the head of the license file (naming the authors as well as having a copyright year) compared to the "official" BSD-3-License, Github is having issues detecting it. I'll add a ticket for that and see what needs changing so Github will understand it as BSD-3.
