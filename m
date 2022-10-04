From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Tue, 04 Oct 2022 21:26:19 +0000
Message-ID: <194479.c1267595456@nixpkgs.nixlore.dev>
In-Reply-To: <194479@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#issuecomment-1267595456
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Is there a reason you chose to merge with the nixos-unstable branch rather than with master?
* qutebrowser targets a variety of platforms. Since widevine is only for x86-64, does the platform need to be restricted when widevine is enabled?
