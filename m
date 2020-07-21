From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Tue, 21 Jul 2020 20:24:12 +0000
Message-ID: <91930.c662087437@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-662087437
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> @doronbehar does this lead to Julia tests passing?
>
>I think it did, I've set `doCheck = true;` and the build passed but I haven't inspected the log much, but here it is:
>
>https://gist.github.com/f11b21fb53984d481d5d5480ec0dc179

I think this log is cut short before the interesting part…
