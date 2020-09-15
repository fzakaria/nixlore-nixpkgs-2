From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add options to configure idmapd.conf
Date: Tue, 15 Sep 2020 13:22:44 +0000
Message-ID: <97616.c692710960@nixpkgs.nixlore.dev>
In-Reply-To: <97616@nixpkgs.nixlore.dev>
References: <97616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97616#issuecomment-692710960
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JustinLovinger what about an option like [this](https://github.com/NixOS/nixpkgs/compare/master...aanderse:idmapd?expand=1) so you can easily override/append values as you see fit?

That looks great. I'm a big fan of RFC 42 :) Just one question though. Can you remove an option, such as `Translation.Method = null`?
