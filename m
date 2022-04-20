From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-tools: enable support for Darwin
Date: Wed, 20 Apr 2022 12:23:02 +0000
Message-ID: <169379.c1103869879@nixpkgs.nixlore.dev>
In-Reply-To: <169379@nixpkgs.nixlore.dev>
References: <169379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169379#issuecomment-1103869879
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is Xcode not installed? Unfortunately, due to the old SDK on x86_64-darwin, MoltenVK requires Xcode to build.
