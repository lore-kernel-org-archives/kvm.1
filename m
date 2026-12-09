Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812113;
	b=XrwwEAQtU5g7FVnwgA76aNt46llf+SXiCdkEHxKwgabNWbLw5tByCvoceMWMf7GiHCYZ
	 /0gU4f7lUdC/A4s0S/7yT5TQ4kHJQkosJsieIsvWyl4y8p8/C543LBaqH7B2ztA/zNJ6E
	 N3lsfqYzk/cKbbCd02TygfEf9/SWzxrlHwcD+QEI7TJujiuWSQwicLlXMEvbdzuPhMCb7
	 JEF+t95frhObEl2SD5Ah6C4eJfTOaZuYVvVCANT1JcMF/A6n6k5ZnIZhcPidYgFMY9cLI
	 awHMbjNottc8QA9uTBtCodSx2tDqBjZclG/d7/wk+z2CIL6QAjIk4eN1Gol1ULTnQHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812113;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=m1ObNM6FI3UHYU4D8OM53iflGJabImojFzTIG7T1j44=;
	b=gc+/sOaiQlGhar6e/tSMZCMNYnV0gdoDoMT45QGUbm7H8E1XuXDX17/PaNrKsSwwngNL
	 EWkSqWualC5/amctJMWoqre1TmtMi2ynBOGMmtLYcNU870IOt7pBCI+3FiKkrGk19nk5D
	 b8UNd88OMp7anQ3s+L9l63ckPX9d0Fr0enm/ENjZUmxawEZYu3cdozDkh2RyugGr9rapa
	 1vkX1dlY8+sB4qoDl012ofFQ7zwHmbi/XSZzL6XtjmI1m44lKwa7dQuxCX0X3B6tsmWm5
	 lPKgwITWvPE8HTh5r1qCHAknvqSFk9z31hOcwbNj3s+S0CyXmAER5IHE+l5ltwFoKlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YUdhTjWh;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBB4606A334
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEBB4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YUdhTjWh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796812113;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m1ObNM6FI3UHYU4D8OM53iflGJabImojFzTIG7T1j44=;
	b=YUdhTjWhKAyDVGW3toFZhuntFo93x30cBWF99ThvuARNVnkoqMvwLm3huk0K8duIUqB4Q3
	rgGG6I/eLQBV4vOGkBRw29oGx22aeG+EJ4l+JozQSXDGhZvSIXZL2EVu1pOJhLmUyrzIo9
	n3chLZ4EwOzq1vQx/881zaV26Kvv6ko=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-651-jQ6KvSQAMnCYVyxG5JDcTg-1; Wed,
 9 Dec 2026 10:28:30 +0000
X-MC-Unique: jQ6KvSQAMnCYVyxG5JDcTg-1
X-Mimecast-MFC-AGG-ID: jQ6KvSQAMnCYVyxG5JDcTg_1796812109
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 849A2180ACD0
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:29 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 52456195605C;
	Wed,  9 Dec 2026 10:28:28 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: kvm@vger.kernel.org
Cc: vvishal@redhat.com
Subject: [PATCH kvm-unit-tests 5/7] python: add initial harness
Date: Wed,  9 Dec 2026 11:28:15 +0100
Message-ID: <20261209102817.153728-6-pbonzini@redhat.com>
In-Reply-To: <20261209102817.153728-1-pbonzini@redhat.com>
References: <20261209102817.153728-1-pbonzini@redhat.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Add a skeleton of the run_tests.sh port, which is able to list tests
and understands groups.

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 python/kut/harness/__init__.py         | 27 +++++++++++++
 python/kut/harness/__main__.py         | 46 ++++++++++++++++++++++
 python/kut/harness/config.py           |  6 +--
 python/tests/test_harness_config.py    | 16 +++++---
 python/tests/test_harness_selection.py | 54 ++++++++++++++++++++++++++
 5 files changed, 141 insertions(+), 8 deletions(-)
 create mode 100644 python/kut/harness/__main__.py
 create mode 100644 python/tests/test_harness_selection.py

