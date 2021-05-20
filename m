From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimalIso: remove ruby2.7
Date: Thu, 20 May 2021 20:55:41 +0000
Message-ID: <123502.c845470713@nixpkgs.nixlore.dev>
In-Reply-To: <123502@nixpkgs.nixlore.dev>
References: <123502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123502#issuecomment-845470713
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the ruby dependency for a minimal ISO is still the way forward, #123748 just tries to address the build-reproducibility in the ruby ecosystem. 
That's two separate problems imho.
