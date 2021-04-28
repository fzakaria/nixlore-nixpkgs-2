From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: disable gnome ssh agent when gpg-agent is used for SSH
Date: Wed, 28 Apr 2021 08:02:03 +0000
Message-ID: <101616.c828241740@nixpkgs.nixlore.dev>
In-Reply-To: <101616@nixpkgs.nixlore.dev>
References: <101616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101616#issuecomment-828241740
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still important to me. I've tried to shadow the `.desktop` file with `Hidden=true` but it is either flaky or stopped working because I've been encountering this issue again. Having to override this variable manually or even in .bashrc feels hacky. Maybe we could find a way to solve it once and for all?...
