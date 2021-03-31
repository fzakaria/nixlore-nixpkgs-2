From: "holzingk" <holzingk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmap: 7.80 -> 7.91
Date: Wed, 31 Mar 2021 18:31:36 +0000
Message-ID: <118158.c811314672@nixpkgs.nixlore.dev>
In-Reply-To: <118158@nixpkgs.nixlore.dev>
References: <118158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118158#issuecomment-811314672
X-GitHub-Login: holzingk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess in this case we can drop nmap-unfree though and make it an alias to nmap?

As far as I understand the licensing remains unclear for future releases. Maybe just leave those two in parallel for now and let's see whether `nmap-unfree` will be required.
