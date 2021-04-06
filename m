From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: High resolution scroll does not work for MX Master 3
Date: Tue, 06 Apr 2021 09:01:47 +0000
Message-ID: <118649.c813956950@nixpkgs.nixlore.dev>
In-Reply-To: <118649@nixpkgs.nixlore.dev>
References: <118649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118649#issuecomment-813956950
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it requires some extra patches for the userspace: https://gitlab.freedesktop.org/wayland/wayland/-/merge_requests/72.
