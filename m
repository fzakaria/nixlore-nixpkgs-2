From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awsebcli Missing service ID
Date: Sun, 05 Dec 2021 06:36:16 +0000
Message-ID: <99627.c986175621@nixpkgs.nixlore.dev>
In-Reply-To: <99627@nixpkgs.nixlore.dev>
References: <99627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99627#issuecomment-986175621
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you are using nix flakes you can install awsebcli using 
```
nix profile install github:kirillrdy/nixpkgs/awsebcli#awsebcli
```
