From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] KDE Frameworks 5.81
Date: Wed, 12 May 2021 11:55:51 +0000
Message-ID: <122032.c839711168@nixpkgs.nixlore.dev>
In-Reply-To: <122032@nixpkgs.nixlore.dev>
References: <122032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122032#issuecomment-839711168
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also removed `kdelibs4support` and `qtwebkit` from dependencies, as appropriate, because these packages are only for backwards-compatibility.
