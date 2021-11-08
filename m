From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add option to support 'alert_relabel_configs'
Date: Mon, 08 Nov 2021 20:11:00 +0000
Message-ID: <136672.c963531905@nixpkgs.nixlore.dev>
In-Reply-To: <136672@nixpkgs.nixlore.dev>
References: <136672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136672#issuecomment-963531905
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yrd https://github.com/NixOS/nixpkgs/pull/142654 does not include my change. My change adds "alert_relabel_configs" (supported by Prometheus 1.1 and later) which is still a missing option.
