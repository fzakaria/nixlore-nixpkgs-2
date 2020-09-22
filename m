From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of MSBuild inside the Mono6 package
Date: Tue, 22 Sep 2020 17:35:55 +0000
Message-ID: <95911.c696870527@nixpkgs.nixlore.dev>
In-Reply-To: <95911@nixpkgs.nixlore.dev>
References: <95911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95911#issuecomment-696870527
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericdallo  From what I understand (which is not much) the `msbuild` package is only meant to build `msbuilt` itself: https://github.com/mono/msbuild/releases. I tried to use that to develop .Net applications with Rider, but this didn't work.
