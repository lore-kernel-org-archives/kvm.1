Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812110;
	b=F+t9IwEWCun8bjcWcAtp8DNkYSX7gMg/+iQ+jfGIB9QGk9q3SdUZ2LubAvGXanPLzxBX
	 awo/PXn4YM+A6jtw2siQsQjpGNxVRDT+4Qwnx22MDN4d+qZb6mfwgHV3YEiCIdSvqUNxV
	 Zl0mjH5XnABiNH1ntorNUIpEPA4/nnreuuN8WLEF/2Yt2rqPL8JCEPxf+ZxjnVBKur2mi
	 y+r/dnRa0ZaY7+FvfjphX42C40qekxvQVShYr1RILv9tcEgiIME/N/6ilL0rhijCOOP/4
	 rwiBHzEy112KzNmzKoWGV9Z2er7WFWN95W+BaL9Ug9Z5z450dRkWz0NNgcOXdHB3pgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812110;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=tewwg/MXifacD+5bhecDV3bRxzxzzbqXJFHae481SQA=;
	b=ZikBqkoowtP9laGtU6qr3026a9d2j9UvA2/dJZis9KQptn/UxqPt+R7oCqyE+W0BePgi
	 BsMzHxqw/aaMyPav3m4Jhu4SUNEjCi1KMWA3GvEshgMxNZqxy7MpSbVSEWwjKtCp2B2Um
	 kJPZH47QSN+h3hnMBO9uIAUvwB4Qz5lqCKx0DCP4v8P9WmZO1ntvQQh4S22mZUILayOmy
	 ie58THIi+JE6xgbFN7z6PPVHiSlYELPrD4RkOliJ5AFTVx/Mxr7BFU0+uKFK14xk+W/l8
	 +tkvnTvrFwvIGZOYT6LPsTpNS9i9VajI7aVQd7iBVJQWgME/Jwr5JbQAYBCEib3VytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i5p8zmir;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F493606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F493606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i5p8zmir
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796812109;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tewwg/MXifacD+5bhecDV3bRxzxzzbqXJFHae481SQA=;
	b=i5p8zmirMNsdxKhM79V1wl/9TRFtDIzG6WQo0tBqgwD4WXt9NyvXgZv3eFkSVfGcyUJpCR
	2eHPHPyBQRzgLjk0iWiXSRlJwSzDghkjLddut6e4xnpg8utxbVkkjN4LGaaL36qPieUdmb
	DuSVZpcDGDic7Mfyz2yCPAXI+luwfeA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-381-3Ol9QCyQPn2eg4hyY5M--w-1; Wed,
 9 Dec 2026 10:28:26 +0000
X-MC-Unique: 3Ol9QCyQPn2eg4hyY5M--w-1
X-Mimecast-MFC-AGG-ID: 3Ol9QCyQPn2eg4hyY5M--w_1796812106
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 087DF192FDFA
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:26 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D1B78195605E;
	Wed,  9 Dec 2026 10:28:24 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: kvm@vger.kernel.org
Cc: vvishal@redhat.com
Subject: [PATCH kvm-unit-tests 3/7] python: detect invalid architecture/subarchitecture
Date: Wed,  9 Dec 2026 11:28:13 +0100
Message-ID: <20261209102817.153728-4-pbonzini@redhat.com>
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

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 python/kut/config.py        | 31 ++++++++++++++++++++++++++++++-
 python/tests/test_config.py | 29 ++++++++++++++++++++++++++---
 2 files changed, 56 insertions(+), 4 deletions(-)

diff --git a/python/kut/config.py b/python/kut/config.py
index 97427b45..7ffa8b3f 100644
--- a/python/kut/config.py
+++ b/python/kut/config.py
@@ -5,10 +5,19 @@ from __future__ import annotations
 import os
 from dataclasses import dataclass
 from pathlib import Path
-from typing import overload
+from typing import Literal, cast, get_args, overload
 
 from .vmm import Target, get_target
 
+ARCH = Literal["x86", "arm", "arm64", "powerpc", "riscv", "s390x"]
+SUBARCH = Literal["i386", "x86_64", "arm", "arm64", "ppc64", "riscv32", "riscv64", "s390x"]
+
+SUBARCHES: dict[ARCH, tuple[SUBARCH, ...]] = {
+    "x86": ("i386", "x86_64"),
+    "powerpc": ("ppc64",),
+    "riscv": ("riscv32", "riscv64"),
+}
+
 
 @dataclass(kw_only=True)
 class Config:
@@ -33,6 +42,18 @@ class Config:
         return key in self.values
 
 
