From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] numba: Fix build with numpy 1.25
Date: Wed, 02 Aug 2023 14:53:44 +0000
Message-ID: <246727.c1662361175@nixpkgs.nixlore.dev>
In-Reply-To: <246727@nixpkgs.nixlore.dev>
References: <246727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246727#issuecomment-1662361175
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 246727` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python310Packages.graspologic
- python310Packages.graspologic.dist
- python310Packages.qiskit
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-machine-learning.dist
- python310Packages.qiskit.dist
- python310Packages.scikit-tda
- python310Packages.scikit-tda.dist

  61 packages failed to build:

- pianotrans
- pianotrans.dist
- piper-train (python310Packages.piper-train)
- piper-train.dist (python310Packages.piper-train.dist)
- pitivi
- python310Packages.aeppl
- python310Packages.aeppl.dist
- python310Packages.awkward
- python310Packages.awkward.dist
- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.clifford
- python310Packages.clifford.dist
- python310Packages.coffea
- python310Packages.coffea.dist
- python310Packages.dask-awkward
- python310Packages.dask-awkward.dist
- python310Packages.dask-glm
- python310Packages.dask-glm.dist
- python310Packages.dask-ml
- python310Packages.dask-ml.dist
- python310Packages.datashader
- python310Packages.datashader.dist
- python310Packages.gumath
- python310Packages.gumath.dist
- python310Packages.hyppo
- python310Packages.hyppo.dist
- python310Packages.librosa
- python310Packages.librosa.dist
- python310Packages.mplhep
- python310Packages.mplhep.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.piano-transcription-inference
- python310Packages.piano-transcription-inference.dist
- python310Packages.pymc
- python310Packages.pymc.dist
- python310Packages.pynndescent
- python310Packages.pynndescent.dist
- python310Packages.pyscf
- python310Packages.pyscf.dist
- python310Packages.pytensor
- python310Packages.pytensor.dist
- python310Packages.resampy
- python310Packages.resampy.dist
- python310Packages.sparse
- python310Packages.sparse.dist
- python310Packages.stumpy
- python310Packages.stumpy.dist
- python310Packages.torchlibrosa
- python310Packages.torchlibrosa.dist
- python310Packages.trackpy
- python310Packages.trackpy.dist
- python310Packages.umap-learn
- python310Packages.umap-learn.dist
- python310Packages.uproot
- python310Packages.uproot.dist
- python310Packages.vector
- python310Packages.vector.dist
- tts
- tts.dist

  35 packages built:

- openai-whisper (python310Packages.openai-whisper)
- openai-whisper.dist (python310Packages.openai-whisper.dist)
- python310Packages.aesara
- python310Packages.aesara.dist
- python310Packages.arviz
- python310Packages.arviz.dist
- python310Packages.cppe
- python310Packages.cppe.dist
- python310Packages.ffcv
- python310Packages.ffcv.dist
- python310Packages.galois
- python310Packages.galois.dist
- python310Packages.llvmlite
- python310Packages.llvmlite.dist
- python310Packages.numba
- python310Packages.numba-scipy
- python310Packages.numba-scipy.dist
- python310Packages.numba.dist
- python310Packages.phik
- python310Packages.phik.dist
- python310Packages.pygmo
- python310Packages.pymatting
- python310Packages.pymatting.dist
- python310Packages.pymoo
- python310Packages.pymoo.dist
- python310Packages.shap
- python310Packages.shap.dist
- python310Packages.stytra
- python310Packages.stytra.dist
- python310Packages.timezonefinder
- python310Packages.timezonefinder.dist
- python310Packages.xarray-einstats
- python310Packages.xarray-einstats.dist
- python311Packages.llvmlite
- python311Packages.llvmlite.dist