diff --git a/python/kut/harness/__init__.py b/python/kut/harness/__init__.py
index e69de29b..aa54390b 100644
--- a/python/kut/harness/__init__.py
+++ b/python/kut/harness/__init__.py
@@ -0,0 +1,27 @@
+"""General definitions for the test harness."""
+
+from __future__ import annotations
+
+from dataclasses import dataclass
+from typing import Protocol
+
+from .config import TestEntry
+
+
+class HarnessArgs(Protocol):
+    list_tests: bool
+    group: str | None
+    all: bool
+    tests: list[str]
+
+
+@dataclass
+class TestSelection:
+    args: HarnessArgs
+
+    def __call__(self, e: TestEntry) -> bool:
+        if e.name in self.args.tests:
+            return True
+        if not self.args.group or self.args.group in e.groups:
+            return bool(self.args.group or self.args.all or "nodefault" not in e.groups)
+        return False
diff --git a/python/kut/harness/__main__.py b/python/kut/harness/__main__.py
new file mode 100644
index 00000000..868cbf36
--- /dev/null
+++ b/python/kut/harness/__main__.py
@@ -0,0 +1,46 @@
+"""Command-line entry point for the test harness."""
+
+from __future__ import annotations
+
+import argparse
+from configparser import Error as ConfigParserError
+from pathlib import Path
+from typing import cast
+
+from ..config import read_config
+from . import HarnessArgs
+from .config import TestConfig
+
+
+def list_tests(args: HarnessArgs) -> None:
+    config = read_config()
+    entries = TestConfig(Path(config["TEST_DIR"]) / "unittests.cfg", config)
+    for entry in entries:
+        if not args.group or args.group in entry.groups:
+            print(entry.name)
+
+
+def parse_args(argv: list[str] | None = None) -> tuple[argparse.ArgumentParser, HarnessArgs]:
+    parser = argparse.ArgumentParser(description="Run or list unit tests.")
+    parser.add_argument("-l", "--list", dest="list_tests", action="store_true", help="list tests")
+    parser.add_argument("-g", "--group", help="select a test group")
+    parser.add_argument("-a", "--all", action="store_true", help="include nodefault tests")
+    parser.add_argument("tests", nargs="*", help="test names")
+    return parser, cast("HarnessArgs", parser.parse_args(argv))
+
+
+def main() -> None:
+    parser, args = parse_args()
+
+    if args.list_tests:
+        try:
+            list_tests(args)
+        except (OSError, ValueError, ConfigParserError) as error:
+            parser.error(str(error))
+        return
+
+    parser.error("running tests is not implemented")
+
+
+if __name__ == "__main__":
+    main()
diff --git a/python/kut/harness/config.py b/python/kut/harness/config.py
index c1b31db7..322431b1 100644
--- a/python/kut/harness/config.py
+++ b/python/kut/harness/config.py
@@ -8,8 +8,7 @@ from collections.abc import Iterator
 from configparser import ConfigParser
 from dataclasses import dataclass, field
 
-from ..config import SUBARCH, parse_subarch
-from ..vmm import Target
+from ..config import SUBARCH, Config, parse_subarch
 
 
 @dataclass
@@ -34,7 +33,8 @@ class TestConfig:
     Option fields are split using shell quoting rules without expanding shell
     expressions.
     """
-    def __init__(self, path: str | os.PathLike[str], target: Target) -> None:
+    def __init__(self, path: str | os.PathLike[str], config: Config) -> None:
+        target = config.target
         parser = ConfigParser(interpolation=None, empty_lines_in_values=False)
         with open(path, encoding="utf-8") as config_file:
             parser.read_file(config_file)
diff --git a/python/tests/test_harness_config.py b/python/tests/test_harness_config.py
index c461e90f..6efac19e 100644
--- a/python/tests/test_harness_config.py
+++ b/python/tests/test_harness_config.py
@@ -4,6 +4,7 @@ import tempfile
 import unittest
 from pathlib import Path
 
+from kut.config import Config
 from kut.harness.config import TestConfig, TestEntry
 from kut.vmm import QEMU, KVMTool, Target
 
@@ -16,21 +17,26 @@ def fake_qemu(default_opts: str = "") -> Target:
     return QEMU({"qemu_params", "extra_params"}, default_opts)
 
 
+def fake_config(target: Target | None = None) -> Config:
+    target = target or fake_qemu()
+    return Config(values={"TARGET": target.name}, target=target)
+
+
 class ConfigTest(unittest.TestCase):
     def read_entries(
-        self, contents: str, target: Target | None = None,
+        self, contents: str, config: Config | None = None,
     ) -> tuple[Path, list[TestEntry]]:
         with tempfile.TemporaryDirectory() as directory:
             path = Path(directory) / "unittests.cfg"
             path.write_text(contents, encoding="utf-8")
-            return path, list(TestConfig(path, target if target is not None else fake_qemu()))
+            return path, list(TestConfig(path, config or fake_config()))
 
     def test_iteration(self) -> None:
         with tempfile.TemporaryDirectory() as directory:
             path = Path(directory) / "unittests.cfg"
             path.write_text("[first]\nfile = first.flat\n[second]\nfile = second.flat\n",
                             encoding="utf-8")
-            config = TestConfig(path, fake_qemu())
+            config = TestConfig(path, fake_config())
         expected = [TestEntry("first", str(path.parent / "first.flat")),
                     TestEntry("second", str(path.parent / "second.flat"))]
         self.assertEqual(list(config), expected)
@@ -96,9 +102,9 @@ kvmtool_params = --other
 """
         _, entries = self.read_entries(config)
         self.assertEqual(entries[0].opts, ["-last"])
