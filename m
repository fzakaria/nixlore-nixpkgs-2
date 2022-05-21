From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sat, 21 May 2022 19:27:56 +0000
Message-ID: <169296.c1133756317@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1133756317
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to make an argument for merging this before 22.05 again. tdesktop specifically is Qt6-only for multiple releases now and leaving it on an older versions prevents multiple new features from functioning. Most other applications should probably remain on Qt5 for 22.05.

Yes please. Tdesktop is used on my job a lot, and it's the case for a lot of people. I think there's a very strong case to be made about including Qt6 in 22.05 just for tdesktop specifically.
