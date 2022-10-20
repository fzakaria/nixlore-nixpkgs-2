From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: fix IPA module signatures
Date: Thu, 20 Oct 2022 00:35:23 +0000
Message-ID: <191595.c1284739602@nixpkgs.nixlore.dev>
In-Reply-To: <191595@nixpkgs.nixlore.dev>
References: <191595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191595#issuecomment-1284739602
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please retarget to staging since this triggers a rebuild of pipewire, which in turn triggers quite a bunch of rebuilds.
