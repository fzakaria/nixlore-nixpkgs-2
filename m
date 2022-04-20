From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: 11.5 -> 11.6 and gcc11
Date: Wed, 20 Apr 2022 22:42:17 +0000
Message-ID: <169484.c1104525972@nixpkgs.nixlore.dev>
In-Reply-To: <169484@nixpkgs.nixlore.dev>
References: <169484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169484#issuecomment-1104525972
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so this at least unbreaks `blender` and `librealsense`, and I've built `pytorch` and `cupy` before the `nccl` update - this should be safe, I guess

(want this merged before 3AM UTC because this is when hercules will rebuild master again)
