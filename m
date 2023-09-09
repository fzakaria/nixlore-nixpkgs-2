From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No SoapySDR input in SDRangel
Date: Sat, 09 Sep 2023 20:07:49 +0000
Message-ID: <254052.c1712591281@nixpkgs.nixlore.dev>
In-Reply-To: <254052@nixpkgs.nixlore.dev>
References: <254052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254052#issuecomment-1712591281
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@suhr I have added optional(Not by default because it is unfree) sdrplay support in https://github.com/NixOS/nixpkgs/pull/254283, can you test that it works for you?

> I definitely want soapy since sdrangel does not support sdrplay without it.
