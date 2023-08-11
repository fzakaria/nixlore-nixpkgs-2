From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Fri, 11 Aug 2023 17:50:27 +0000
Message-ID: <206495.c1675161816@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1675161816
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just testing it with bambu lab X1 carbon. I was able to easily detect the printer, setup filament, slice and print the file. I encountered the segfault while trying to open camera though.

After updating package to `v01.07.01.62` there's no segfault, although it shows only the first frame of the stream.
