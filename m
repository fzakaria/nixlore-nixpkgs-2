From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: ffmpeg with --enable-libsmbclient breaks libusbmuxd
Date: Mon, 13 Mar 2023 10:31:31 +0000
Message-ID: <220837.c1465886089@nixpkgs.nixlore.dev>
In-Reply-To: <220837@nixpkgs.nixlore.dev>
References: <220837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220837#issuecomment-1465886089
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct fix is to enable AV1 in `ffmpeg`.
