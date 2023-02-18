From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hologram: 1.2.1 -> 1.3
Date: Sat, 18 Feb 2023 19:17:50 +0000
Message-ID: <216741.c1435744292@nixpkgs.nixlore.dev>
In-Reply-To: <216741@nixpkgs.nixlore.dev>
References: <216741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216741#issuecomment-1435744292
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note for the next version bump:
`hologram --version` reports `Unknown - Not built using standard process`. Other go packages in nixpkgs set a specific ldflag for the version, maybe you could do the same.
`
