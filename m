From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: Split manuals into own output
Date: Thu, 23 Jun 2022 18:25:08 +0000
Message-ID: <176370.c1164733640@nixpkgs.nixlore.dev>
In-Reply-To: <176370@nixpkgs.nixlore.dev>
References: <176370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176370#issuecomment-1164733640
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd if you use a tool like [`nman`](https://github.com/openlab-aux/vuizvui/tree/master/pkgs/profpatsch/nman), it will only fetch the man output instead of the whole binary if you request the manpage.
