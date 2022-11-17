From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro: glxinfo i686 failing with amdgpu-pro or also steam: glXChooseVisual failed again
Date: Thu, 17 Nov 2022 20:28:43 +0000
Message-ID: <201499.c1319164071@nixpkgs.nixlore.dev>
In-Reply-To: <201499@nixpkgs.nixlore.dev>
References: <201499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201499#issuecomment-1319164071
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce and I don't know if this is related, but webgl on firefox seems to be not working for me as well right now, @TilCreator can you check that?

`about:support` says:

```
WebGL creation failed: 
* tryNativeGL ()
* Exhausted GL driver options. (FEATURE_FAILURE_WEBGL_EXHAUSTED_DRIVERS)
```
