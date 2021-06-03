From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: 2.0.3 -> 2.2.1
Date: Thu, 03 Jun 2021 11:43:47 +0000
Message-ID: <125365.c853806373@nixpkgs.nixlore.dev>
In-Reply-To: <125365@nixpkgs.nixlore.dev>
References: <125365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125365#issuecomment-853806373
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually went and fixed the patches, but now the build fails... apparently dart 2.13 is needed to build flutter now. I'll have to come back to that later, but I opened a draft PR: #125488
