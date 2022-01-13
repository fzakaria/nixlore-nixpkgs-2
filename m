From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-drawio-filter: init at 1.0
Date: Thu, 13 Jan 2022 09:09:01 +0000
Message-ID: <154785.c1011936930@nixpkgs.nixlore.dev>
In-Reply-To: <154785@nixpkgs.nixlore.dev>
References: <154785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154785#issuecomment-1011936930
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg is behaving weird on aarch64-linux, as if `passthru.tests` would be required, but it'd be a good idea to add an example as `passthru.tests.example` anyway.
