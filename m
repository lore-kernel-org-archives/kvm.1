Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812107;
	b=yxOehk0O27bdLpMLy8+LtblHxUYcBhqocsR9F0GiSiljmpByuOpvJV/9W9HnJ/Hi17lx
	 FK/OpCcsXmpHLQsfweyThip0URiaIvOiUFkDauEMOD0riuEm+457kOtTqeH1F+UmWmczM
	 av8ViQoc+zdJ5nlfIn0cO7f90Vgg9kXMfJ44MeiaNyYkwsBCbmBdIxA1N2ELMAd4+W83f
	 pYgXxzyuXcABm4AxN3MdPajWxvBLQ4HDi72eYBJrDpIYSSbeIfc7moY6okz9NPp1GH1Kj
	 c94N2HGJJ6TvWDKXgr2aOq3Hpep421cLi60IcWRtrrND5XfMAbX4VmVRMorpGZ90jFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812107;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=BzabvLMM7fpHW4x4RJwoyYcWDyUmrCwFUWHPaKcGFeA=;
	b=hKVSkHrBgb2NPskB0ZNJrEPCw9vPCwUq5EJbcu21qjW2V661tTz2vU41l8xq6MTDgGEi
	 t2JDTF+QouLz94BU7IpTJJYtQq1vDcI5/nJk4p/F9UAK5mDHhJmyUim5oHIQAg5B3boFC
	 7DSbAR3P0otb/cHf1fzvOYrsEmYtnIN48toCEO1YPoigDZO1alqvMd/DOQTpACit4pmHh
	 bHkYssM/NmTOjz99ZWai2n33Z/022tih2sSPiu+xbALph42csHxat7R3ofHvLo7GlJoOg
	 uGotYO+8QNSv2apJQ3okBz7nENUvILHXDXRonaVa4nYNW9HUABLmIl1vTLmp0HCOQAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ExkacL9c;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF37606A33A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF37606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ExkacL9c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796812106;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BzabvLMM7fpHW4x4RJwoyYcWDyUmrCwFUWHPaKcGFeA=;
	b=ExkacL9cPY9uYNBpwuCiICKcwdEJsKL6XvXffvb58KNwnW7kwOax5BFFRNQ8bygXsjs5+y
	II7OL0rMSB2pBZ8rdhDqtbt/jdzEgJCZdyfLydbY4Jg6wHQLIznB5D5xlCJyhE5QRM33ib
	JugURuk7oVyaPiBlp8NgP8YpPNBCtog=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-450-S6HzYnndOeyY3rKt7cmTYw-1; Wed,
 9 Dec 2026 10:28:23 +0000
X-MC-Unique: S6HzYnndOeyY3rKt7cmTYw-1
X-Mimecast-MFC-AGG-ID: S6HzYnndOeyY3rKt7cmTYw_1796812102
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 81AB719365F2
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:22 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 57154195605C;
	Wed,  9 Dec 2026 10:28:21 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: kvm@vger.kernel.org
Cc: vvishal@redhat.com
Subject: [PATCH kvm-unit-tests 1/7] python: add config.mak reader
Date: Wed,  9 Dec 2026 11:28:11 +0100
Message-ID: <20261209102817.153728-2-pbonzini@redhat.com>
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

From: Vaibhav Vishal <vvishal@redhat.com>

Add the initial scaffolding for the new harness and runner, and
read the config.mak file.

Signed-off-by: Vaibhav Vishal <vvishal@redhat.com>
[Add tests. - Paolo]
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 .gitlab-ci.yml              | 12 +++++++++++
 Makefile                    |  6 ++++++
 pyproject.toml              | 11 ++++++++++
 python/.gitignore           |  1 +
 python/kut/__init__.py      |  0
 python/kut/config.py        | 31 +++++++++++++++++++++++++++
 python/tests/test_config.py | 42 +++++++++++++++++++++++++++++++++++++
 7 files changed, 103 insertions(+)
 create mode 100644 pyproject.toml
 create mode 100644 python/.gitignore
 create mode 100644 python/kut/__init__.py
 create mode 100644 python/kut/config.py
 create mode 100644 python/tests/test_config.py

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 9d809b13..5f99fead 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -676,6 +676,18 @@ s390x-kvm:
   variables:
    - $S390X_Z15_RUNNER_AVAILABLE
 
+check-python:
+  stage: build
+  image: python:3.10-alpine
+  needs: []
+  before_script:
+    - apk -U add bash make gcc
+    - pip install ruff ty
+  script:
+    - ./configure --arch=x86_64
+    - make python-check
+  allow_failure: true
+
 check-kerneldoc:
   extends: .intree_template
   stage: build
