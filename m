Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812116;
	b=PxBfQ73IOiJvTI3TDWErRXc1SdbMApPqH4fdjG0//H8qH4b1/hWRVtRuLO3gExhbhbSe
	 FBtBFvTex1w8O9v782H31QpMImioGvnHL1A+/jjPXwDPDj79/oe9HpSGsWQnOzqM37hAx
	 YVM03BnKkpynuWF6PmkD7c78qpj1f7PZpCtm8REe7O6Uod8ZKZ2LxJuL2TDHFYGWnTbAs
	 YLU0RA4IHQI9JBEIOuzsbrDS4LLXhDMeAfadhjORduB2YHL0OjSGwBwoaOiij/9G0k+Ia
	 ZuNV9pEKzFA9BrrdYTkrlA26RlLaVz1o4euXfl7SlMj0NDxPT348nV43l3YsPMmFlkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812116;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=S75JVXfDXN9hv1vQgCfaBKoM0+6RW8YgcBvz4bIZgJQ=;
	b=eryALnmBaFHI9v91lNd3pvus25OdzZ1vX9wdxOyA80Pc8L0JapwNpf5cnkDwXtmDkYBr
	 oLyNny4Iu3rKjMqwZm1FmzF+VIY1GM1cyRc/kAWyOw469yoBtDSXVkUempPF1Z+40bVOH
	 zoO+tQuTzxWvoP6Gm6awNtH2RBB0LWmqMlzheyZhqtK8cr8ABBzbG510sx/sWptNfefKZ
	 6m17ix1+rAqguBm2ZS4e2P4d7+AUOUV/cHBITVzG2LoA1zDM+9sFH2xY8S25qtsnLT/4j
	 5Cw1Gx12NJ+p1bvYJCDuGUof0NqOyDNoL9OYDXDchxpEeNgVRQoEirTs2XtCCkjoLKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q7TP8Bvm;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACE6606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q7TP8Bvm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796812115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S75JVXfDXN9hv1vQgCfaBKoM0+6RW8YgcBvz4bIZgJQ=;
	b=Q7TP8Bvmbe+BAKd+Wrc4h2yTM1LMS8RbV14f3RnXrW3H4ZVlcOV0Q+QU7WO9Ag4pJ9wUjY
	xN7A9bVLjjv8ynPh17vB08YWmSJghAkhdHZ7eJO8/t0w2zFcP38SPinEjq+T6XWD1lNe4R
	aTfYOJQGw0z36FCIjDbURoN33SaHgxU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-224-UQrNgDPVPTCg8AYzeqUIJw-1; Wed,
 9 Dec 2026 10:28:32 +0000
X-MC-Unique: UQrNgDPVPTCg8AYzeqUIJw-1
X-Mimecast-MFC-AGG-ID: UQrNgDPVPTCg8AYzeqUIJw_1796812111
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 41A931993DE8
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:31 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 16F83195605A;
	Wed,  9 Dec 2026 10:28:29 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: kvm@vger.kernel.org
Cc: vvishal@redhat.com
Subject: [PATCH kvm-unit-tests 6/7] python: implement skip reason for harness
Date: Wed,  9 Dec 2026 11:28:16 +0100
Message-ID: <20261209102817.153728-7-pbonzini@redhat.com>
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

Add equivalents of the MACHINE and ACCEL environment variables.

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 python/kut/harness/__init__.py         | 42 ++++++++++++
 python/kut/harness/__main__.py         |  9 ++-
 python/tests/test_harness_selection.py |  3 +
 python/tests/test_harness_skip.py      | 93 ++++++++++++++++++++++++++
 4 files changed, 145 insertions(+), 2 deletions(-)
 create mode 100644 python/tests/test_harness_skip.py

diff --git a/python/kut/harness/__init__.py b/python/kut/harness/__init__.py
index aa54390b..1b21cae9 100644
--- a/python/kut/harness/__init__.py
+++ b/python/kut/harness/__init__.py
@@ -3,8 +3,10 @@
 from __future__ import annotations
 
 from dataclasses import dataclass
