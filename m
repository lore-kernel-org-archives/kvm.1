Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107663;
	b=cKnIe9rmM77xjLoxLuYCifa9KKv7eTFu8GYaWm+1DivD1SNOBfOZ52zGSpaDlU7cDQi0
	 dJjsYhT7jBc6BjI2Zlgl9JSrfJjTaedmtm7shGvOfhp+ZVO0Jww/ZJqnmIa784lP9TCbB
	 JWOgU6SVBnx2VAJOuQL4H+slzr3CpcLPsuKki9e3rbmDqTyD/1LZOGMpnDTYQAWfuLyfu
	 g5lFPyN5wQLbw2xjugx4NiG3KyeRWT0RkfybvseIuZ1KTEn6q7Q55Ipo099V7iRI36hwh
	 +Uc5no1SxAQGMuehsqhlrL2mpryCLJdgx/QZZ3c93pRC11UlTiOmExaPt67B9fStSaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XtVrqO7e1mqPuTvd4SPEcmucaBfr0iFRcAtMr5pXHBw=;
	b=qvYGZk0+j2b4iSdySdARp1S8aHmPb4bB75wWjONaKF79FVAgUQYj7hLF1ZamtppAx8Vr
	 F5FPai6WjeKtOCgYBxGZzKZ/ztLuXnxkQBk0FVLE4wrX+o4nnNgrZ65nwO1+j2ZqdtbDI
	 Z2s7J1iaiQ7pOcDEMyHPu+Ixkw+CsiFu2vPOYHYAN00TfxqCMWT/auRgspbkMNO23OLXj
	 5MBloGbkswu2dglL5iEfm0VFE/xAvvtElVII04QNVrPpKMy+LTyPHBpuV2+p3D0VTXNJd
	 OPp409yqPmESza53LfMOn9wL5X3npYMNn76xsSmuND7/k6fUSWDDFh8ETz1tUvL8KVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJrVryI0;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B89606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 10:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJrVryI0
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d60183f9so2570674c88.1
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 02:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107662; x=1798712462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtVrqO7e1mqPuTvd4SPEcmucaBfr0iFRcAtMr5pXHBw=;
        b=HJrVryI0XDvQRPasQLY/R1T0eZ4LzfY+2CRGrAHtO57xeofXzZxcIWR/BJiWBKSNGU
         VvtC5jEjtOuA0aHIyZFrj8mxyRXUsnlJrbYFHcxOGEym1R/LCkPCIfSy6mAyCbQZfBCK
         mI311+z/Mu+vPNPLMyVKjWndzptnzSDTUdZLKaKTJqgD1TZSogapzH1rA+dyBcfsYvea
         T7WwjbqAeEzN1bmEVZoaEdT+u4ndY5qcLv5eqBTAyvbyXrYqPD9y9uU6YdX41f5A3BuF
         rdAOimkukyDf/rOoek2YZ20a5PXclN29q/VB1ltZL7SEupV/uHT57HgCwbBitoBJbDj+
         YcqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107662; x=1798712462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtVrqO7e1mqPuTvd4SPEcmucaBfr0iFRcAtMr5pXHBw=;
        b=XbrqFbol5rA101VIIG6xrMgLEXxL2Qnbgqfkcc0XDQXVatwsgCMMeY1l7Bemk7nVJD
         5KGBtntlwdNHG7EL/enbvALSSGdmzpbFn2lb/VLm4TdQlPNiDCBhge0uPmg27/kTsrZC
         BvCICN9lzsM4jAY6vU9w+k/lmw3RtZFtIPOftuFWqjFrTIJljLULxdl1ufmTum6qZ1hU
         VBDwIUyPV9u6JBg4dPvcZ/tbMnY8pk9BqGEtTc4PdImpUgTWUwfzfkvOiq7l+zhcND/h
         c0sBpbIV6GQtH5jcUICW+xd1Na5yHf0ui3qTTwSlqRJEhcxUDQEjcLfJdlFJce07Ez4z
         VFvw==
X-Forwarded-Encrypted: i=1; AL+hErH2n8k2xZFr7F4rdjviXdEXKfqDBBsc4Deag2JD8svZvAIcdd4tFGaMWAg+rMoQQn+0zIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEJLYK2uCZKLfq9CIZ3uNgZQ1+KWj2XGP4oOif09UEG8SnfQzV
	7mxwzqDqMRBtiimaGCaY9dkJEPPRI9F2rsC8cvetlNiwhLMY6z2Nlr5g
