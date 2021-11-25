From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoclue2: add geoclue2-with-demo-agent to be cached
Date: Thu, 25 Nov 2021 21:19:06 +0000
Message-ID: <122787.c979473136@nixpkgs.nixlore.dev>
In-Reply-To: <122787@nixpkgs.nixlore.dev>
References: <122787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122787#issuecomment-979473136
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we enable this option by default and remove it entirely?

Enabling demo agent installs the autostart file, which is undesirable.
