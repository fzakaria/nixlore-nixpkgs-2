From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Mon, 24 Apr 2023 14:57:43 +0000
Message-ID: <223593.c1520339994@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1520339994
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path for me was `/nix/store/74ynrmhb67587nbalmklfw66l9vrq4fx-clion-2023.1.1/bin/../clion/plugins`.
But I couldn't find the plugin... 😬 

```
DatabaseTools                    clion-performanceTesting-plugin  completionMlRanking    keymap-xcode                sh
angularJS                        clion-runFile                    configurationScript    less                        space
c-clangd                         clion-rustHelper                 copyright              makefile                    styled-components
c-clangdBridge                   clion-test-boost                 css-impl               markdown                    tailwindcss
c-performanceTesting-plugin      clion-test-catch                 cwm-plugin             nativeDebug-plugin          tasks
c-plugin                         clion-test-doctest               cwm-plugin-projector   nextjs                      tasks-timeTracking
cidr-base-plugin                 clion-test-google                dev                    nodeJS                      terminal
cidr-clangConfig                 clion-webDeployment              emojipicker            nodeJS-remoteInterpreter    textmate
cidr-clangFormat                 cloudConfig                      gateway-plugin         performanceTesting          toml
cidr-compiler-custom             clouds-docker-impl               gateway-terminal       performanceTesting-async    tslint
cidr-completionMlRanking-plugin  color-scheme-all_hallows_eve     grazie                 performanceTesting-yourkit  uml
cidr-copyright-plugin            color-scheme-blackboard          grid-core-impl         platform-images             vcs-git
cidr-grazie-plugin               color-scheme-cobalt              grid-impl              platform-langInjection      vcs-github
cidr-langInjection               color-scheme-dawn                html-tools             postcss                     vcs-hg
cidr-linkerscript                color-scheme-espresso            javascript-debugger    prettierJS                  vcs-perforce
cidr-markdown-plugin             color-scheme-github              javascript-impl        python-ce                   vcs-svn
clion                            color-scheme-monokai             javascript-intentions  qml-plugin                  vitejs
clion-compdb                     color-scheme-rails_casts         karma                  remote-dev-server           vuejs
clion-ctest                      color-scheme-solarized-cidr      keymap-eclipse         remoteRun                   webComponents
clion-diagnostics                color-scheme-twilight            keymap-netbeans        restClient                  webDeployment
clion-embedded                   color-scheme-vibrant_ink         keymap-qtcreator       sass                        webpack
clion-makefile                   color-scheme-warmNeon            keymap-resharper       searchEverywhereMl          xpath
clion-packageManager             color-scheme-xcode               keymap-visualStudio    settingsSync                yaml
```
