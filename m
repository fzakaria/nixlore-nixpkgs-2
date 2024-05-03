From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010-editor: init at 12.0.1
Date: Fri, 03 May 2024 07:48:45 +0000
Message-ID: <145896.c2092485948@nixpkgs.nixlore.dev>
In-Reply-To: <145896@nixpkgs.nixlore.dev>
References: <145896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145896#issuecomment-2092485948
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. This PR has gone somewhat stale as 010 Editor is at v14 by now.

Unfortunately I've been unable to get v13/v14 to run on NixOS due to (iirc) use of deprecated Qt versions. Last time I made an attempt I could neither get it relinked to NixOS Qt, nor get it to work with the shipped Qt libs (which works fine up to v12).

Taking pointers on getting that to work.