+def parse_subarch(arch_libdir: str | None, subarch: str) -> SUBARCH:
+    """Validate a subarchitecture, optionally against a specific library architecture."""
+    if arch_libdir is not None and arch_libdir not in get_args(ARCH):
+        raise ValueError(f"unsupported ARCH_LIBDIR: {arch_libdir}")
+    if subarch not in get_args(SUBARCH):
+        raise ValueError(f"Unsupported architecture: {subarch}")
+    if (arch_libdir is not None
+            and subarch not in SUBARCHES.get(cast("ARCH", arch_libdir), (arch_libdir,))):
+        raise ValueError(f"ARCH {subarch} does not match ARCH_LIBDIR {arch_libdir}")
+    return cast("SUBARCH", subarch)
+
+
 def read_config(path: str | os.PathLike[str] = "config.mak") -> Config:
     """Read the KEY=value assignments written by configure."""
     path = Path(path)
@@ -55,5 +76,13 @@ def read_config(path: str | os.PathLike[str] = "config.mak") -> Config:
             raise ValueError(f"{path}:{lineno}: invalid assignment")
         values[key] = value.strip()
 
+    for key in ("ARCH", "ARCH_LIBDIR", "TEST_DIR"):
+        if not values.get(key):
+            raise ValueError(f"{path}: missing {key}")
+    try:
+        parse_subarch(values["ARCH_LIBDIR"], values["ARCH"])
+    except ValueError as error:
+        raise ValueError(f"{path}: {error}") from error
+
     values.setdefault("TARGET", "qemu")
     return Config(values=values, target=get_target(values["TARGET"]))
diff --git a/python/tests/test_config.py b/python/tests/test_config.py
index ca7157ee..344e3616 100644
--- a/python/tests/test_config.py
+++ b/python/tests/test_config.py
@@ -4,7 +4,7 @@ from collections.abc import Generator
 from contextlib import contextmanager
 from pathlib import Path
 
-from kut.config import read_config
+from kut.config import parse_subarch, read_config
 
 
 class BuildConfigTest(unittest.TestCase):
@@ -48,7 +48,7 @@ ARCH=arm64
                 _ = config["missing"]
 
     def test_kvmtool_target(self) -> None:
-        with self.config_file("TARGET=kvmtool\n") as path:
+        with self.config_file("TARGET=kvmtool\nARCH_LIBDIR=arm\nTEST_DIR=arm\nARCH=arm\n") as path:
             config = read_config(path)
             self.assertEqual(config.target.name, "kvmtool")
             self.assertEqual(config["TARGET"], "kvmtool")
@@ -61,8 +61,11 @@ ARCH=arm64
 
     def test_invalid_config(self) -> None:
         cases = (
-            ("TARGET=invalid\n",
+            ("ARCH=x86_64\nARCH_LIBDIR=x86\nTEST_DIR=x86\nTARGET=invalid\n",
              "Unsupported target: invalid"),
+            ("ARCH=arm64\nARCH_LIBDIR=x86\nTEST_DIR=x86\n",
+             "ARCH arm64 does not match ARCH_LIBDIR x86"),
+            ("ARCH=x86_64\nARCH_LIBDIR=x86\n", "missing TEST_DIR"),
         )
         for contents, message in cases:
             with (self.subTest(contents=contents),
@@ -70,6 +73,26 @@ ARCH=arm64
                   self.assertRaisesRegex(ValueError, message)):
                 read_config(path)
 
+    def test_valid_architectures(self) -> None:
+        cases = (("x86", "i386"), ("x86", "x86_64"), ("arm", "arm"),
+                 ("arm64", "arm64"), ("powerpc", "ppc64"), ("riscv", "riscv32"),
+                 ("riscv", "riscv64"), ("s390x", "s390x"))
+        for arch_libdir, arch in cases:
+            with self.subTest(arch=arch):
+                self.assertEqual(parse_subarch(arch_libdir, arch), arch)
+                self.assertEqual(parse_subarch(None, arch), arch)
+
+    def test_invalid_architectures(self) -> None:
+        cases = (("x86", "unknown", "Unsupported architecture: unknown"),
+                 (None, "unknown", "Unsupported architecture: unknown"),
+                 ("x86", "arm64", "ARCH arm64 does not match ARCH_LIBDIR x86"),
+                 ("arm", "arm64", "ARCH arm64 does not match ARCH_LIBDIR arm"),
+                 ("unknown", "x86_64", "unsupported ARCH_LIBDIR: unknown"))
+        for arch_libdir, arch, message in cases:
+            with (self.subTest(arch_libdir=arch_libdir, arch=arch),
+                  self.assertRaisesRegex(ValueError, message)):
+                parse_subarch(arch_libdir, arch)
+
 
 if __name__ == "__main__":
     unittest.main()
-- 
2.56.1


