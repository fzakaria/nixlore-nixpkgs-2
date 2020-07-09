From: "python-mario-bot" <python-mario-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mario: init at version 0.0.155
Date: Thu, 09 Jul 2020 20:00:45 +0000
Message-ID: <90695.c656322926@nixpkgs.nixlore.dev>
In-Reply-To: <90695@nixpkgs.nixlore.dev>
References: <90695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90695#issuecomment-656322926
X-GitHub-Login: python-mario-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So far everything is being paid for, but I wonder when the line will be drawn, because as soon as we have several of these lock files it goes fast.

Indeed, if that time comes it may be necessary to course-correct and apply some tooling or manual work to restrict the proliferation of builds. I think the storage and compute resources are worth keeping in mind as nixpkgs evolves, but at this point I'd prefer merging the expression as-is if you're willing.
