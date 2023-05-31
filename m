From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 15.11.6 -> 16.0.1
Date: Wed, 31 May 2023 15:29:02 +0000
Message-ID: <233904.c1570453039@nixpkgs.nixlore.dev>
In-Reply-To: <233904@nixpkgs.nixlore.dev>
References: <233904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233904#issuecomment-1570453039
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a package option to `services.dockerRegistry` in [dfa3775](https://github.com/NixOS/nixpkgs/pull/233904/commits/dfa37752da945916de77bdaecc07220c6db91772) and adapted the gitlab module. Looks much cleaner now.
