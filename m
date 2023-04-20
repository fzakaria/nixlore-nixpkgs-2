From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: build with Qt6
Date: Thu, 20 Apr 2023 17:27:52 +0000
Message-ID: <227301.c1516695467@nixpkgs.nixlore.dev>
In-Reply-To: <227301@nixpkgs.nixlore.dev>
References: <227301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227301#issuecomment-1516695467
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can drop qtxmlpatterns altogether, I removed the need for that dependency when porting the app to Qt6.
