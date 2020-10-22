From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neuron-vim: ihsanturk/neuron.vim -> fiatjaf/neuron.vim
Date: Thu, 22 Oct 2020 19:39:32 +0000
Message-ID: <101385.rc510410708@nixpkgs.nixlore.dev>
In-Reply-To: <101385.rc510226787@nixpkgs.nixlore.dev>
References: <101385@nixpkgs.nixlore.dev> <101385.rc510226787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101385#discussion_r510410708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
> @@ -157,7 +157,6 @@ iamcco/coc-vimlsp
>  ianks/vim-tsx
>  idanarye/vim-merginal
>  idris-hackers/idris-vim
> -ihsanturk/neuron.vim

I totally agree with your change but you changed it in [`a79c400` (#101385)](https://github.com/NixOS/nixpkgs/pull/101385/commits/a79c4000a51f3b104e0aacd2b27a4cd03e2bd88b) which you named ``vimPlugins: resolve github repository redirects``. I think the change is wrong in this particular commit and maybe needs its own commit or fits into some other commit better.
