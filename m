From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.2 -> 253.3
Date: Fri, 07 Apr 2023 13:13:47 +0000
Message-ID: <225040.r1376187563@nixpkgs.nixlore.dev>
In-Reply-To: <225040@nixpkgs.nixlore.dev>
References: <225040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225040#pullrequestreview-1376187563
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewing https://github.com/systemd/systemd-stable/compare/v253.2...v253.3, everything there looks entirely safe. (Also not particularly _important_, but the command-line parsing for `--deserialize=` is a thing)

Reviewed-by: charles-dyfis-net <charles-dyfis-net@users.noreply.github.com>
