From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotify-server: 2.0.20 -> 2.0.21
Date: Thu, 07 Jan 2021 11:18:31 +0000
Message-ID: <108642.c756054851@nixpkgs.nixlore.dev>
In-Reply-To: <108642@nixpkgs.nixlore.dev>
References: <108642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108642#issuecomment-756054851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin for me with
```
sandbox-exec: pattern serialization length 130150 exceeds maximum (65535)
```
