From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amdgpu-pro-libs: init at 5.4.5
Date: Sun, 22 Oct 2023 13:36:05 +0000
Message-ID: <229886.c1774097882@nixpkgs.nixlore.dev>
In-Reply-To: <229886@nixpkgs.nixlore.dev>
References: <229886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229886#issuecomment-1774097882
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply @materusPL !

I somewhat disagree with your take though. For these reasons.

1) I failed getting the current `amdgpu-pro` to work from nixpkgs for now. No real idea why, didn't have time to debug it. But this gives me a sense that you might not wanna mess with it, if you don't really really badly have to.

2) Given that you might not wanna use `amdgpu-pro` if you can avoid it, you might still want to use AMF for something like gaming with OBS streaming. Not my main thing, but some people might. 

3) In Arch Linux you can get these fairly easily via the AUR which everybody uses anyways. I think I'd just prefer having them in `nixpkgs`, it makes things a lot easier for the end user, including me of course. Normally I don't even look for NUR repos on NixOS. And I have a feeling I am not the only one. 

So yeah, bottom line: These are the reasons. I'd really love to see these in nixpkgs. I thought your PR was a great step forward in this respect.