-        _, entries = self.read_entries(config, target=fake_kvmtool("--default"))
+        _, entries = self.read_entries(config, config=fake_config(fake_kvmtool("--default")))
         self.assertEqual(entries[0].opts, ["--default", "--other"])
-        _, entries = self.read_entries("[test]\nfile = test.flat\n", target=fake_qemu())
+        _, entries = self.read_entries("[test]\nfile = test.flat\n", config=fake_config())
         self.assertEqual(entries[0].opts, [])
 
 
diff --git a/python/tests/test_harness_selection.py b/python/tests/test_harness_selection.py
new file mode 100644
index 00000000..7401040f
--- /dev/null
+++ b/python/tests/test_harness_selection.py
@@ -0,0 +1,54 @@
+import unittest
+from dataclasses import dataclass, field
+
+from kut.harness import TestSelection
+from kut.harness.config import TestEntry
+
+
+@dataclass
+class FakeArgs:
+    list_tests: bool = False
+    group: str | None = None
+    all: bool = False
+    tests: list[str] = field(default_factory=list)
+
+
+class SelectionTest(unittest.TestCase):
+    def setUp(self) -> None:
+        self.default = TestEntry("default", "default.flat", groups=["fast"])
+        self.manual = TestEntry("manual", "manual.flat", groups=["fast", "nodefault"])
+        self.other = TestEntry("other", "other.flat", groups=["faster"])
+        self.other_manual = TestEntry("other_manual", "other.flat", groups=["faster", "nodefault"])
+
+    def test_default_and_all(self) -> None:
+        self.assertTrue(TestSelection(FakeArgs())(self.default))
+        self.assertFalse(TestSelection(FakeArgs())(self.manual))
+        self.assertTrue(TestSelection(FakeArgs(all=True))(self.manual))
+        self.assertFalse(TestSelection(FakeArgs(all=True, group="fast"))(self.other))
+
+    def test_group_includes_nodefault_and_matches_whole_name(self) -> None:
+        select = TestSelection(FakeArgs(group="fast"))
+        self.assertTrue(select(self.default))
+        self.assertTrue(select(self.manual))
+        self.assertFalse(select(self.other))
+        self.assertTrue(TestSelection(FakeArgs(group="nodefault"))(self.manual))
+
+    def test_names_combine_with_group_and_nodefault(self) -> None:
+        select = TestSelection(FakeArgs(tests=["manual", "other"]))
+        self.assertTrue(select(self.default))
+        self.assertTrue(select(self.manual))
+        self.assertTrue(select(self.other))
+        self.assertFalse(select(self.other_manual))
+        self.assertTrue(TestSelection(FakeArgs(tests=["manual"], all=True))(self.manual))
+        select = TestSelection(FakeArgs(tests=["manual", "other"], group="fast"))
+        self.assertTrue(select(self.default))
+        self.assertTrue(select(self.manual))
+        self.assertTrue(select(self.other))
+        self.assertFalse(select(self.other_manual))
+        select = TestSelection(FakeArgs(tests=["default"], group="fast"))
+        self.assertTrue(select(self.manual))
+        self.assertFalse(select(self.other))
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1


