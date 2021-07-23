From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: Fix numpy==1.20 support
Date: Fri, 23 Jul 2021 00:54:25 +0000
Message-ID: <130022.c885331426@nixpkgs.nixlore.dev>
In-Reply-To: <130022@nixpkgs.nixlore.dev>
References: <130022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130022#issuecomment-885331426
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle Okay - nice! Does that means we should close this pull request? (Once we verify that Tensorflow in nixpkgs is working)

I guess an alternative would be to modify this PR to bump the Tensorflow version instead of patching it with the fix.
