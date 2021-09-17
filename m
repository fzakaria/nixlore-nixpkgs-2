From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive cannot import videos anymore (missing libavformat)
Date: Fri, 17 Sep 2021 14:10:16 +0000
Message-ID: <138283.c921828211@nixpkgs.nixlore.dev>
In-Reply-To: <138283@nixpkgs.nixlore.dev>
References: <138283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138283#issuecomment-921828211
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's because MLT is built with `ffmpeg` and `kdenlive` is built with `ffmpeg-full`?
