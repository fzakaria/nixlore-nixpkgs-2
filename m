From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdfresize: init at 1.5
Date: Sun, 08 May 2022 18:05:33 +0000
Message-ID: <114156.c1120462428@nixpkgs.nixlore.dev>
In-Reply-To: <114156@nixpkgs.nixlore.dev>
References: <114156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114156#issuecomment-1120462428
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill i dunno, personally I'd prefer keeping the patch in-tree, too. My reasoning is that debian should not be considered an "upstream" for this package. The man page renders completely fine without any patching.
@SuperSandro2000 i think this is ready to merge now, if there are no further suggestions :)
