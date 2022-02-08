From: "Leon-Plickat" <Leon-Plickat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lswt: init at 1.0.4
Date: Tue, 08 Feb 2022 22:27:34 +0000
Message-ID: <158529.c1033126316@nixpkgs.nixlore.dev>
In-Reply-To: <158529@nixpkgs.nixlore.dev>
References: <158529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158529#issuecomment-1033126316
X-GitHub-Login: Leon-Plickat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> t currently only works with river afaik since sway uses an older version of the protocol (@Leon-Plickat?)

The master branch of lswt works with Sway version 1.7.

lswt version 1.0.3 has a bug that is now hit due to a recent change in wlroots, I will release version 1.0.4 shortly.
