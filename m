From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Sat, 30 Oct 2021 21:26:48 +0000
Message-ID: <140777.c955595683@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#issuecomment-955595683
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be all of the libraries documented on https://www.liquidsoap.info/doc-dev/build.html except:

- [ ] osx-secure-transport
- [x] tsdl-image
- [x] tsdl-tff

tdsl-image seems pretty abandoned  and didn't compile for me
