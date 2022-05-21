From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sat, 21 May 2022 18:50:23 +0000
Message-ID: <169296.c1133751226@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1133751226
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to make an argument for merging this before 22.05 again. tdesktop specifically is Qt6-only for multiple releases now and leaving it on an older versions prevents multiple new features from functioning. Most other applications should probably remain on Qt5 for 22.05.
