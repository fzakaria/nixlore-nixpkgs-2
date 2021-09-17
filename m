From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Fri, 17 Sep 2021 11:12:02 +0000
Message-ID: <133807.c921712627@nixpkgs.nixlore.dev>
In-Reply-To: <133807@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#issuecomment-921712627
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... to now `toYAML` and `formats.yaml.generate` have different behaviour. Is that what we want, or should this change be ported to `toYAML` as well? :thinking: 

ping @roberth @Infinisil
