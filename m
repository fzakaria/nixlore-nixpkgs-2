From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bee and bee-clef systemd units contain unpatched paths
Date: Fri, 19 Feb 2021 18:53:42 +0000
Message-ID: <113697.c782272207@nixpkgs.nixlore.dev>
In-Reply-To: <113697@nixpkgs.nixlore.dev>
References: <113697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113697#issuecomment-782272207
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, my understanding of systemd, especially its user services, is clearly lacking. i'll try to catch up with them.

meanwhile, more detailed instructions would help, or examples of such services in nixpkgs, or pointers to docs that i should read.

until i can test it myself, i'll just blindly patch the bee.service and bee-clef.service files and hope that it'll be enough.
