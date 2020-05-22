From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: re-enable aarch64
Date: Fri, 22 May 2020 18:35:13 +0000
Message-ID: <88616.c632843918@nixpkgs.nixlore.dev>
In-Reply-To: <88616@nixpkgs.nixlore.dev>
References: <88616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88616#issuecomment-632843918
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like I already did?

Yea yea, I just wanted to make sure you won't remove it LOL.

> Can I base this PR on the other one?

Well I guess it is more comfortable to _test_ this PR with that update commit included but just don't forget to remove it once you'll succeed in making this build work. You can try and use this text in commits to test the build:

@GrahamcOfBorg build zenith

Are you using an aarch64 machine?
