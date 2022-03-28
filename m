From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python39Packages.flit: 3.6.0 -> 3.7.1
Date: Mon, 28 Mar 2022 12:20:04 +0000
Message-ID: <165998.r923056751@nixpkgs.nixlore.dev>
In-Reply-To: <165998@nixpkgs.nixlore.dev>
References: <165998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165998#pullrequestreview-923056751
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In flit-core, version and format need to be inherited from flit as well.

Other than that, I think this is good. I highly doubt there are regressions when updating flit-core; as a build system that would be very problematic.
