From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin is missing pgrep and pkill
Date: Sun, 13 Mar 2022 00:47:36 +0000
Message-ID: <141157.c1065993994@nixpkgs.nixlore.dev>
In-Reply-To: <141157@nixpkgs.nixlore.dev>
References: <141157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141157#issuecomment-1065993994
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is frustrating because macos' `ps` is missing useful features like selecting by parent pid, which could otherwise be worked around by using `pgrep`.
