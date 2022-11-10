From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use HIP/ROCM with Blender on a 5600G
Date: Thu, 10 Nov 2022 13:21:22 +0000
Message-ID: <200467.c1310274525@nixpkgs.nixlore.dev>
In-Reply-To: <200467@nixpkgs.nixlore.dev>
References: <200467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200467#issuecomment-1310274525
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Captura de tela_2022-11-10_10-18-14](https://user-images.githubusercontent.com/15693688/201102071-daaf86d2-41bf-4e9e-9566-2bfbe9e78371.png)

IT'S WORKING, I CAN'T BELIEVE

blender-bin is working

@Flakebi gave me the insight I was looking for

The magic module, if anyone is interested: https://github.com/lucasew/nixcfg/blob/24bd0f2a3cbb8cd51e11a35ddf33019d968b104d/nodes/whiterun/rocm-gambiarra.nix#L1
