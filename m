From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyuv-1.4.0 not supported for interpreter python3.10
Date: Mon, 04 Jul 2022 08:45:00 +0000
Message-ID: <179857.c1173533631@nixpkgs.nixlore.dev>
In-Reply-To: <179857@nixpkgs.nixlore.dev>
References: <179857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179857#issuecomment-1173533631
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has merged the [python-3.10 build fix](https://github.com/saghul/pyuv/pull/275). Perhaps we can backport that until a new release comes out?
