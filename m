From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request and Build Failure: tube-converter
Date: Tue, 30 May 2023 08:52:34 +0000
Message-ID: <234374.c1568033105@nixpkgs.nixlore.dev>
In-Reply-To: <234374@nixpkgs.nixlore.dev>
References: <234374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234374#issuecomment-1568033105
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a net7 app, you need to use `buildDotnetModule`
