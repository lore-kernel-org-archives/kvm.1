Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607518;
	b=uBpf7jZJm8iQnOpin34yGq9iey0z/FkFqFRz+20AOOQh3ZZedciA21KuXnviZgR3aLG1
	 t+NUpNDp/6sOd2Kohem9CgqTMRkzDJFYYUGQ9zVLfCV1t714EOeq0WBffqceOZemwD5sd
	 vsy5mRdF84kcJoh+16dhdQpkpmPbEqYTckTcp6wGWoIR9RU1q3bgoBehNY4A3JpI4W7CB
	 ksbbhMELS0HiRRDUF2aDgQECuIZNET++C8fbGj51cZyv1AskUPhnYy49LAirhTTKWf7S2
	 4E6pYnflDE1eUEkACy8AJa9HB+W0OAWwdmgGeXtHdmRK8PCr9vWx7sQrvzf7bO7Rp3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607518;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hZwdrA5vy/3MZji09RLZHzIcBatEMBo74Y6ZcIEpInc=;
	b=qipln6NyuKRiaSnouU7d8iNPwRFlTqlu5D2veGX9KhejT3yBgAYVi1yA6zBd6/ey2JNT
	 1LhGf+EW1H2Ng8m3dgR9EbdqO2jCNZe5FJBIl1kT+MbbRfYHO8iDmxYrc2/Zl0DNEzzRL
	 r8Xzflv/40VxWLxub42ybvh9N3RKnolQEC9sgDrtDgugLMV/K7MOEa3Zi6nt5UFBN3zke
	 Qc7xfkCoxXtBsdCLsw+cQsCSn1ROLTkjMfKaZAFdxJ4kvCz+TQ5/1hRt34F0HE9chMEHD
	 P6Undu2Al1U2Y6VfwYJFQ0ozjH2PdMXcwADBXtAiRdcJVMtqdMckGld+AkP9auujRRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BVY4K4iZ;
	arc=none smtp.remote-ip=91.218.175.159
Received: from mta0.migadu.com (out-159.mta0.migadu.com [91.218.175.159])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB00606A69A
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB00606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BVY4K4iZ
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=D3ct34B/N7v8dy2XmvAvbW/NG3wNBdvWBAtrzFFg09A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607507; v=1; x=1798212307;
 b=BVY4K4iZVE2V1Bi14pGUbez0Yb8DPyl6kAXUWkUzefGEc8G/1ozL6PxgP9mNVBQwy2HbZbZe
 OAEwHuV0xkaDwS1XACz96PVuGz3gO8I7hb13e2CyZ6bOJTiW1+ggyh9LakZV/E1Xo9VaxxsdhMZ
 XqGCsSxCCKcalx3Z3RkuF5S8=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 37bac459368fe629;
	Fri, 18 Dec 2026 15:25:06 +0000
X-Mizu-Trace-ID: 37bac459368fe629
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 5/9] riscv: sbi-sse: Test complete no-op when event is enabled but not running
Date: Fri, 18 Dec 2026 16:24:41 +0100
Message-ID: <20261218152445.465486-6-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218152445.465486-1-clement.leger@linux.dev>
References: <20261218152445.465486-1-clement.leger@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the missing sbi_sse_complete() ecall wrapper and verify in
sse_test_inject_simple(), where the event is already enabled, that
sbi_sse_complete() succeeds as a no-op and leaves the event in
ENABLED state.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 lib/riscv/asm/sbi.h | 1 +
 lib/riscv/sbi.c     | 5 +++++
 riscv/sbi-sse.c     | 6 ++++++
 3 files changed, 12 insertions(+)

diff --git a/lib/riscv/asm/sbi.h b/lib/riscv/asm/sbi.h
index 289a6a24..b41c0cab 100644
--- a/lib/riscv/asm/sbi.h
+++ b/lib/riscv/asm/sbi.h
@@ -299,6 +299,7 @@ struct sbiret sbi_sse_register(unsigned long event_id, struct sbi_sse_handler_ar
 struct sbiret sbi_sse_unregister(unsigned long event_id);
 struct sbiret sbi_sse_enable(unsigned long event_id);
 struct sbiret sbi_sse_disable(unsigned long event_id);
+struct sbiret sbi_sse_complete(void);
 struct sbiret sbi_sse_hart_mask(void);
 struct sbiret sbi_sse_hart_unmask(void);
 struct sbiret sbi_sse_inject(unsigned long event_id, unsigned long hart_id);
diff --git a/lib/riscv/sbi.c b/lib/riscv/sbi.c
index 39f6138f..fd056fca 100644
--- a/lib/riscv/sbi.c
+++ b/lib/riscv/sbi.c
@@ -92,6 +92,11 @@ struct sbiret sbi_sse_disable(unsigned long event_id)
 	return sbi_ecall(SBI_EXT_SSE, SBI_EXT_SSE_DISABLE, event_id, 0, 0, 0, 0, 0);
 }
 
+struct sbiret sbi_sse_complete(void)
+{
+	return sbi_ecall(SBI_EXT_SSE, SBI_EXT_SSE_COMPLETE, 0, 0, 0, 0, 0, 0);
+}
+
 struct sbiret sbi_sse_hart_mask(void)
 {
 	return sbi_ecall(SBI_EXT_SSE, SBI_EXT_SSE_HART_MASK, 0, 0, 0, 0, 0, 0);
diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index f6c92740..844d5929 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -625,6 +625,12 @@ static void sse_test_inject_simple(uint32_t event_id)
 	if (!sse_check_state(event_id, SBI_SSE_STATE_ENABLED))
 		goto cleanup;
 
+	/* Enabled but not running: complete must be a no-op and keep the event ENABLED */
+	ret = sbi_sse_complete();
+	sbiret_report_error(&ret, SBI_SUCCESS, "complete with enabled but not running event");
+	if (!sse_check_state(event_id, SBI_SSE_STATE_ENABLED))
+		goto cleanup;
+
 	ret = sbi_sse_hart_mask();
 	if (!sbiret_report_error(&ret, SBI_SUCCESS, "hart mask"))
 		goto cleanup;
-- 
2.55.0

