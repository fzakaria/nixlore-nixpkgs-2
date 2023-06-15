From: "LiquidZulu" <LiquidZulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing from 22.11 to 23.05 has broken libGL
Date: Thu, 15 Jun 2023 14:24:29 +0000
Message-ID: <237938.c1593169519@nixpkgs.nixlore.dev>
In-Reply-To: <237938@nixpkgs.nixlore.dev>
References: <237938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237938#issuecomment-1593169519
X-GitHub-Login: LiquidZulu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that would explain it. How do I go about doing this? I am using a flake for my system config and ripgrep shows only stateVersion as 22.11 (which by my understanding should not be changed).
![image](https://github.com/NixOS/nixpkgs/assets/34405159/6738f3fc-b68f-4860-9224-941aacfda075)
