From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lens: init at 3.6.7
Date: Thu, 22 Oct 2020 12:46:52 +0000
Message-ID: <101325.c714469558@nixpkgs.nixlore.dev>
In-Reply-To: <101325@nixpkgs.nixlore.dev>
References: <101325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101325#issuecomment-714469558
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removed one whitespace character to hopefully fix the `Checking EditorConfig` error:
```
pkgs/applications/networking/cluster/lens/default.nix:
	24: Trailing whitespace
```
