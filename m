From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradience: init at 0.4.1
Date: Fri, 11 Nov 2022 03:09:45 +0000
Message-ID: <189542.c1311175446@nixpkgs.nixlore.dev>
In-Reply-To: <189542@nixpkgs.nixlore.dev>
References: <189542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189542#issuecomment-1311175446
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, setting the icon theme in home manager to Adwaita fixed this. Odd it doesn't use it by default with the icons installed, even when I didn't have one set.

The other missing images were in the first time startup popup, which I haven't been able to make reappear. Most of those were missing.
