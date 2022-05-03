From: "sgillespie" <sgillespie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vulkan: 1.2.198.0 -> 1.3.211.0
Date: Tue, 03 May 2022 01:34:29 +0000
Message-ID: <170366.c1115529017@nixpkgs.nixlore.dev>
In-Reply-To: <170366@nixpkgs.nixlore.dev>
References: <170366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170366#issuecomment-1115529017
X-GitHub-Login: sgillespie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this got merged wlroots is not building for me. It complains about not being able to find "vulkan/vulkan.h"

I got this initially after merging as well, but I can now build against master following #170748. Still broken for you?
