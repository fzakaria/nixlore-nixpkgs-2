From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: substituteStream: deprecate `--replace` in favor of `--replace-{fail,warn,quiet}`
Date: Wed, 28 Feb 2024 11:31:32 +0000
Message-ID: <260776.c1968788554@nixpkgs.nixlore.dev>
In-Reply-To: <260776@nixpkgs.nixlore.dev>
References: <260776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260776#issuecomment-1968788554
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
substituteStream(): ERROR: Invalid command line argument: --replace-fail
```
Any chance this would be backported to 23.11?
