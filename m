From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 3.0.17 -> 3.0.15
Date: Mon, 29 May 2023 13:10:48 +0000
Message-ID: <234796.c1567123745@nixpkgs.nixlore.dev>
In-Reply-To: <234796@nixpkgs.nixlore.dev>
References: <234796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234796#issuecomment-1567123745
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though if it's wrong, we can't easily avoid such a rebuild.  Maybe downgrading on aarch64 only (for now?), but that doesn't seem worth it to me.
