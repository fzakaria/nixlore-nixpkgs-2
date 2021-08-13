From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.yaml does not generate the well known YAML although JSON is a subset of YAML
Date: Fri, 13 Aug 2021 19:25:33 +0000
Message-ID: <133802.c898674234@nixpkgs.nixlore.dev>
In-Reply-To: <133802@nixpkgs.nixlore.dev>
References: <133802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133802#issuecomment-898674234
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

YAML 1.2 is a strict superset of JSON, hence any valid JSON is valid YAML 1.2
