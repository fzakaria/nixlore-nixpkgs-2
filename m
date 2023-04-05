From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copy-tarballs: use all the urls of each file
Date: Wed, 05 Apr 2023 07:48:50 +0000
Message-ID: <223261.c1497066015@nixpkgs.nixlore.dev>
In-Reply-To: <223261@nixpkgs.nixlore.dev>
References: <223261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223261#issuecomment-1497066015
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think those would both be improvements, but IMHO not essential, so it's up to you whether you want to apply them. 

(moving the 'isPatch' would change the behavior of the debug output somewhat, not printing patches anymore - but I think that's fine, it's just debug output after all)
