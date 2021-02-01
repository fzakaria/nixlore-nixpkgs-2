From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-config: Enable RX 6000 Series AMDGPU
Date: Mon, 01 Feb 2021 03:13:24 +0000
Message-ID: <111177.c770534680@nixpkgs.nixlore.dev>
In-Reply-To: <111177@nixpkgs.nixlore.dev>
References: <111177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111177#issuecomment-770534680
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kimat With this patch, you should no longer need the `boot.kernelPatches` configuration, as that is the purpose of the patch :wink:

If that's not the case, let me know :+1: My current configuration no longer contains the patch configuration.
