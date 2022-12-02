From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: kernel: enable DRM_HYPERV
Date: Fri, 02 Dec 2022 20:06:26 +0000
Message-ID: <203142.c1335787698@nixpkgs.nixlore.dev>
In-Reply-To: <203142@nixpkgs.nixlore.dev>
References: <203142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203142#issuecomment-1335787698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel almost never target staging. Probably because the kernel is important for many things and gets build early and the rebuild count is a bit higher than it would need to be.
