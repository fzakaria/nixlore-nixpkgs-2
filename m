From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] openjdk: 11.0.8 -> 11.0.9
Date: Thu, 05 Nov 2020 12:50:47 +0000
Message-ID: <102831.c722358025@nixpkgs.nixlore.dev>
In-Reply-To: <102831@nixpkgs.nixlore.dev>
References: <102831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102831#issuecomment-722358025
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asbachb citing the issue you linked:

> The risk level of this change is minimal as users can change the security properties to re-enable all or some of the curves.  The risk level to the release is minimal as it's very localized to the security APIs.

Can we somehow provide documentation for users to do that on their own if they need those curves?
