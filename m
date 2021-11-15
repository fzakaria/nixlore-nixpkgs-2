From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Mon, 15 Nov 2021 07:15:24 +0000
Message-ID: <144708.c968600600@nixpkgs.nixlore.dev>
In-Reply-To: <144708@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#issuecomment-968600600
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed some new changes to address licence issues https://github.com/NixOS/nixpkgs/issues/145607 . There are now two packages, `bespokesynth` that does not include VST2 anymore for legal reasons, and `bespokesynth-with-vst2` that enables VST2.
