From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sniffnet: replace libGL with vulkan-loader
Date: Mon, 20 Mar 2023 14:01:39 +0000
Message-ID: <222191.c1476289713@nixpkgs.nixlore.dev>
In-Reply-To: <222191@nixpkgs.nixlore.dev>
References: <222191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222191#issuecomment-1476289713
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that fixed it for me. Hope it doesn't break it for others :s 
I suppose this may need a service like wireshark to be able to capture:
![image](https://user-images.githubusercontent.com/886074/226363131-f5eaaf86-8398-4022-9765-a3973301d7bd.png)

Do you test it with sudo ?