X-Gm-Gg: AZFdTZf9eYGcDGZojWgOFmdDen3zdiK23tbNVwzdsc0EBD6yIQ2HJwpyyYVAMqNm/Fh
	H77HSqZSBt8w2lep2R7YyL2QJE+XERYG0ZI2mGsFPTBGBE+VQZ1HhHN0/YWGua5AcET/n5BYRZt
	zChmVs9YliJCeAp2MF6dKg/t/gniSR4nLmXoqREYsu2Fkty3C5JbwsrfrTEybqP/+D47ef5/fYU
	pQGEjqrRrk/50kGe7qalevB1Wrp4aRBzsXlxD5C+1gZv74M3v/BCMkkVkcFw5LvHm4ZRew4pEIN
	Z9yPWwTi96/lJ7J/bpZP2AS3NBU+xQtgXHor7dM4WWJWSw/ahHtBbMrBCUk1OUqJ3HnlZAgcttf
	vYQEllHBRqceKiKJMQu6HSzKoPEgxhazMvh61n24KVtdeQYVWBWhcqIEfybcvsQYY6Pn1b/GUUD
	SLxOnKv3FnQVISSWhlaBztSUUTtgQbN/vLyZSWworGX+sWw384rvG2WRDnLWPhdCAtjZ3IEII2U
	vaARCsYQ1DVTyGpcGZwovmvezuaZ+CbZz/K8/iTNCiqeuIds+eUxHF9/Qxu9Y0iB6D8P2mNQZ+F
	anGhG/d7NRczkwJZLtc1HHf7LKlVjGnU4l2tdo6JgvXPiUvh8cwetktkGzqZRq/VI1ND4t+giWu
	KwKwv6rJzr8XoIFJ/HR4T5nYrw/FsWvIR4LieBiCq
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1c9b80913b4mr7613546c88.13.1798107661640;
        Thu, 24 Dec 2026 02:21:01 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm56681980c88.11.2026.12.24.02.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:21:01 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: anup@brainfault.org,
	atish.patra@linux.dev
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RISC-V: KVM: Don't count hardware events on firmware counters
Date: Thu, 24 Dec 2026 19:20:49 +0900
Message-ID: <20261224102049.2663606-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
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

With SBI_PMU_CFG_FLAG_SKIP_MATCH, the guest names a counter that is already
in use and KVM skips the search for a suitable one.  KVM doesn't check that
the counter can count the new event, so the guest can configure a hardware
event on a firmware counter.

The rest of the code relies on the type of the counter:

 - A stop with SBI_PMU_STOP_FLAG_RESET marks the counter as unused without
   releasing the perf event.  kvm_riscv_vcpu_pmu_deinit() then skips the
   counter, and the event outlives the vCPU.  Since commit 16b0bde9a37c
   ("RISC-V: KVM: Add perf sampling support for guests") the event has an
   overflow handler, which uses the freed vCPU.

 - A read uses the event code as index into fw_event[].  Only the codes of
   firmware events are checked when the counter is configured.  Since
   commit 99594f75b49e ("RISC-V: KVM: Fix array out-of-bounds in
   pmu_ctr_read() and pmu_fw_ctr_read_hi()") the read fails with a WARN
   instead.

Return SBI_ERR_NOT_SUPPORTED if the types of the counter and the event
don't match.  Without SKIP_MATCH they always match.

An AI assistant was used to find the bug and to write the fix.

Fixes: badc386869e2 ("RISC-V: KVM: Support firmware events")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested under QEMU: KVM now refuses the configuration, and the sbi_pmu_test and
get-reg-list selftests pass.  6.6.y and 6.12.y need a small backport.

I'll send the reproducers to the maintainers privately.

 arch/riscv/kvm/vcpu_pmu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index ea78861909..7c81d2b0aa 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -806,6 +806,13 @@ int kvm_riscv_vcpu_pmu_ctr_cfg_match(struct kvm_vcpu *vcpu, unsigned long ctr_ba
 
 	ctr_idx = array_index_nospec(ctr_idx, RISCV_KVM_MAX_COUNTERS);
 	pmc = &kvpmu->pmc[ctr_idx];
+
+	/* Firmware counters can only count firmware events */
+	if (is_fevent != (pmc->cinfo.type == SBI_PMU_CTR_TYPE_FW)) {
+		sbiret = SBI_ERR_NOT_SUPPORTED;
+		goto out;
+	}
+
 	pmc->idx = ctr_idx;
 
 	if (is_fevent) {

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
-- 
2.43.0

