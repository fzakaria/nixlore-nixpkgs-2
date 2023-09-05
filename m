From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyrender: init at 0.1.45
Date: Tue, 05 Sep 2023 20:56:49 +0000
Message-ID: <202434.c1707300172@nixpkgs.nixlore.dev>
In-Reply-To: <202434@nixpkgs.nixlore.dev>
References: <202434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202434#issuecomment-1707300172
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This force-push: 

* switch to disabledTestPaths
* switch to pythonRelaxDepsHook
* preprend `env.` to PYOPENGL_PLATFORM
* checkInputs -> nativeCheckInputs
