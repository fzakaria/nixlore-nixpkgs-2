From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No SoapySDR input in SDRangel
Date: Fri, 08 Sep 2023 23:48:40 +0000
Message-ID: <254052.c1712342794@nixpkgs.nixlore.dev>
In-Reply-To: <254052@nixpkgs.nixlore.dev>
References: <254052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254052#issuecomment-1712342794
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, i'm not sure you'd want soapy to be within sdrangel's derivation, not everyone need or want soapy installed.
or is that a regression, because a few years ago i used soapy on sdrangel with my limesdr.
