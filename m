From: "underscore-j" <underscore-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 09 Feb 2021 14:57:10 +0000
Message-ID: <102547.c776000708@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-776000708
X-GitHub-Login: underscore-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @underscore-j Try removing the `services.pipewire.pwms.config` part. I believe setting `config` like that replaces the whole default `media-session.conf` file with your version.

Unfortunately, that didn't help. Still nothing