diff --git a/Makefile b/Makefile
index 8e002043..222cd38d 100644
--- a/Makefile
+++ b/Makefile
@@ -156,6 +156,12 @@ cscope:
 shellcheck:
 	shellcheck -P $(SRCDIR) -a $(SRCDIR)/run_tests.sh $(SRCDIR)/*/run $(SRCDIR)/*/efi/run $(SRCDIR)/scripts/mkstandalone.sh
 
+.PHONY: python-check
+python-check:
+	ruff check --no-cache $(SRCDIR)/python
+	PYTHONPATH=$(SRCDIR)/python ty check $(SRCDIR)/python
+	PYTHONPATH=$(SRCDIR)/python python3 -m unittest discover -s $(SRCDIR)/python/tests
+
 .PHONY: tags
 tags:
 	ctags -R
diff --git a/pyproject.toml b/pyproject.toml
new file mode 100644
index 00000000..92284f69
--- /dev/null
+++ b/pyproject.toml
@@ -0,0 +1,11 @@
+[tool.ruff]
+target-version = "py310"
+
+[tool.ruff.lint]
+extend-select = ["TC006", "I", "COM", "Q", "RET", "ANN401"]
+
+[tool.ty.rules]
+missing-type-argument = "error"
+
+[tool.pytest.ini_options]
+collect_imported_tests = false
diff --git a/python/.gitignore b/python/.gitignore
new file mode 100644
index 00000000..0d20b648
--- /dev/null
+++ b/python/.gitignore
@@ -0,0 +1 @@
+*.pyc
diff --git a/python/kut/__init__.py b/python/kut/__init__.py
new file mode 100644
index 00000000..e69de29b
diff --git a/python/kut/config.py b/python/kut/config.py
new file mode 100644
index 00000000..9c3397a1
--- /dev/null
+++ b/python/kut/config.py
@@ -0,0 +1,31 @@
+"""Read the build configuration."""
+
+from __future__ import annotations
+
+import os
+from pathlib import Path
+
+
+def read_config(path: str | os.PathLike[str] = "config.mak") -> dict[str, str]:
+    """Read the KEY=value assignments written by configure."""
+    path = Path(path)
+    if not path.is_file():
+        # Same message x86/run prints when config.mak is missing.
+        raise FileNotFoundError(
+            f"run ./configure && make first. See ./configure -h ({path} not found)",
+        )
+
+    values: dict[str, str] = {}
+    for lineno, raw_line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
+        line = raw_line.strip()
+        if not line or line.startswith("#"):
+            continue
+        # config.mak is unquoted KEY=value with no shell escaping, so a
+        # plain split is enough, no shlex needed.
+        key, sep, value = line.partition("=")
+        key = key.strip()
+        if not sep or not key.isidentifier():
+            raise ValueError(f"{path}:{lineno}: invalid assignment")
+        values[key] = value.strip()
+
+    return values
diff --git a/python/tests/test_config.py b/python/tests/test_config.py
new file mode 100644
index 00000000..e39cd3e1
--- /dev/null
+++ b/python/tests/test_config.py
@@ -0,0 +1,42 @@
+import tempfile
+import unittest
+from collections.abc import Generator
+from contextlib import contextmanager
+from pathlib import Path
+
+from kut.config import read_config
+
+
+class BuildConfigTest(unittest.TestCase):
+    @contextmanager
+    def config_file(self, text: str) -> Generator[Path]:
+        """Create a temporary directory with a config.mak file and yield its path."""
+        with tempfile.TemporaryDirectory() as directory:
+            path = Path(directory) / "config.mak"
+            path.write_text(text, encoding="utf-8")
+            yield path
+
+    def test_assignments(self) -> None:
+        with self.config_file("""\
+# Generated configuration.
+ARCH=arm
+ARCH_LIBDIR=arm64
+TEST_DIR=arm
+EMPTY=
+CFLAGS=-DVALUE=a=b -O2
+LITERAL=$HOME # text
+ARCH=arm64
+""") as path:
+            self.assertEqual(read_config(path), {
+                "ARCH": "arm64", "ARCH_LIBDIR": "arm64", "TEST_DIR": "arm",
+                "EMPTY": "", "CFLAGS": "-DVALUE=a=b -O2", "LITERAL": "$HOME # text",
+            })
+
+    def test_invalid_assignment(self) -> None:
+        with (self.config_file("ARCH=x86_64\ninvalid line\n") as path,
+              self.assertRaisesRegex(ValueError, r"config.mak:2: invalid assignment")):
+            read_config(path)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1


