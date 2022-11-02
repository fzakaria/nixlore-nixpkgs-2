From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: remove trace binary
Date: Wed, 02 Nov 2022 15:59:03 +0000
Message-ID: <199158.c1300759443@nixpkgs.nixlore.dev>
In-Reply-To: <199158@nixpkgs.nixlore.dev>
References: <199158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199158#issuecomment-1300759443
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the debian package does not have the trace binary either: https://packages.debian.org/sid/amd64/linux-perf/filelist , but as this is a breaking change, better mention it in the release note.
