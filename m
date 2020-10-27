From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maxima: 5.42.2 -> 5.44.0
Date: Tue, 27 Oct 2020 23:27:35 +0000
Message-ID: <101876.c717600122@nixpkgs.nixlore.dev>
In-Reply-To: <101876@nixpkgs.nixlore.dev>
References: <101876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101876#issuecomment-717600122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run on darwin:

Result of `nixpkgs-review pr 101876` [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- maxima-ecl

  1 package built:

- maxima
```
https://github.com/NixOS/nixpkgs/pull/101876
1 package marked as broken and skipped:
maxima-ecl
```
This is because ecl is marked broken on darwin.
