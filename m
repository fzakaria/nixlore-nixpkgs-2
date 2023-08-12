From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sat, 12 Aug 2023 02:14:52 +0000
Message-ID: <225513.c1675623590@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1675623590
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mayl -- I'll look in more detail later but have you tried it with `julia_18`? There's still an outstanding issue above with Julia 1.9 which I need to fix to push this over the finish line. Apologies for the delay.

EDIT: yeah at a brief glance your error looks like it's the same issue with 1.9
