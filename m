From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: disable stack protector on aarch64-darwin
Date: Thu, 10 Feb 2022 21:34:25 +0000
Message-ID: <158992.c1035543067@nixpkgs.nixlore.dev>
In-Reply-To: <158992@nixpkgs.nixlore.dev>
References: <158992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158992#issuecomment-1035543067
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collares this does fixes the issue I was running into -- what are the possible repercussions of disabling stack protector hardening?
