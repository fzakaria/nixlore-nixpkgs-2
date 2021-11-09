From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: init at 1.62.0
Date: Tue, 09 Nov 2021 06:49:05 +0000
Message-ID: <145012.c963862853@nixpkgs.nixlore.dev>
In-Reply-To: <145012@nixpkgs.nixlore.dev>
References: <145012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145012#issuecomment-963862853
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simplified the build process a bit and removed some unused dependencies, in addition to fixing @parcel/watcher on darwin -- this should be ready for a re-review.
