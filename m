From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sat, 10 Oct 2020 12:40:47 +0000
Message-ID: <100085.c706543292@nixpkgs.nixlore.dev>
In-Reply-To: <100085@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#issuecomment-706543292
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch uses different `makeFlags` (`"PREFIX=${placeholder "out"}"`).
