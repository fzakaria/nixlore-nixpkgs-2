From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-zfs-exporter
Date: Mon, 08 Aug 2022 13:44:27 +0000
Message-ID: <185575.c1208151012@nixpkgs.nixlore.dev>
In-Reply-To: <185575@nixpkgs.nixlore.dev>
References: <185575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185575#issuecomment-1208151012
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard node exporter has support for zfs. That doesn't do it for you?

Btw, the prometheus exporters are generally trivial to package, so it might not be a bad place to start if you want to give it a go.
