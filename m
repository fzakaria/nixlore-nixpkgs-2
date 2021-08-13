From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.yaml does not generate the well known YAML although JSON is a subset of YAML
Date: Fri, 13 Aug 2021 20:08:20 +0000
Message-ID: <133802.c898694609@nixpkgs.nixlore.dev>
In-Reply-To: <133802@nixpkgs.nixlore.dev>
References: <133802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133802#issuecomment-898694609
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you mean https://github.com/federico-terzi/espanso it should work because it uses https://github.com/federico-terzi/espanso/search?q=yaml https://github.com/dtolnay/serde-yaml which uses https://github.com/chyh1990/yaml-rust which claims to support YAML 1.2.

Is there an error message that indicates this is not the case or may there be an other issue?
