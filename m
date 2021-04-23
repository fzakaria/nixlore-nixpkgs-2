From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.watchdog: 2.0.2 -> 2.0.3
Date: Fri, 23 Apr 2021 23:05:54 +0000
Message-ID: <120468.c825985255@nixpkgs.nixlore.dev>
In-Reply-To: <120468@nixpkgs.nixlore.dev>
References: <120468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120468#issuecomment-825985255
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120468` at 9b99f69f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  38 packages failed to build:

- aws-sam-cli <https://gist.github.com/80e76f993efa21febf4a1067bcc850e0>
- buildbot <https://gist.github.com/49b9c9783c6c3f3477337755993434e9> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/2f70420668a279972133bf409163f831> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/eee2e1c196bb28ac6cbc74a3cfab68a2> (python38Packages.buildbot-ui)
- coconut <https://gist.github.com/ca06ceac34cc41751951637e7712eb0a> (python38Packages.coconut)
- datasette <https://gist.github.com/facfea87c060ca1b439a6b433a743a43> (python38Packages.datasette)
- devpi-client <https://gist.github.com/43c2aec180683d63c4b44eb4f400d609>
- devpi-server <https://gist.github.com/b39c0192dfd63b3ad16e11d4333d10aa>
- home-assistant <https://gist.github.com/c1291365c749a883d1d6b30d3ecd56d8>
- hovercraft <https://gist.github.com/40dfd816846c068862aaae1733d665aa>
- maestral <https://gist.github.com/05d8bc07a330b360f46af808c6a9b5ba> (python38Packages.maestral)
- maestral-gui <https://gist.github.com/e295a2829c741a936c4d92f0625a3001>
- markdown-pp <https://gist.github.com/93578c018d57711fb9f80a722958b859>
- octoprint <https://gist.github.com/fe99870d836ba2df3439eba42d41edd9>
- pympress <https://gist.github.com/858ca863d447147298f09f8f77cbda64>
- python38Packages.Nikola <https://gist.github.com/5469ac77c33b491e944bbd1400bcdabd>
- python38Packages.cornice <https://gist.github.com/f701cb107efb1d0c391c7aab43dbad63>
- python38Packages.deform <https://gist.github.com/7423777b9f69b0beb6881e466929f8d5>
- python38Packages.easywatch <https://gist.github.com/372ce8cc943d8453237abfda399655c1>
- python38Packages.hupper <https://gist.github.com/d0eb6ed0fbe9c8920040810e12128f1c>
- python38Packages.lektor <https://gist.github.com/116806b3d03663b0ec3d8dfc1659f6a5>
- python38Packages.ndjson <https://gist.github.com/373ee460693bb2ff5631cc31f7523d3d>
- python38Packages.pypugjs <https://gist.github.com/263871bc92f16e0534794fd9477f0d34>
- python38Packages.pyramid <https://gist.github.com/a747bcd366f4c742042be50b360decc8>
- python38Packages.pyramid_beaker <https://gist.github.com/47d7c3f3175774a5b0b07a23cadad132>
- python38Packages.pyramid_chameleon <https://gist.github.com/2c2c250f5ded7d874fcb52ca21a9c107>
- python38Packages.pyramid_exclog <https://gist.github.com/0d7674c57ca521be9ca2254fc59c2f3a>
- python38Packages.pyramid_hawkauth <https://gist.github.com/d8195a43ae34416d053b0b96e123eef4>
- python38Packages.pyramid_jinja2 <https://gist.github.com/d9009f4186fc9b081dc4e067eb6a0fec>
- python38Packages.pyramid_mako <https://gist.github.com/84cba22d018ef6d6259ac58a461da96c>
- python38Packages.pyramid_multiauth <https://gist.github.com/d1401e1ea1bd3b0fbcb54d76886bd7b7>
- python38Packages.pytest-watch <https://gist.github.com/fcd15518af959e40c4e9074c2e59e5c2>
- spyder <https://gist.github.com/c6d70e207d44eb6f946def2348bd3aa8> (python38Packages.spyder)
- staticjinja <https://gist.github.com/3b30b8b779b70dfcac858e3565c4adaa> (python38Packages.staticjinja)
- python38Packages.watchdog <https://gist.github.com/b117a4f8709d831165fe626a1d08832d>
- python39Packages.spyder <https://gist.github.com/d59c85071b35510f218fb1e213d509c4>
- streamlit <https://gist.github.com/0fd53a2a756e54c4a34484e1a9ed0c1f>
- topydo <https://gist.github.com/8ebcd36024bc5a7520f8d2d9221058e4>

  2 packages skipped due to time constraints:

- python38Packages.labelbox
- python39Packages.labelbox

  25 packages built successfully:

- python39Packages.Nikola
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.coconut
- python39Packages.cornice
- python39Packages.datasette
- python39Packages.deform
- python39Packages.easywatch
- python39Packages.hupper
- python39Packages.lektor
- python39Packages.maestral
- python39Packages.ndjson
- python39Packages.pypugjs
- python39Packages.pyramid
- python39Packages.pyramid_beaker
- python39Packages.pyramid_chameleon
- python39Packages.pyramid_exclog
- python39Packages.pyramid_hawkauth
- python39Packages.pyramid_jinja2
- python39Packages.pyramid_mako
- python39Packages.pyramid_multiauth
- python39Packages.pytest-watch
- python39Packages.staticjinja
- python39Packages.watchdog

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120468` at 9b99f69f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  57 packages failed to build:

