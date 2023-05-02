From: "dtzitzon" <dtzitzon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: symlinks for kubectl crictl & ctr
Date: Tue, 02 May 2023 19:06:00 +0000
Message-ID: <228581.c1532003304@nixpkgs.nixlore.dev>
In-Reply-To: <228581@nixpkgs.nixlore.dev>
References: <228581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228581#issuecomment-1532003304
X-GitHub-Login: dtzitzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the thoughtful response - agreed on preferring non-k3s installations of `kubectl`, `crtictl`, `ctr`. Dropped `meta.priority` to `5` for the various `k3s` packages
