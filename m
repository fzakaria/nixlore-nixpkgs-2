From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: black screen after resume from suspend
Date: Sat, 17 Jun 2023 14:19:31 +0000
Message-ID: <223690.c1595772659@nixpkgs.nixlore.dev>
In-Reply-To: <223690@nixpkgs.nixlore.dev>
References: <223690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223690#issuecomment-1595772659
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the issue again today on NixOS 22.11.4479.d4a9ff82fc1 with Linux 6.3.5 and created a bugreport upstream: https://gitlab.freedesktop.org/drm/amd/-/issues/2635
