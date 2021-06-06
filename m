From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysma: 0.4.3 -> 0.5.0
Date: Sun, 06 Jun 2021 20:36:11 +0000
Message-ID: <125941.c855459073@nixpkgs.nixlore.dev>
In-Reply-To: <125941@nixpkgs.nixlore.dev>
References: <125941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125941#issuecomment-855459073
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`homeassistant` tests fail on nixos x86_64:

```
AttributeError: module 'pysma' has no attribute 'Sensor'
```
