From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: giph: does not work with default ffmpeg
Date: Sun, 13 Dec 2026 10:48:43 +0000
Message-ID: <241333.c7670829736@nixpkgs.nixlore.dev>
In-Reply-To: <241333@nixpkgs.nixlore.dev>
References: <241333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241333#issuecomment-7670829736
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in https://github.com/NixOS/nixpkgs/pull/536274
The package now uses `ffmpeg-full` directly.
