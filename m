From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: J standard library not working/included
Date: Sun, 06 Dec 2020 11:32:38 +0000
Message-ID: <106034.c739489749@nixpkgs.nixlore.dev>
In-Reply-To: <106034@nixpkgs.nixlore.dev>
References: <106034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106034#issuecomment-739489749
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I looked at it again, and it looks like with j9 the standard library was split out to a different repo, https://github.com/jsoftware/base9. Maybe including that will fix the problem you're having?
