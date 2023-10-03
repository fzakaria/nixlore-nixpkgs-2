From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa broke rendering in Chromium/Chrome/Electron
Date: Tue, 03 Oct 2023 22:50:39 +0000
Message-ID: <244742.c1745847434@nixpkgs.nixlore.dev>
In-Reply-To: <244742@nixpkgs.nixlore.dev>
References: <244742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244742#issuecomment-1745847434
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In the meantime, the 2 security vulns ongoing are much worse than broken rendering and we have plenty of folks who can recognize this issue by now.
> 
> This isn't matching my experience. Very few people around me talked about these CVEs compared to having broken chromium based programs.

Right, but, this is not how we do our prioritization, if you feel like, this is wrong, please bring evidence in the appropriate venues to discuss how we can generalize and ground our decisions based on your experience.

> > Therefore, you may experience garbled fonts in your program
> 
> I also just noticed that this isn't true for all cases. Every case I experienced myself or saw on other peoples devices, the application was completely blank and most UI elements inside the window where not rendered. So the applications where not usable at all which is a big blocker for the next stable release.

Are you certain this is the same bug or not another issue with Electron ongoing? I also noticed this, but this is different IME.
