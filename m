From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.11] python310Packages.tensorflow: mark insecure
Date: Wed, 05 Apr 2023 13:50:35 +0000
Message-ID: <224660.c1497522218@nixpkgs.nixlore.dev>
In-Reply-To: <224660@nixpkgs.nixlore.dev>
References: <224660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224660#issuecomment-1497522218
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While 2.10.x no longer receives security releases, applying the patches ourselves is a blessed approach https://github.com/tensorflow/tensorflow#patching-guidelines
