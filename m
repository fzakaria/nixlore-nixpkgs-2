From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: systemd unit hardening
Date: Fri, 20 Aug 2021 11:45:16 +0000
Message-ID: <134174.c902634612@nixpkgs.nixlore.dev>
In-Reply-To: <134174@nixpkgs.nixlore.dev>
References: <134174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134174#issuecomment-902634612
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have had an issue where [sandboxing broke e-mail support](https://github.com/NixOS/nixpkgs/issues/103446) before. This still hasn't been resolved, so it would be great to avoid another issue. I think you are heading down the right path with that option... but who can we call to test this? :thinking:
