From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for Qt/KDE issues on 20.09
Date: Mon, 09 Nov 2020 15:18:48 +0000
Message-ID: <102340.c724078620@nixpkgs.nixlore.dev>
In-Reply-To: <102340@nixpkgs.nixlore.dev>
References: <102340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102340#issuecomment-724078620
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report @tobiasBora . I suspect this is due to kmymoney. I pushed the fix for this in 6e0da3ef85c85d7d7a7b4b926575a054b1d29df6 which will hopefully get merged in https://github.com/NixOS/nixpkgs/pull/102840 .
