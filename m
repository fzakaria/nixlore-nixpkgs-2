From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: 1.1.0 -> 1.2.1
Date: Mon, 22 Jun 2020 07:06:38 +0000
Message-ID: <91236.r434652725@nixpkgs.nixlore.dev>
In-Reply-To: <91236@nixpkgs.nixlore.dev>
References: <91236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91236#pullrequestreview-434652725
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

Result of `nixpkgs-review pr 91236` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:
- blender

- openimagedenoise

Also checked the license of the weights, which asl20 as well:
https://github.com/OpenImageDenoise/oidn-weights/blob/master/LICENSE.txt

I noticed that openimagedenoise also has tests, @tilpner or @LeshaInc . If you feel like it, you could do another PR to enable tests.
