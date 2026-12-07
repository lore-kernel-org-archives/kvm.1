Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666485;
	b=Bs8Y/9+bEqRe+sEhSxPivZ2XQNIuFmDO8a0UnwRyKjVfI+J5uPE8WD7sVocXaQ+lltUz
	 ixxZF7cNCv8ZW36mlt38iowbMPT8vbvAELi31NTrIS4l7jq9wuBazXVfEigQKZxIDst/M
	 IO13SsAz9cpnudcv78Qkm4+W/jUKK+d2WFxE9fIqiUwfB02YHH8VOq5cPKb6VeTcigq7u
	 4E1SnEoT8pFnRI5oNInWsucFKBqZJGhwkQXI6RoNkPq9lSS9Rmhwqk47/3unMiz+/6FkG
	 Q4NlxwBP42356ZWZ0HrRRX/UcGW+J2QLQ43yfZ2qWTh1YybTHLqi+cPjtrWjn1Ub6AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666485;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L54ZWFq2e0uSxp8FQGjI0kT5NAvvk4zVPe/ZjHpA6c0=;
	b=2qtauJucweP6ElbrClZgS4c2meJ/oUsYw4NtAnoNoOw/4bv1+7M1fgMq+7VmrihYqDTl
	 UevJ0ZIX9pau4b67aYlgwwsWDXGUv4x1ff8BiyIygtlLeSjrr+yBkA/s0/uXEUWh8yyQH
	 ORxPo4AORoFgYpDfwCO/RX2qd5pzrUPc6BTi87xZOI6EbFOUPestKO0vwt8NM8iAotuz9
	 BrYBrllD/93jTBSxmViroAH59R44XSy5Zpc62E71IZ07iekdKsi4dqwxn7ZwRLpMu9OWI
	 bdQggU56i2/OD7+VMxZa4v06G92akaZLqKTqixS3cyI7JsWdX0/8yb6VsgIL7xtnqkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jeH59xAA;
	arc=none smtp.remote-ip=95.215.58.89
Received: from mta1.migadu.com (out-89.mta1.migadu.com [95.215.58.89])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29278606A334
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29278606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jeH59xAA
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/CRv47YNUX8UHmGiFubdCdmE2botfquvIeCDimCPP7w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666483; v=1; x=1797271283;
 b=jeH59xAAwA7fijlWorKn+dp0+hKqglTcYoj6udYFmghxzPypeH80dBh3fawFh1bSGzw1NDPH
 FfNkZyQ7jCa1RTiYuA3CK2zRgRJT+O4Tyya/0HCWg2srfKI70jTN4Vhs3UfGj8a55Y0w0ebi6db
 SRln+U3WnloWyTk5/TYN3E8Q=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d1bb3ee741edbe1a;
	Mon, 07 Dec 2026 18:01:23 +0000
X-Mizu-Trace-ID: d1bb3ee741edbe1a
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 08/11] riscv: efi: Allow ACPI boots
Date: Mon,  7 Dec 2026 19:00:14 +0100
Message-ID: <20261207180017.421875-9-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207180017.421875-1-andrew.jones@linux.dev>
References: <20261207180017.421875-1-andrew.jones@linux.dev>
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

From: Xiang W <wangxiang@iscas.ac.cn>

riscv/efi/run rejected EFI_USE_ACPI=y because CPU, timer and ISA
discovery aborted without a DT. Those paths can now walk MADT and
RHCT, so drop the early exit.

The existing runner already adds -machine acpi=off when
EFI_USE_ACPI!=y. QEMU virt defaults to ACPI enabled, so no extra
acpi=on flag is required. DT boots are unchanged: they still pass
acpi=off.

Tested with:

  EFI_USE_ACPI=y EFI_UEFI=/path/to/RISCV_VIRT_CODE.fd \
    ./riscv/efi/run riscv/riscv-brs.efi

Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 riscv/efi/run | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/riscv/efi/run b/riscv/efi/run
index b9b75440c659..a53b3a2ccb81 100755
--- a/riscv/efi/run
+++ b/riscv/efi/run
@@ -39,11 +39,6 @@ if [ ! -f "$EFI_UEFI" ]; then
 	exit 2
 fi
 
-if [ "$EFI_USE_ACPI" = "y" ]; then
-	echo "ACPI not available"
-	exit 2
-fi
-
 # Remove the TEST_CASE from $@
 shift 1
 
-- 
2.56.1

