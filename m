From: "stakira" <stakira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OpenUtau
Date: Tue, 12 Sep 2023 02:26:31 +0000
Message-ID: <236003.c1714869709@nixpkgs.nixlore.dev>
In-Reply-To: <236003@nixpkgs.nixlore.dev>
References: <236003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236003#issuecomment-1714869709
X-GitHub-Login: stakira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now it will not be cached by Hydra, no, since the resampler does not seem to have a license (or source code) and so is not necessarily legally distributable, as far as I could tell
> 
> If you can find evidence otherwise, though, I can update the license or I can get creative in allowing it to be cached without the resampler and then symlink it in a new derivation or something

Thanks for adding OpenUtau to NixOS. Would the below statement be enough for redistribution?
https://github.com/stakira/OpenUtau/commit/8b1d8b33557865a87c48e1586b361ea8c287b634
