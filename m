Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812105;
	b=ucoraw4zLLW16o9hJkZssMWsC+kGGjNa1dpl2quoW1ELPQPvcbIX57EUvYjsphe1vReW
	 AS1BlXQ3X8bm+QKiRH5jdyCWr71Sg0ZaODkKr4bUx4TQD5K/9+s0g62KtZi1zgszP0RMt
	 CVZTTARLle3wkSZ1uRBXxctMHHgyQnkpmWnH9eOI3c5lypPUON5WfmE3uXc2PR/UUEmyw
	 axx0LbGXRAgCvjgIVifXzWViVhKYqQSO6XLx596O+UJmmlM1D9PkkZtjdnwNm0f08iJU6
	 GwIsxEeJeIj/+IofEmGAZxk4xuRl7anc3r6TYlO2xr209OBUHLKiBpy+g/3MMaBqOIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812105;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=9+/WFoCSUMLklkmDTbIKcYU8m6MHFVM04yrpTViAZ2Y=;
	b=pVPAClNTqy2tBoARVUPWmwaVd2cnDPou2KSJAnAW+Bj4Q7w1BzbbBxCo7Kul+g0SZQX0
	 8RFHB0NLSxA7QX5g7Y5RxB1mi8RcvnGWETaIQBU0L3Evad2S9L/m1BoW5lf5wvzReNJij
	 zT8A1iuivhqCDjbI4yAb+4bJxrI4nZgCu8/cpuz0cz9iW4h3gmmUJTqYv2BfUMTHIge6x
	 jYGtUbTzsY348ZuoJFStGPHKnC6XH7RedxHC+Cei0aqwzW1gwaMg0zdrDbXCp1As8913m
	 9pUTjsgqywyImiHgv+Qt+Asnj3w7PZSV/ySZ1dk1VMwtHvyatjLo5BcGn33Q3fT+L7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ber4ANaS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B0B606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ber4ANaS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796812105;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9+/WFoCSUMLklkmDTbIKcYU8m6MHFVM04yrpTViAZ2Y=;
	b=ber4ANaSVj4OQAulo1crOHwwp813M0/V5YUhs02fAzYrAcNKaPbxnO7puUaKwoaSxKsbds
	0qQCYkyu9T44v5ITpR1uLlXVTKZEvfS+6cBjkILSVfPQYPzAgArhp8ZDiH8zMs1drAPj1W
	lCZzhiy7BIEJXyHNtNE6ClD8MU0voG8=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-53-AvHos5CRNNS9J4LvQgTQvw-1; Wed,
 9 Dec 2026 10:28:21 +0000
X-MC-Unique: AvHos5CRNNS9J4LvQgTQvw-1
X-Mimecast-MFC-AGG-ID: AvHos5CRNNS9J4LvQgTQvw_1796812100
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C39A518009DA
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:20 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 670CF195605A;
	Wed,  9 Dec 2026 10:28:19 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: kvm@vger.kernel.org
Cc: vvishal@redhat.com
Subject: [PATCH kvm-unit-tests 0/7] Initial sample of a new harness and runner
Date: Wed,  9 Dec 2026 11:28:10 +0100
Message-ID: <20261209102817.153728-1-pbonzini@redhat.com>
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

This is an initial reimplementation of the kvm-unit-tests bash scripts
in Python.  The harness only supports listing tests, and the runner
covers simple tests (no migration, timeout, etc.) and only x86 and QEMU.
While greatly incomplete, the code is enough to run for example:

    PYTHONPATH=python/ python -m kut.harness -l
    PYTHONPATH=python/ python -m kut.run ./x86/vmexit.flat

This is basically the part whose design is more or less identical
to the bash scripts.  Everything else will have a different design,
with TAP processing moved into the runner rather than the harness; see
https://gitlab.com/bonzini/kvm-unit-tests/-/wikis/Rewriting-the-kvm-unit-tests-runner
for the rest of the plan.

Paolo


Paolo Bonzini (5):
  python: add Target class for vmm
  python: detect invalid architecture/subarchitecture
  python: add unittests.cfg reader
  python: add initial harness
  python: implement skip reason for harness

Vaibhav Vishal (2):
  python: add config.mak reader
  python: initial Python port of x86/run

 .gitlab-ci.yml                         |  12 +++
 Makefile                               |   6 ++
 pyproject.toml                         |  12 +++
 python/.gitignore                      |   2 +
 python/kut/__init__.py                 |   0
 python/kut/accel.py                    |  67 +++++++++++++++
 python/kut/config.py                   |  88 +++++++++++++++++++
 python/kut/harness/__init__.py         |  69 +++++++++++++++
 python/kut/harness/__main__.py         |  51 +++++++++++
 python/kut/harness/config.py           |  70 ++++++++++++++++
 python/kut/run/__init__.py             |  17 ++++
 python/kut/run/__main__.py             |  48 +++++++++++
 python/kut/run/x86.py                  |  60 +++++++++++++
 python/kut/vmm.py                      | 102 ++++++++++++++++++++++
 python/tests/test_config.py            |  98 ++++++++++++++++++++++
 python/tests/test_harness_config.py    | 112 +++++++++++++++++++++++++
 python/tests/test_harness_selection.py |  57 +++++++++++++
 python/tests/test_harness_skip.py      |  93 ++++++++++++++++++++
 python/tests/test_vmm.py               |  53 ++++++++++++
 19 files changed, 1017 insertions(+)
 create mode 100644 pyproject.toml
 create mode 100644 python/.gitignore
 create mode 100644 python/kut/__init__.py
 create mode 100644 python/kut/accel.py
 create mode 100644 python/kut/config.py
 create mode 100644 python/kut/harness/__init__.py
 create mode 100644 python/kut/harness/__main__.py
 create mode 100644 python/kut/harness/config.py
 create mode 100644 python/kut/run/__init__.py
 create mode 100644 python/kut/run/__main__.py
 create mode 100644 python/kut/run/x86.py
 create mode 100644 python/kut/vmm.py
 create mode 100644 python/tests/test_config.py
 create mode 100644 python/tests/test_harness_config.py
 create mode 100644 python/tests/test_harness_selection.py
 create mode 100644 python/tests/test_harness_skip.py
 create mode 100644 python/tests/test_vmm.py

-- 
2.56.1

