From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: 4.2.3 -> 4.3
Date: Tue, 16 Jun 2020 09:41:32 +0000
Message-ID: <90541.r431334349@nixpkgs.nixlore.dev>
In-Reply-To: <90541@nixpkgs.nixlore.dev>
References: <90541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90541#pullrequestreview-431334349
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't test anything but the diff LGTM and `prefer-libdav1d-over-libaom.patch` is indeed not required anymore as this is already the new default in FFmpeg 4.3.

Reviewed-by: primeos <primeos@users.noreply.github.com>
