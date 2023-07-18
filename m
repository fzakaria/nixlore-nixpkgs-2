From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.64.0 -> 0.64.1
Date: Tue, 18 Jul 2023 15:06:24 +0000
Message-ID: <244130.c1640406145@nixpkgs.nixlore.dev>
In-Reply-To: <244130@nixpkgs.nixlore.dev>
References: <244130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244130#issuecomment-1640406145
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the binary seems to be gone? you might need to change `subPackages` to `[ "cmd/grype" ]`
