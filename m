From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 0.8.29 -> 0.8.30
Date: Sat, 10 Apr 2021 22:16:50 +0000
Message-ID: <118901.c817209567@nixpkgs.nixlore.dev>
In-Reply-To: <118901@nixpkgs.nixlore.dev>
References: <118901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118901#issuecomment-817209567
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andresilva does a rust version bump break (all) pre-existing `buildRustPackage` packages? Or just this one?

Cause if I understand the timeline correctly, the rust bump came after my bump, so it seems it would have broken this package regardless of my bump.
