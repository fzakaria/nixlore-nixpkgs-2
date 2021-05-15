From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 4.3.2 -> 4.4
Date: Sat, 15 May 2021 05:53:44 +0000
Message-ID: <118990.c841606191@nixpkgs.nixlore.dev>
In-Reply-To: <118990@nixpkgs.nixlore.dev>
References: <118990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118990#issuecomment-841606191
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall, perhaps it would be better to keep NixOS 21.05 default on ffmpeg 4.3.x?  I see also mplayer regressing: https://hydra.nixos.org/build/142702864

/cc @NixOS/nixos-release-managers #122068  (ffmpeg doesn't cause _that_ huge rebuild)
