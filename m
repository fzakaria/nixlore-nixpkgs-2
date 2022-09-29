From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Thu, 29 Sep 2022 17:03:34 +0000
Message-ID: <188322.c1262558304@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1262558304
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind testing if the script works on there? I'd guess it does not if launching `mach_loader` immediately SIGKILLs, since that's exactly what the script does. 

Just to make sure, are you launching it with root?
