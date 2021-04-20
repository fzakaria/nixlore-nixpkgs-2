From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan service: use powerUpCommands
Date: Tue, 20 Apr 2021 14:31:37 +0000
Message-ID: <97362.c823322816@nixpkgs.nixlore.dev>
In-Reply-To: <97362@nixpkgs.nixlore.dev>
References: <97362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97362#issuecomment-823322816
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up, I've un-commented my ``services.wakeonlan.interfaces`` again to make sure!

I indeed got an error.

Ideally we'd find a place to run it that covers both cases in one go, right?
Any ideas?
