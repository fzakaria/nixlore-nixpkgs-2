From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 4.0-rc1 -> 4.0-stable
Date: Wed, 01 Mar 2023 18:35:01 +0000
Message-ID: <219029.c1450659772@nixpkgs.nixlore.dev>
In-Reply-To: <219029@nixpkgs.nixlore.dev>
References: <219029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219029#issuecomment-1450659772
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If #215829 is merged before this, the `GODOT_VERSION_STATUS` environment variable must be unset again for the 4.0 release. If this PR is merged before #215829, I'll rebase and fix the latter.
