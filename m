From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invoke AI - Featureful Stable Diffusion distribution
Date: Tue, 24 Jan 2023 04:28:49 +0000
Message-ID: <195412.c1401381799@nixpkgs.nixlore.dev>
In-Reply-To: <195412@nixpkgs.nixlore.dev>
References: <195412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195412#issuecomment-1401381799
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello smiley [Here](https://github.com/gbtb/nix-stable-diffusion) is my flake for running InvokeAI on AMD ROCM. I'm not sure whether I want to attempt packaging InvokeAI as a whole, but I'm planning to submit, at least, required packages for SD to nixpkgs.

We have rocm support in mainline nixpkgs now since e539c148f39d7450c6ac701f0ec3404568764859 if you want to try adapting your flake.
