From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.4.1
Date: Thu, 08 Sep 2022 09:09:28 +0000
Message-ID: <190218.c1240442549@nixpkgs.nixlore.dev>
In-Reply-To: <190218@nixpkgs.nixlore.dev>
References: <190218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190218#issuecomment-1240442549
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
zrythm> [274/531] Generating src/guile/project.x with a custom command
zrythm> ;;; note: auto-compilation is enabled, set GUILE_AUTO_COMPILE=0
zrythm> ;;;       or pass the --no-auto-compile argument to disable.
zrythm> ;;; compiling /build/source/build/scripts/guile-snarf-wrap.scm
zrythm> ;;; WARNING: compilation of /build/source/build/scripts/guile-snarf-wrap.scm failed:
zrythm> ;;; failed to create path for auto-compiled file "/build/source/build/scripts/guile-snarf-wrap.scm"
zrythm> ;;; compiling /build/source/build/scripts/guile-utils.scm
zrythm> ;;; WARNING: compilation of /build/source/build/scripts/guile-utils.scm failed:
zrythm> ;;; failed to create path for auto-compiled file "/build/source/build/scripts/guile-utils.scm"
zrythm> [275/531] Generating src/guile/zrythm.x with a custom command
zrythm> ;;; note: auto-compilation is enabled, set GUILE_AUTO_COMPILE=0
zrythm> ;;;       or pass the --no-auto-compile argument to disable.
zrythm> ;;; compiling /build/source/build/scripts/guile-snarf-wrap.scm
zrythm> ;;; WARNING: compilation of /build/source/build/scripts/guile-snarf-wrap.scm failed:
zrythm> ;;; failed to create path for auto-compiled file "/build/source/build/scripts/guile-snarf-wrap.scm"
zrythm> ;;; compiling /build/source/build/scripts/guile-utils.scm
zrythm> ;;; WARNING: compilation of /build/source/build/scripts/guile-utils.scm failed:
zrythm> ;;; failed to create path for auto-compiled file "/build/source/build/scripts/guile-utils.scm"
zrythm> [276/531] Generating src/guile/actions_channel_send_action.x with a custom command
zrythm> ;;; note: auto-compilation is enabled, set GUILE_AUTO_COMPILE=0
zrythm> ;;;       or pass the --no-auto-compile argument to disable.
zrythm> ;;; compiling /build/source/build/scripts/guile-snarf-wrap.scm
zrythm> ;;; WARNING: compilation of /build/source/build/scripts/guile-snarf-wrap.scm failed:
zrythm> ;;; failed to create path for auto-compiled file "/build/source/build/scripts/guile-snarf-wrap.scm"
zrythm> ;;; compiling /build/source/build/scripts/guile-utils.scm
zrythm> ;;; WARNING: compilation of /build/source/build/scripts/guile-utils.scm failed:
zrythm> ;;; failed to create path for auto-compiled file "/build/source/build/scripts/guile-utils.scm"
```

How can/should this be fixed?
