From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.PerlTidy: revert "use shortenPerlShebang on darwin"
Date: Sat, 21 Aug 2021 19:32:18 +0000
Message-ID: <135049.c903165679@nixpkgs.nixlore.dev>
In-Reply-To: <135049@nixpkgs.nixlore.dev>
References: <135049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135049#issuecomment-903165679
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135049` at ddf68a8f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- libsForQt512.kpat
- libsForQt514.kpat

  36 packages built successfully:

- freecell-solver
- gnome.aisleriot
- libsForQt5.kpat (libsForQt515.kpat ,plasma5Packages.kpat)
- perl532Packages.CLIHelpers
- perl532Packages.DistZillaPluginBundleTestingMania
- perl532Packages.DistZillaPluginTestCompile
- perl532Packages.DistZillaPluginTestMinimumVersion
- perl532Packages.DistZillaPluginTestPerlCritic
- perl532Packages.PerlCritic
- perl532Packages.PerlCriticCommunity
- perl532Packages.PerlCriticMoose
- perl532Packages.PerlCriticPolicyVariablesProhibitLoopOnHash
- perl532Packages.PerlCriticPulp
- perl532Packages.PerlMinimumVersion
- perl532Packages.PerlTidy
- perl532Packages.TaskFreecellSolverTesting
- perl532Packages.TestMinimumVersion
- perl532Packages.TestPerlCritic
- perl532Packages.TestPerlTidy
- perl534Packages.CLIHelpers
- perl534Packages.DistZillaPluginBundleTestingMania
- perl534Packages.DistZillaPluginTestCompile
- perl534Packages.DistZillaPluginTestMinimumVersion
- perl534Packages.DistZillaPluginTestPerlCritic
- perlcritic (perl534Packages.PerlCritic)
- perl534Packages.PerlCriticCommunity
- perl534Packages.PerlCriticMoose
- perl534Packages.PerlCriticPolicyVariablesProhibitLoopOnHash
- perl534Packages.PerlCriticPulp
- perl534Packages.PerlMinimumVersion
- perl534Packages.PerlTidy
- perl534Packages.TaskFreecellSolverTesting
- perl534Packages.TestMinimumVersion
- perl534Packages.TestPerlCritic
- perl534Packages.TestPerlTidy
- pysolfc

--------

Result of `nixpkgs-review pr 135049` at ddf68a8f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- libsForQt512.kpat
- libsForQt514.kpat

  36 packages built successfully:

- freecell-solver
- gnome.aisleriot
- libsForQt5.kpat (libsForQt515.kpat ,plasma5Packages.kpat)
- perl532Packages.CLIHelpers
- perl532Packages.DistZillaPluginBundleTestingMania
- perl532Packages.DistZillaPluginTestCompile
- perl532Packages.DistZillaPluginTestMinimumVersion
- perl532Packages.DistZillaPluginTestPerlCritic
- perl532Packages.PerlCritic
- perl532Packages.PerlCriticCommunity
- perl532Packages.PerlCriticMoose
- perl532Packages.PerlCriticPolicyVariablesProhibitLoopOnHash
- perl532Packages.PerlCriticPulp
- perl532Packages.PerlMinimumVersion
- perl532Packages.PerlTidy
- perl532Packages.TaskFreecellSolverTesting
- perl532Packages.TestMinimumVersion
- perl532Packages.TestPerlCritic
- perl532Packages.TestPerlTidy
- perl534Packages.CLIHelpers
- perl534Packages.DistZillaPluginBundleTestingMania
- perl534Packages.DistZillaPluginTestCompile
- perl534Packages.DistZillaPluginTestMinimumVersion
- perl534Packages.DistZillaPluginTestPerlCritic
- perlcritic (perl534Packages.PerlCritic)
- perl534Packages.PerlCriticCommunity
- perl534Packages.PerlCriticMoose
- perl534Packages.PerlCriticPolicyVariablesProhibitLoopOnHash
- perl534Packages.PerlCriticPulp
- perl534Packages.PerlMinimumVersion
- perl534Packages.PerlTidy
- perl534Packages.TaskFreecellSolverTesting
- perl534Packages.TestMinimumVersion
- perl534Packages.TestPerlCritic
- perl534Packages.TestPerlTidy
- pysolfc
