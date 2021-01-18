From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: classify libraries in /usr/lib as system libraries
Date: Mon, 18 Jan 2021 13:22:13 +0000
Message-ID: <98565.c762247580@nixpkgs.nixlore.dev>
In-Reply-To: <98565@nixpkgs.nixlore.dev>
References: <98565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98565#issuecomment-762247580
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would not this make builds less hermetic on Darwin (especially when not using sandbox)?
