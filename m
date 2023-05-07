From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord: add option to install Vencord
Date: Sun, 07 May 2023 06:01:11 +0000
Message-ID: <229173.c1537300504@nixpkgs.nixlore.dev>
In-Reply-To: <229173@nixpkgs.nixlore.dev>
References: <229173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229173#issuecomment-1537300504
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has this been tested in combination with OpenASAR?

It works just as well. Vencord will just load the entrypoint in the _app.asar file, no matter if it's OpenASAR or the original.
