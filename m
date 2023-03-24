From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_prusa-slicer_2.5.0_=E2=86=92_2.6.0_alpha_5?=
Date: Fri, 24 Mar 2023 19:21:24 +0000
Message-ID: <222937.c1483300344@nixpkgs.nixlore.dev>
In-Reply-To: <222937@nixpkgs.nixlore.dev>
References: <222937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222937#issuecomment-1483300344
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that you might wait until 2.6.0 is released, as it hopefully isn't too far away, but there are enough improvements that I wasn't willing to wait.

I've made a patched derivation that builds 2.6.0-alpha5, adding it here in case it's useful:
https://github.com/dmayle/nix-config/blob/main/packages/prusa-slicer-alpha.nix
