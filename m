From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openal-soft: 1.19.1 -> 1.21.1
Date: Mon, 06 Sep 2021 15:21:58 +0000
Message-ID: <126184.c913725247@nixpkgs.nixlore.dev>
In-Reply-To: <126184@nixpkgs.nixlore.dev>
References: <126184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126184#issuecomment-913725247
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this get a speed up? 1.19.1 lacks AL_SOFT_direct_channels_remix what means that e.g. tdesktop sound goes through 3D distortions.
