From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support systemd-portabled
Date: Fri, 30 Sep 2022 12:49:52 +0000
Message-ID: <193502.c1263533575@nixpkgs.nixlore.dev>
In-Reply-To: <193502@nixpkgs.nixlore.dev>
References: <193502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193502#issuecomment-1263533575
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Should we mark this PR as draft, until this is figured out, or still disable it by default?
> 
> I'd like to avoid people getting their hopes high, trying it out, and then not being able to detach stuff.

that was solved
detach needs to mirror the attach options wrt --runtime / --now / --enable
