From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.6.8 -> 0.7.4
Date: Sun, 01 Nov 2020 02:27:19 +0000
Message-ID: <101873.c720016674@nixpkgs.nixlore.dev>
In-Reply-To: <101873@nixpkgs.nixlore.dev>
References: <101873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101873#issuecomment-720016674
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other hand, using `clangStdenv` on NixOS, it fails during tests:
```
Running general commandline tests...
 - abiencoderv2_no_warning/
Incorrect exit code. Expected 0 but got 1.
Commandline tests FAILED
```
