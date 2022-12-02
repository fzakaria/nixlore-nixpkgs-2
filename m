From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remmina: closes connection after RDP login
Date: Fri, 02 Dec 2022 02:49:38 +0000
Message-ID: <203807.c1334696319@nixpkgs.nixlore.dev>
In-Reply-To: <203807@nixpkgs.nixlore.dev>
References: <203807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203807#issuecomment-1334696319
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related code is here: https://github.com/FreeRDP/FreeRDP/blob/2.9.0/libfreerdp/codec/h264_ffmpeg.c#L255
So I assume this is a error with vaapi? More specific for me is nvidia-vaapi.
