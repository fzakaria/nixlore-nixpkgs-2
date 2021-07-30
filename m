From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn cannot find Microsoft.Common.props
Date: Fri, 30 Jul 2021 13:20:06 +0000
Message-ID: <126477.c889888879@nixpkgs.nixlore.dev>
In-Reply-To: <126477@nixpkgs.nixlore.dev>
References: <126477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126477#issuecomment-889888879
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried upgrading mono to 6.13 nightly, but it doesn't have .net 5 assemblies in `lib/mono/xbuild-frameworks`.
