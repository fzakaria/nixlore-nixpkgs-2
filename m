From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal: fix tray icon
Date: Thu, 12 Oct 2023 21:50:12 +0000
Message-ID: <258018.c1760410811@nixpkgs.nixlore.dev>
In-Reply-To: <258018@nixpkgs.nixlore.dev>
References: <258018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258018#issuecomment-1760410811
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks, I don't think changing the default runtime params is a fix, if anything it's a feature (and one I didn't personally want). Is there a way of packaging this that lets users choose whether or not to run signal with the tray icon flag? Thanks!