+from pathlib import Path
 from typing import Protocol
 
+from ..config import Config
 from .config import TestEntry
 
 
@@ -13,6 +15,9 @@ class HarnessArgs(Protocol):
     group: str | None
     all: bool
     tests: list[str]
+    machine: str | None
+    accel: str | None
+    ignore_checks: bool
 
 
 @dataclass
@@ -25,3 +30,40 @@ class TestSelection:
         if not self.args.group or self.args.group in e.groups:
             return bool(self.args.group or self.args.all or "nodefault" not in e.groups)
         return False
+
+
+def skip_reason(e: TestEntry, config: Config, args: HarnessArgs) -> str | None:
+    if "pv-host" in e.groups and not config.values.get("GEN_SE_HEADER"):
+        return "no gen-se-header available for pv-host test"
+
+    if e.arch and config["ARCH"] not in e.arch:
+        return f"{' '.join(e.arch)} only"
+
+    if e.machine and args.machine and e.machine != args.machine:
+        return f"{e.machine} only"
+
+    accel = args.accel
+    if e.accel and accel and accel != e.accel and not accel.startswith(e.accel + ","):
+        return f"{e.accel} only, but --accel={accel}"
+
+    if e.target and config.target.name not in e.target:
+        return f"{' '.join(e.target)} only"
+
+    if e.check and not args.ignore_checks:
+        for item in e.check.split():
+            path, separator, value = item.partition("=")
+            if not separator:
+                value = path
+            try:
+                check_path = Path(path)
+                matches = (check_path.is_file()
+                           and check_path.read_bytes().rstrip(b"\n") == value.encode())
+            except OSError:
+                matches = False
+            if not matches:
+                return f"{path} not equal to {value}"
+
+    kernel = e.kernel
+    if not Path(kernel).is_file():
+        return f"Test file '{kernel}' not found"
+    return None
diff --git a/python/kut/harness/__main__.py b/python/kut/harness/__main__.py
index 868cbf36..80a808d9 100644
--- a/python/kut/harness/__main__.py
+++ b/python/kut/harness/__main__.py
@@ -8,7 +8,7 @@ from pathlib import Path
 from typing import cast
 
 from ..config import read_config
-from . import HarnessArgs
+from . import HarnessArgs, skip_reason
 from .config import TestConfig
 
 
@@ -16,7 +16,8 @@ def list_tests(args: HarnessArgs) -> None:
     config = read_config()
     entries = TestConfig(Path(config["TEST_DIR"]) / "unittests.cfg", config)
     for entry in entries:
-        if not args.group or args.group in entry.groups:
+        if ((not args.group or args.group in entry.groups)
+                and skip_reason(entry, config, args) is None):
             print(entry.name)
 
 
