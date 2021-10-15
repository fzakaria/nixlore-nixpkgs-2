From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland: attribute 'gtk3' missing
Date: Fri, 15 Oct 2021 07:42:35 +0000
Message-ID: <141088.c944072590@nixpkgs.nixlore.dev>
In-Reply-To: <141088@nixpkgs.nixlore.dev>
References: <141088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141088#issuecomment-944072590
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you are doing an unsupported thing. The only issue is that home-manager does not provide a more sensible error message.
