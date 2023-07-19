From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: 0.6.0 -> 0.11.0
Date: Wed, 19 Jul 2023 06:53:25 +0000
Message-ID: <244122.c1641518328@nixpkgs.nixlore.dev>
In-Reply-To: <244122@nixpkgs.nixlore.dev>
References: <244122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244122#issuecomment-1641518328
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin CI is failing:
```
ld: symbol(s) not found for architecture x86_64
```
I don't know really why it happens.
