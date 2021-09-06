From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.PkgConfig: fix cross compilation
Date: Mon, 06 Sep 2021 11:04:20 +0000
Message-ID: <136700.r747103641@nixpkgs.nixlore.dev>
In-Reply-To: <136700@nixpkgs.nixlore.dev>
References: <136700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136700#pullrequestreview-747103641
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Thx for fixing :+1:

Result of `nixpkgs-review pr 136700` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- tests.nixos-functions.nixosTest-test
- tests.trivial

  61 packages built:

- adms
- biber
- bluespec
- cinnamon.cinnamon-screensaver
- cinnamon.iso-flags-png-320x420
- cinnamon.iso-flags-svg
- dwarf-fortress-packages.dwarf-fortress-full
- get_iplayer
- hydra-unstable
- iso-flags
- manim
- perl532Packages.AlienBaseModuleBuild
- perl532Packages.AlienBuild
- perl532Packages.AlienGMP
- perl532Packages.AlienLibGumbo
- perl532Packages.AlienLibxml2
- perl532Packages.Alienm4
- perl532Packages.Alienpatch
- perl532Packages.AnyEventRabbitMQ
- perl532Packages.AuthenKrb5
- perl532Packages.AuthenKrb5Admin
- perl532Packages.HTMLGumbo
- perl532Packages.LaTeXML
- perl532Packages.MathGMP
- perl532Packages.NetAMQP
- perl532Packages.NetAmazonS3
- perl532Packages.NetSSHPerl
- perl532Packages.PkgConfig
- perl532Packages.TestXPath
- perl532Packages.XMLLibXML
- perl532Packages.XMLLibXMLSimple
- perl532Packages.XMLLibXSLT
- perl534Packages.AlienBaseModuleBuild
- perl534Packages.AlienBuild
- perl534Packages.AlienGMP
- perl534Packages.AlienLibGumbo
- perl534Packages.AlienLibxml2
- perl534Packages.Alienm4
- perl534Packages.Alienpatch
- perl534Packages.AnyEventRabbitMQ
- perl534Packages.AuthenKrb5
- perl534Packages.AuthenKrb5Admin
- perl534Packages.HTMLGumbo
- perl534Packages.LaTeXML
- perl534Packages.MathGMP
- perl534Packages.NetAMQP
- perl534Packages.NetAmazonS3
- perl534Packages.NetSSHPerl
- perl534Packages.PkgConfig
- perl534Packages.TestXPath
- perl534Packages.XMLLibXML
- perl534Packages.XMLLibXMLSimple
- perl534Packages.XMLLibXSLT
- qucs
- qucs-s
- rt
- sympa
- tectonic
- texlive.combined.scheme-full
- yarssr
- yosys-bluespec

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
