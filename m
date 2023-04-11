From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: mark broken on x86_64-darwin
Date: Tue, 11 Apr 2023 17:08:17 +0000
Message-ID: <225308.c1503790001@nixpkgs.nixlore.dev>
In-Reply-To: <225308@nixpkgs.nixlore.dev>
References: <225308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225308#issuecomment-1503790001
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't know about the details. I saw the build was broken in Hydra and decided to mark as broken.

EDIT 1: BTW I don't use Darwin, just saw a failing build and wanted to make hydra stop retrying to build it.
