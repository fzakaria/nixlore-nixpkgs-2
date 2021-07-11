From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxManualConfig: don't mangle `--build-id`
Date: Sun, 11 Jul 2021 09:25:23 +0000
Message-ID: <129879.r703566474@nixpkgs.nixlore.dev>
In-Reply-To: <129879@nixpkgs.nixlore.dev>
References: <129879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129879#pullrequestreview-703566474
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We basically followed 'upstream'(ish) (https://kernelnewbies.org/BuildId) here.

The change looks like a neat improvement to me - perhaps also add it at https://kernelnewbies.org/BuildId?

Reviewed-by: raboof <raboof@users.noreply.github.com>
