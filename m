From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: copy directly from $PWD to pick up any applied patches
Date: Mon, 09 Nov 2020 19:46:18 +0000
Message-ID: <95879.c724237746@nixpkgs.nixlore.dev>
In-Reply-To: <95879@nixpkgs.nixlore.dev>
References: <95879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95879#issuecomment-724237746
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for backports, this is along the fine line of whether it's a bug important enough to warrant backporting and the associated risks… I'd say it probably is not, and people who want it should probably import from unstable, so unless I hear an objecting voice I'm not going to backport to stable :)