- aws-sam-cli <https://gist.github.com/e5e78696ef2086131161d6aff9e43613>
- coconut <https://gist.github.com/006048fbb4f4774602df9f9f4df02256> (python38Packages.coconut)
- datasette <https://gist.github.com/fc8fcaf42ed19f9a9ed1b5b71a21746f> (python38Packages.datasette)
- devpi-client <https://gist.github.com/af327ff6e618bf196309a384d5cebdbf>
- devpi-server <https://gist.github.com/2eaea461173e9d101d8cbe75068e1b31>
- home-assistant <https://gist.github.com/53581a81c4ee4108157ea7879b732607>
- hovercraft <https://gist.github.com/6bac1e4f12db2113291f5e411353e1dd>
- maestral <https://gist.github.com/bbf92533c2225ee70498bb72f018fda7> (python38Packages.maestral)
- maestral-gui <https://gist.github.com/686b6b86fe1ab857baa54253eb12a4d8>
- markdown-pp <https://gist.github.com/e2d66a4c6d583c238d87cb31470356ad>
- octoprint <https://gist.github.com/17b18cd0c4db9f81f2ee109b962d60a2>
- pympress <https://gist.github.com/e91656d85c8a0d573c581792c791fea1>
- python38Packages.Nikola <https://gist.github.com/b9710bb84d993f38378b3bebc3fc8b2f>
- python38Packages.cornice <https://gist.github.com/3a4452d714546c7776e9953caa90ace9>
- python38Packages.deform <https://gist.github.com/8e36045c99ab4d950e15550b2fa2f444>
- python38Packages.easywatch <https://gist.github.com/1d6e2ab49c7e56785b3293a1c0e85784>
- python38Packages.hupper <https://gist.github.com/f9819f5d512410182ce21467a289ea91>
- python38Packages.lektor <https://gist.github.com/b07766ab7e98073286f28e7076dff362>
- python38Packages.ndjson <https://gist.github.com/7ba14747304a68870b50fda6a69cc8e7>
- python38Packages.pypugjs <https://gist.github.com/607bc9c76b9693118f1435250874a3af>
- python38Packages.pyramid <https://gist.github.com/fd07f957ca6d5e920f7144e3c9b5e34d>
- python38Packages.pyramid_beaker <https://gist.github.com/0ee388c51821e01793c24d34fa8ad9a2>
- python38Packages.pyramid_chameleon <https://gist.github.com/fdb82f8dfa56d824b9880f2763f21d25>
- python38Packages.pyramid_exclog <https://gist.github.com/69ed8da35a2f8deb1094477f56e1b392>
- python38Packages.pyramid_hawkauth <https://gist.github.com/a98cecda22885aa4c701e501447ecc45>
- python38Packages.pyramid_jinja2 <https://gist.github.com/801a220a7bf57a5eabd0d62da5d0b771>
- python38Packages.pyramid_mako <https://gist.github.com/53939b81937698c3fce37c0034e5e78d>
- python38Packages.pyramid_multiauth <https://gist.github.com/00d43fe14ff38fab7da147c518335385>
- python38Packages.pytest-watch <https://gist.github.com/d40c5c0b1eef06541fe1b2dd68c78f6c>
- spyder <https://gist.github.com/f27d948822887214cde766055961fc57> (python38Packages.spyder)
- staticjinja <https://gist.github.com/8d15a19ede0430da82420a283e6106fd> (python38Packages.staticjinja)
- python38Packages.watchdog <https://gist.github.com/f07ae326c1111d3ce9c555a555871de9>
- python39Packages.Nikola <https://gist.github.com/40bd7cebce5ed70f8fcac4ed981c7062>
- python39Packages.coconut <https://gist.github.com/046bfd85d6c0c9d7339e7989a16978ce>
- python39Packages.cornice <https://gist.github.com/1f55f9c214bf1487512a30654706d1f2>
- python39Packages.datasette <https://gist.github.com/6df244e34f2af41c74c8d9865a384556>
- python39Packages.deform <https://gist.github.com/619ecb9a491cc691c34729007d686b66>
- python39Packages.easywatch <https://gist.github.com/e257b7a3ab0d8684fc5ccf4d5a46e0f0>
- python39Packages.hupper <https://gist.github.com/6234002e6635fdf75aca6cf589e0d34f>
- python39Packages.lektor <https://gist.github.com/fac994ee40e924bbec69d2f5449a13a7>
- python39Packages.maestral <https://gist.github.com/0d5ba89051080dc4788112ce35763612>
- python39Packages.ndjson <https://gist.github.com/33f07fa2a165935cb913ab890265a056>
- python39Packages.pypugjs <https://gist.github.com/aad83892b9456de88b05365f7dde3ea3>
- python39Packages.pyramid <https://gist.github.com/596419cffc69b17fd5b22ba3dc2637c8>
- python39Packages.pyramid_beaker <https://gist.github.com/0905d1360fad1270466a9db4f5c62797>
- python39Packages.pyramid_chameleon <https://gist.github.com/2f07304976ec88c032c50ab9f9251e4a>
- python39Packages.pyramid_exclog <https://gist.github.com/cb68b14d8010c04214763028eea6308d>
- python39Packages.pyramid_hawkauth <https://gist.github.com/c583d07ca43f75e4d12e1df4df085378>
- python39Packages.pyramid_jinja2 <https://gist.github.com/87613a7fc9068894a685c0e1ae0d4b58>
- python39Packages.pyramid_mako <https://gist.github.com/74a062c14364a3a75bc869251410c6f3>
- python39Packages.pyramid_multiauth <https://gist.github.com/4573f1205b7287141ab0c3e660b56274>
- python39Packages.pytest-watch <https://gist.github.com/ee4998226a365e34dc04f683b37b91c3>
- python39Packages.spyder <https://gist.github.com/9e8a64ea55946d569064f94cd339881f>
- python39Packages.staticjinja <https://gist.github.com/49a21be6d62e32db1c2b10e181b0fd78>
- python39Packages.watchdog <https://gist.github.com/68c7ad75313ae190f9caac3aca884cc1>
- streamlit <https://gist.github.com/7a9c15bc7108f8d1ce2d210a34d3027a>
- topydo <https://gist.github.com/d419384042b8aa192bd664699f4b10d7>

  2 packages skipped due to time constraints:

- python38Packages.labelbox
- python39Packages.labelbox

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
