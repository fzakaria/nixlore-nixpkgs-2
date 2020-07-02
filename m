From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cargoBuildFlags
Date: Thu, 02 Jul 2020 01:44:00 +0000
Message-ID: <91689.c652730501@nixpkgs.nixlore.dev>
In-Reply-To: <91689@nixpkgs.nixlore.dev>
References: <91689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91689#issuecomment-652730501
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~What do you think about merging this to master with the `rustc` version bump so this is fixed quickly and the number of rebuilds are more worthwhile? Hydra seems to be quiet at the moment.~~ `rustc` version bump is now in `staging-next`.
