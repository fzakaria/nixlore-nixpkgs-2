From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 1.3.0 -> 1.4.0
Date: Sun, 13 Dec 2026 13:44:11 +0000
Message-ID: <601117.c7673390326@nixpkgs.nixlore.dev>
In-Reply-To: <601117@nixpkgs.nixlore.dev>
References: <601117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601117#issuecomment-7673390326
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601117`
Commit: `41088406e9347ad17a7d85b122df3c7ce4aa2b64`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- angr-management
- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 87 packages built:

- appdaemon
- home-assistant-custom-components.sensi
- gdbgui
- btrpa-scan
- matrix-zulip-bridge
- faraday-agent-dispatcher
- onionshare
- nixos-test-driver
- changedetection-io
- maestral
- ouster-cli
- powerhub
- python313Packages.aioaudiobookshelf
- python313Packages.bidict
- python313Packages.aioambient
- python313Packages.biosppy
- python313Packages.declinate
- python313Packages.desktop-notifier
- python313Packages.flask-socketio
- python313Packages.bumps
- python313Packages.gehomesdk
- python313Packages.item-synchronizer
- maestral-gui
- onionshare-gui
- python313Packages.nicegui
- python313Packages.locust-cloud
- python313Packages.locust
- python313Packages.python-socketio
- python313Packages.maestral
- python313Packages.rosbags
- python313Packages.ouster-sdk
- pgadmin4-desktopmode
- python313Packages.tagoio-sdk
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.pyaxencoapi
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- pgadmin4
- python314Packages.aioambient
- python314Packages.declinate
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- python314Packages.gekitchen
- python314Packages.item-synchronizer
- python313Packages.nicegui-highcharts
- python313Packages.gekitchen
- python314Packages.maestral
- python314Packages.bumps
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.biosppy
- python314Packages.python-socketio
- python314Packages.locust-cloud
- python314Packages.locust
- python314Packages.rosbags
- python314Packages.ouster-sdk
- python314Packages.ty
- python314Packages.pyaxencoapi
- python314Packages.tagoio-sdk
- python314Packages.yalexs
- python314Packages.uptime-kuma-api
- python313Packages.yalexs
- python314Packages.sasmodels
- shelfmark
- python314Packages.reflex
- python313Packages.reflex
- python313Packages.sasmodels
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.ambient_station
- tests.home-assistant-components.myneomitis
- romm
- home-assistant-custom-components.homewhiz
- sasview
- ty
- vscode-extensions.astral-sh.ty
- tests.home-assistant-components.august
- tests.home-assistant-components.yale
- ttnn-visualizer
- owocr
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network
- music-assistant
- open-webui

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- angr-management
- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 86 packages built:

- home-assistant-custom-components.sensi
- gdbgui
- appdaemon
- btrpa-scan
- maestral
- faraday-agent-dispatcher
- matrix-zulip-bridge
- nixos-test-driver
- onionshare
- python313Packages.bidict
- python313Packages.aioambient
- python313Packages.declinate
- python313Packages.desktop-notifier
- python313Packages.flask-socketio
- python313Packages.aioaudiobookshelf
- python313Packages.gehomesdk
- maestral-gui
- onionshare-gui
- python313Packages.item-synchronizer
- python313Packages.bumps
- powerhub
- ouster-cli
- changedetection-io
- python313Packages.python-socketio
- python313Packages.nicegui
- python313Packages.rosbags
- python313Packages.nicegui-highcharts
- python313Packages.tagoio-sdk
- python313Packages.ty
- python313Packages.maestral
- python313Packages.uptime-kuma-api
- python313Packages.locust-cloud
- python314Packages.bidict
- python313Packages.pyaxencoapi
- python313Packages.ouster-sdk
- python314Packages.declinate
- python314Packages.aioambient
- python314Packages.flask-socketio
- python314Packages.desktop-notifier
- python313Packages.sasmodels
- python314Packages.gehomesdk
- python314Packages.locust-cloud
- python314Packages.locust
- python314Packages.maestral
- python314Packages.biosppy
- python314Packages.nicegui
- python314Packages.ouster-sdk
- python314Packages.python-socketio
- python314Packages.pyaxencoapi
- python314Packages.item-synchronizer
- python314Packages.rosbags
- python313Packages.yalexs
- python314Packages.ty
- python314Packages.nicegui-highcharts
- python313Packages.locust
- python314Packages.uptime-kuma-api
- python314Packages.tagoio-sdk
- python314Packages.aioaudiobookshelf
- python314Packages.bumps
- python313Packages.biosppy
- python314Packages.yalexs
- python314Packages.sasmodels
- python313Packages.reflex
- shelfmark
- python314Packages.reflex
- tests.home-assistant-components.ambient_station
- ty
- vscode-extensions.astral-sh.ty
- tests.home-assistant-components.ambient_network
- ttnn-visualizer
- tests.home-assistant-components.myneomitis
- python313Packages.gekitchen
- python314Packages.gekitchen
- home-assistant-custom-components.homewhiz
- pgadmin4-desktopmode
- pgadmin4
- romm
- tests.home-assistant-components.august
- tests.home-assistant-components.yale
- owocr
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network
- music-assistant
- open-webui

---
### `aarch64-darwin`

  ❌ 7 packages failed to build:

- python313Packages.desktop-notifier
- python313Packages.yalexs
- python314Packages.desktop-notifier
- python313Packages.maestral
- python314Packages.maestral
- maestral
- python314Packages.yalexs

  ✅ 64 packages built:

- appdaemon
- python313Packages.aioaudiobookshelf
- python313Packages.bidict
- matrix-zulip-bridge
- python313Packages.aioambient
- python313Packages.declinate
- python313Packages.bumps
- python313Packages.flask-socketio
- python313Packages.biosppy
- python313Packages.locust-cloud
- powerhub
- onionshare
- python313Packages.python-socketio
- python313Packages.gehomesdk
- python313Packages.rosbags
- python313Packages.item-synchronizer
- python313Packages.tagoio-sdk
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.nicegui-highcharts
- python313Packages.nicegui
- python314Packages.bidict
- btrpa-scan
- python314Packages.aioaudiobookshelf
- python314Packages.declinate
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- python313Packages.pyaxencoapi
- python314Packages.aioambient
- python314Packages.bumps
- python314Packages.biosppy
- python313Packages.sasmodels
- python314Packages.python-socketio
- gdbgui
- python314Packages.pyaxencoapi
- python314Packages.locust-cloud
- python314Packages.item-synchronizer
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- ty
- vscode-extensions.astral-sh.ty
- python314Packages.tagoio-sdk
- python314Packages.sasmodels
- faraday-agent-dispatcher
- python313Packages.locust
- python314Packages.locust
- python314Packages.rosbags
- nixos-test-driver
- python314Packages.ouster-sdk
- ouster-cli
- python313Packages.ouster-sdk
- shelfmark
- python313Packages.reflex
- python313Packages.gekitchen
- python314Packages.reflex
- python314Packages.gekitchen
- pgadmin4
- pgadmin4-desktopmode
- changedetection-io
- darwin.linux-builder
- darwin.linux-builder-x86_64
- open-webui

---

Error logs: `aarch64-darwin`

python313Packages.desktop-notifier
<pre>adding &#x27;desktop_notifier/backends/dbus.py&#x27;
adding &#x27;desktop_notifier/backends/dummy.py&#x27;
adding &#x27;desktop_notifier/backends/macos.py&#x27;
adding &#x27;desktop_notifier/backends/macos_support.py&#x27;
adding &#x27;desktop_notifier/backends/winrt.py&#x27;
adding &#x27;desktop_notifier/resources/__init__.py&#x27;
adding &#x27;desktop_notifier/resources/python.png&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/METADATA&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/WHEEL&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/top_level.txt&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built desktop_notifier-6.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for desktop_notifier-6.3.0-py3-none-any.whl
  - rubicon-objc&gt;=0.5.7 not satisfied by version 0.5.3</pre>

python313Packages.yalexs
<pre>tests/test_authenticator_common.py::test_parsed_expiration_time_none_when_no_expires PASSED [ 75%]
tests/test_authenticator_common.py::test_session_response_prefers_access_token_header_over_august PASSED [ 75%]
tests/test_authenticator_common.py::test_session_response_falls_back_to_august_header PASSED [ 75%]
tests/test_authenticator_common.py::test_session_response_bad_password PASSED [ 76%]
tests/test_authenticator_common.py::test_session_response_requires_validation PASSED [ 76%]
tests/test_authenticator_common.py::test_should_refresh_false_when_not_authenticated PASSED [ 76%]
tests/test_authenticator_common.py::test_process_refreshed_access_token_with_exp PASSED [ 76%]
tests/test_authenticator_common.py::test_process_refreshed_access_token_missing_exp_warns PASSED [ 76%]
tests/test_backports_enum.py::test_strenum_stores_string_value PASSED    [ 77%]
tests/test_backports_enum.py::test_strenum_rejects_non_string_value PASSED [ 77%]
tests/test_backports_enum.py::test_strenum_auto_unsupported PASSED       [ 77%]
tests/test_bridge.py::test_bridge_detail_exposes_status_and_flags PASSED [ 77%]
tests/test_bridge.py::test_bridge_detail_status_is_none_when_payload_omits_it PASSED [ 78%]
tests/test_bridge.py::test_bridge_detail_optional_fields_are_none PASSED [ 78%]
tests/test_bridge.py::test_bridge_status_detail_unknown_when_current_missing_or_offline PASSED [ 78%]
tests/test_bridge.py::test_bridge_status_detail_timestamps_pass_through PASSED [ 78%]
tests/test_bridge.py::test_bridge_status_detail_timestamps_default_to_none PASSED [ 78%]
tests/test_bridge.py::test_bridge_status_set_online_toggles_current PASSED [ 79%]
tests/test_capabilities.py::test_async_get_device_capabilities FAILED    [ 79%]
tests/test_capabilities.py::test_lock_detail_unlatch_suppo</pre>

python314Packages.yalexs
<pre>  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=23, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=24, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=25, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=27, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=28, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=26, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback</pre>
