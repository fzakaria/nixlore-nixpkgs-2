From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Wed, 16 Nov 2022 12:21:38 +0000
Message-ID: <201027.c1316928850@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1316928850
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > By downloading the Flutter SDK, you agree to the Google Terms of Service.
> 
> Something has to be marked as unfree.

The licensing is a little confusing. The repository includes a [BSD 3-Clause license](https://github.com/flutter/flutter/blob/master/LICENSE), and the [ToS that I believe the tool refers to](https://docs.flutter.dev/tos) simply applies a very lenient trademark to the Flutter branding. Does that really mean the package must be marked as unfree?
