From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noto-fonts: switch to variable fonts
Date: Sat, 16 Apr 2022 18:41:11 +0000
Message-ID: <166953.c1100729374@nixpkgs.nixlore.dev>
In-Reply-To: <166953@nixpkgs.nixlore.dev>
References: <166953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166953#issuecomment-1100729374
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, they were included because KDE says they need Light [for the calendar widget](https://mail.kde.org/pipermail/distributions/2017-November/000706.html). And there's a vague sort of promise that [that's all they'll use](https://mail.kde.org/pipermail/distributions/2017-November/000709.html). So I guess Light stays in. Although, most of the relevant languages have VF's with all weights, so it's kind of a corner case.
