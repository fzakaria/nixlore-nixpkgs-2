From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-04-05
Date: Tue, 11 Apr 2023 21:05:52 +0000
Message-ID: <224806.c1504091411@nixpkgs.nixlore.dev>
In-Reply-To: <224806@nixpkgs.nixlore.dev>
References: <224806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224806#issuecomment-1504091411
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression for `sequoia`: it builds on master (01e82e979136a3115d1b3c860b0fa7e10d1e5938) but errors when compiling tests on staging-next: <https://hydra.nixos.org/build/215044201/nixlog/4>
