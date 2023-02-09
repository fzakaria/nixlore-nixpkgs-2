From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: 8.7.0
Date: Thu, 09 Feb 2023 20:39:52 +0000
Message-ID: <215226.c1424793980@nixpkgs.nixlore.dev>
In-Reply-To: <215226@nixpkgs.nixlore.dev>
References: <215226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215226#issuecomment-1424793980
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With these unfree packages, is there any harm in providing multiple releases given that Hydra won’t cache them?

For example, if we wanted to provide all of the 8.x series for CUDNN, would that be problematic?

I would think just having them available would be helpful because it allows users to avoid having to vendor a specific release.
