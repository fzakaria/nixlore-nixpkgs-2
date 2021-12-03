From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Fri, 03 Dec 2021 11:10:56 +0000
Message-ID: <148344.c985432142@nixpkgs.nixlore.dev>
In-Reply-To: <148344@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#issuecomment-985432142
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to figure this out! Selecting a window indeed works in OBS and Firefox.

However the picture it ends up with is grayscale for some reason? And depending on the size it is distorted, and eventually crashes both of the aforementioned applications. Resizing the captured window also makes the shared image immediately go bonkers in weird ways (captured stream only updates partially, but somehow it also updates parts of the area that no longer are part of the window?).
