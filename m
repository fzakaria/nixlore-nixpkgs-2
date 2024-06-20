From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/intel: add opencl option
Date: Thu, 20 Jun 2024 16:47:28 +0000
Message-ID: <219657.r2130917678@nixpkgs.nixlore.dev>
In-Reply-To: <219657@nixpkgs.nixlore.dev>
References: <219657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219657#pullrequestreview-2130917678
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but this probably is too minimal to have its own module

I agree with https://github.com/NixOS/nixos-hardware/issues/992#issuecomment-2180265087 and I feel like small modules like this can be merged into a big and general intel module.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