@@ -25,6 +26,10 @@ def parse_args(argv: list[str] | None = None) -> tuple[argparse.ArgumentParser,
     parser.add_argument("-l", "--list", dest="list_tests", action="store_true", help="list tests")
     parser.add_argument("-g", "--group", help="select a test group")
     parser.add_argument("-a", "--all", action="store_true", help="include nodefault tests")
+    parser.add_argument("--machine", help="machine type")
+    parser.add_argument("--accel", help="accelerator")
+    parser.add_argument("--ignore-checks", action="store_true",
+                        help="ignore host file checks")
     parser.add_argument("tests", nargs="*", help="test names")
     return parser, cast("HarnessArgs", parser.parse_args(argv))
 
diff --git a/python/tests/test_harness_selection.py b/python/tests/test_harness_selection.py
index 7401040f..4cecec1a 100644
--- a/python/tests/test_harness_selection.py
+++ b/python/tests/test_harness_selection.py
@@ -11,6 +11,9 @@ class FakeArgs:
     group: str | None = None
     all: bool = False
     tests: list[str] = field(default_factory=list)
+    machine: str | None = None
+    accel: str | None = None
+    ignore_checks: bool = False
 
 
 class SelectionTest(unittest.TestCase):
diff --git a/python/tests/test_harness_skip.py b/python/tests/test_harness_skip.py
new file mode 100644
index 00000000..cff6d952
--- /dev/null
+++ b/python/tests/test_harness_skip.py
@@ -0,0 +1,93 @@
+import tempfile
+import unittest
+from pathlib import Path
+
+from kut.config import Config
+from kut.harness import skip_reason
+from kut.harness.config import TestEntry
+from test_harness_config import fake_kvmtool, fake_qemu
+from test_harness_selection import FakeArgs
+
+
+class SkipTest(unittest.TestCase):
+    def setUp(self) -> None:
+        self.directory = tempfile.TemporaryDirectory()
+        self.addCleanup(self.directory.cleanup)
+        self.root = Path(self.directory.name)
+        self.kernel = self.root / "test.flat"
+        self.kernel.touch()
+        self.config = Config(values={"ARCH": "x86_64"}, target=fake_qemu())
+        self.entry = TestEntry("test", str(self.kernel))
+        self.args = FakeArgs()
+
+    def check(self) -> str | None:
+        return skip_reason(self.entry, self.config, self.args)
+
+    def test_architecture(self) -> None:
+        self.entry.arch = ["i386", "x86_64"]
+        self.assertIsNone(self.check())
+        self.entry.arch = ["i386"]
+        self.assertEqual(self.check(), "i386 only")
+
+    def test_machine(self) -> None:
+        self.entry.machine = "pc"
+        self.assertIsNone(self.check())
+        self.args.machine = "pc"
+        self.assertIsNone(self.check())
+        self.args.machine = "q35"
+        self.assertEqual(self.check(), "pc only")
+
+    def test_accelerator(self) -> None:
+        self.entry.accel = "tcg"
+        self.assertIsNone(self.check())
+        self.args.accel = "tcg"
+        self.assertIsNone(self.check())
+        self.args.accel = "tcg,thread=single"
+        self.assertIsNone(self.check())
+        self.args.accel = "tcgx"
+        self.assertEqual(self.check(), "tcg only, but --accel=tcgx")
+        self.args.accel = "kvm"
+        self.assertEqual(self.check(), "tcg only, but --accel=kvm")
+        self.entry.accel = "tcg,thread=single"
+        self.args.accel = "tcg,thread=single"
+        self.assertIsNone(self.check())
+        self.args.accel = "tcg"
+        self.assertEqual(self.check(), "tcg,thread=single only, but --accel=tcg")
+
+    def test_checks_and_override(self) -> None:
+        first = self.root / "first"
+        second = self.root / "second"
+        first.write_text("Y\n\n", encoding="utf-8")
+        second.write_text("0\n", encoding="utf-8")
+        self.entry.check = f"{first}=Y {second}=0"
+        self.assertIsNone(self.check())
+        second.write_text("1\n", encoding="utf-8")
+        self.assertEqual(self.check(), f"{second} not equal to 0")
+        self.args.ignore_checks = True
+        self.assertIsNone(self.check())
+        self.args.ignore_checks = False
+        self.entry.check = f"{self.root}=Y"
+        self.assertEqual(self.check(), f"{self.root} not equal to Y")
+        self.entry.check = f"{self.root / 'missing'}=Y"
+        self.assertEqual(self.check(), f"{self.root / 'missing'} not equal to Y")
+
+    def test_kernel(self) -> None:
+        self.assertIsNone(self.check())
+        self.kernel.unlink()
+        self.assertEqual(self.check(), f"Test file '{self.kernel}' not found")
+
+    def test_target(self) -> None:
+        self.entry.target = ["qemu"]
+        self.assertIsNone(self.check())
+        self.entry.target = ["kvmtool"]
+        self.assertEqual(self.check(), "kvmtool only")
+        self.entry.target = ["kvmtool", "qemu"]
+        self.assertIsNone(self.check())
+        self.entry.target = ["another"]
+        self.assertEqual(self.check(), "another only")
+        self.config.target = fake_kvmtool()
+        self.entry.target = ["kvmtool"]
+        self.assertIsNone(self.check())
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1


