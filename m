From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship + undistract-me results in unusable shell
Date: Thu, 28 Sep 2023 20:54:32 +0000
Message-ID: <257720.c1739991100@nixpkgs.nixlore.dev>
In-Reply-To: <257720@nixpkgs.nixlore.dev>
References: <257720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257720#issuecomment-1739991100
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`cmd_duration.show_notifications = true;`](https://starship.rs/config/#command-duration) [worked](https://gitlab.com/engmark/root/-/merge_requests/386/diffs); thanks @1sixth! No need to fix the combination of the two packages as far as I'm concerned.
