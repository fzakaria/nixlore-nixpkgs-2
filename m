From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow setuid and setgid wrappers to run in user namespaces
Date: Mon, 21 Aug 2023 13:42:44 +0000
Message-ID: <231673.c1686356953@nixpkgs.nixlore.dev>
In-Reply-To: <231673@nixpkgs.nixlore.dev>
References: <231673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231673#issuecomment-1686356953
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally don't think this should be backported. If you can't wait < half a year for a potentially breaking feature such as this one, you should not be using the stable channel.
