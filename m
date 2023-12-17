From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Sun, 17 Dec 2023 09:16:07 +0000
Message-ID: <241989.c1859082433@nixpkgs.nixlore.dev>
In-Reply-To: <241989@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#issuecomment-1859082433
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The licensing of vst2 is indeed tricky, we already discussed it here https://github.com/NixOS/nixpkgs/issues/145607 and ended up creating two versions of bespokesynth, one compiled without the vst2 and one with that is not prebuilt by hydra.
