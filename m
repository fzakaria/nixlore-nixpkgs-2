From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wine-wayland: added derivation for building the experimental Wayland driver for Wine
Date: Fri, 14 Jan 2022 12:42:10 +0000
Message-ID: <153932.c1013085739@nixpkgs.nixlore.dev>
In-Reply-To: <153932@nixpkgs.nixlore.dev>
References: <153932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153932#issuecomment-1013085739
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I have managed to solve the aforementioned issue regarding `wineWow` builds. Please review this PR, as there may be some remaining issues with the way I went about making this derivation, it might not be the optimal way. Regardless, I will post the `nixpkgs-review` and test results as soon as they are finished (however, manually building and testing has been successful).
