From: "see-gee" <see-gee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Sat, 15 Nov 2025 05:51:03 +0000
Message-ID: <223151.c3536050159@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-3536050159
X-GitHub-Login: see-gee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running the command `locale-gen "en_US.UTF-8"` appeared to have resolved the issue for me, my issue was presenting in the same way as what [@ingon](https://github.com/ingon) showed when he ran the `locale` command back on the 26th of March.

This solved my problem.
