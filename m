From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.1
Date: Thu, 08 Dec 2022 21:36:37 +0000
Message-ID: <205123.c1343398073@nixpkgs.nixlore.dev>
In-Reply-To: <205123@nixpkgs.nixlore.dev>
References: <205123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205123#issuecomment-1343398073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commits touching the module should probably start with `nixos/prometheus.exporters.smartctl`, not the package attribute. Other than that, I think we're good to go.
