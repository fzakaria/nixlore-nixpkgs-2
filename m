From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: recurse into zeroadPackages to make sure hydra builds zeroad-unwrapped
Date: Tue, 10 Aug 2021 14:07:08 +0000
Message-ID: <133379.c896059207@nixpkgs.nixlore.dev>
In-Reply-To: <133379@nixpkgs.nixlore.dev>
References: <133379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133379#issuecomment-896059207
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry for my incomplete advice; the explicit `dontRecurseIntoAttrs` confused me about what's the default behavior in here.
