From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: build doesn't include device-select and overlay layers
Date: Sat, 15 Oct 2022 04:16:09 +0000
Message-ID: <196086.c1279653077@nixpkgs.nixlore.dev>
In-Reply-To: <196086@nixpkgs.nixlore.dev>
References: <196086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196086#issuecomment-1279653077
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, got the overlay working too, needs that replace in explicit_layer.d too.

![image](https://user-images.githubusercontent.com/782440/195968290-a043324f-0fcd-4d49-81bf-90bd6d08c6d6.png)
