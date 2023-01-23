From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: pull OOMPolicy patches for sessions
Date: Mon, 23 Jan 2023 11:46:52 +0000
Message-ID: <210687.c1400213869@nixpkgs.nixlore.dev>
In-Reply-To: <210687@nixpkgs.nixlore.dev>
References: <210687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210687#issuecomment-1400213869
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream pulled the changes into [systemd-stable](https://github.com/systemd/systemd-stable), we now just need to wait for a new stable release tag, and then this PR can be updated to just use `v252.5`.
