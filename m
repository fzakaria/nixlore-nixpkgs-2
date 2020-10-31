From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: update to 3.5.0
Date: Sat, 31 Oct 2020 20:53:52 +0000
Message-ID: <97497.c719987199@nixpkgs.nixlore.dev>
In-Reply-To: <97497@nixpkgs.nixlore.dev>
References: <97497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97497#issuecomment-719987199
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have any reasonable solution to just using a bazel version higher than `3.3.1` even if it's not included into nixpkgs? I need bazel>=3.4.0 for the dependency of a project I'm working on and I'm trying to riddle out how I can manage that using nix.
