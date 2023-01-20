From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/graalvm: add graaljs installable
Date: Fri, 20 Jan 2023 15:21:07 +0000
Message-ID: <209060.c1398552102@nixpkgs.nixlore.dev>
In-Reply-To: <209060@nixpkgs.nixlore.dev>
References: <209060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209060#issuecomment-1398552102
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I've tried to rebuild graal this way (with your patch), though I'm still getting `A language with id 'js' is not installed. Installed languages are: [].` when I try to create a Polyglot Context for "js".
