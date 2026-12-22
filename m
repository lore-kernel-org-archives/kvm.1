Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945605;
	b=wTQL+dl/eVf9b0MRyzdJdOlVelUPo/ycyCYoaNifvRkxFSn5GWLXT5I3uPcmeypqtWlw
	 W2zwE+2HPhNqVDKaauuIQxV9pdXqojORnCE+XRwtVoIdxKBmPMthqgz4yFlGymQvmsyuR
	 tIDtV9yxIWjfWylayQU/ExUj7VD+86u6gvjgHiv4Ng+ms5E0JDjDVugoq4oRji1wIdDTy
	 jSwRgLJJ/7GnLYkxGkS9YnEyTr4eimjLGcD3IppubaQRRnL89GywcOZ79Z3BU9N6lYB0H
	 95vtDZL1LGtmo1glmZNrTezbmNkxkrKMJzwVOmOpHes89P2gQ24uIfRFENe+b2KCPFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945605;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0WWN+7+rrhiDgFPwgl+pOUulCRUD5QfaePhO6dPRICQ=;
	b=lBh9BMR4ckfpGLoC8/Uu1iBfYyTNoqtXGaKpMEEzfR0zYfBelmwEa59AzSWgVT+Yac3T
	 f3oWRXubEu9R6ZeLq3QvKzc8ixHRuGqHcPVmP3FZSc7qWacmogYP6fBnbvUpwgjuJgpqT
	 Y6OrG4cvOV9JiZ0xnKt6AzxgEUCbJ6WuOOz5O6j8rPJsy/C6eYlMZaIBIR098+bHWc9iD
	 fQu8xt0HdjekQKCWClUmC/aZCsf+tn8QyWnQrIpNDsS/qvXKNXvRAScp2cEzFEFTyB2CO
	 18/fY/a42+PsDD+cHHDwS7l+qzjy4TVG1SDkkzstBNSwQKQL9MqNOE1yoHYb9fZJOlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KeMq9sLy;
	arc=none smtp.remote-ip=95.215.58.232
Received: from mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD04606A334
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 13:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD04606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KeMq9sLy
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=no1VtvkV+Vs1uQhQ3uRaIjhloLZxLRkrof1OV5YoMDo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797945602; v=1; x=1798550402;
 b=KeMq9sLyRhpln8sxnSEQl0/wVL+BmC1Un3geyB6eAoOdIKCxb7+6ZDr3lcZ4L5iTRzLnPNz0
 IUvLMpY5GLC3OI+hdA8SLTozjH9NEqYPASqAVpR0rNTRCQ+nsVQfELySlS7nq+M5io4NwFmBt6H
 ZF2E2RaEbgCYDuJOkD+zf4Hk=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f39b2a58b523b89a;
	Tue, 22 Dec 2026 13:20:02 +0000
X-Mizu-Trace-ID: f39b2a58b523b89a
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: zhaotianrui@loongson.cn,
	maobibo@loongson.cn,
	chenhuacai@kernel.org
Cc: kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	kernel@xen0n.name,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] LoongArch: KVM: Reject ONE_REG access to GSTAT and GINTC
Date: Tue, 22 Dec 2026 21:19:47 +0800
Message-ID: <20261222131947.1014513-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: Tao Cui <cuitao@kylinos.cn>

KVM reuses the guest CSR slots for GSTAT and GINTC to save and
restore Root.GSTAT and Root.GINTC during vCPU context switches.

Neither CSR is registered in kvm_init_gcsr_flag(), so their flags
default to zero.  Since _kvm_getcsr() and _kvm_setcsr() only reject
CSRs marked with INVALID_GCSR, userspace can read and overwrite
both slots through KVM_GET_ONE_REG and KVM_SET_ONE_REG.

On the next vCPU load, KVM writes the userspace-supplied values to
the corresponding Root CSRs.

For GSTAT, this can leave the hardware GID inconsistent with the
VPID assigned by KVM, since __kvm_check_vpid() only updates the
GID when assigning a new VPID.  For GINTC, direct writes bypass
the masking applied when setting ESTAT, which only updates the
virtual interrupt pending bits in GINTC.

Mark both slots with INVALID_GCSR to reject direct userspace
access.  KVM's internal accesses to these slots do not consult the
flag table, and guest CSR emulation only checks SW_GCSR.

Fixes: 1f4c39b9892e ("LoongArch: KVM: Implement vcpu load and vcpu put operations")
Fixes: aac656857e9f ("LoongArch: KVM: Move host CSR_GSTAT save and restore in context switch")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---

Tested on a Loongson 3A6000 running next-20261221.

Verified that KVM_GET_ONE_REG and KVM_SET_ONE_REG succeed for
GSTAT and GINTC before the fix and fail with EINVAL afterwards.
Access to GCFG and CRMD is unchanged.  A KVM guest also booted
with identical serial output before and after the fix.

 arch/loongarch/kvm/main.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/arch/loongarch/kvm/main.c b/arch/loongarch/kvm/main.c
index fb3dc8237499..7b7f0fca5bf4 100644
--- a/arch/loongarch/kvm/main.c
+++ b/arch/loongarch/kvm/main.c
@@ -39,15 +39,28 @@ static inline void set_gcsr_hw_flag(int csr)
 		gcsr_flag[csr] |= HW_GCSR;
 }
 
+static inline void set_gcsr_invalid_flag(int csr)
+{
+	if (csr < CSR_MAX_NUMS)
+		gcsr_flag[csr] |= INVALID_GCSR;
+}
+
 /*
- * The default value of gcsr_flag[CSR] is 0, and we use this
- * function to set the flag to 1 (SW_GCSR) or 2 (HW_GCSR) if the
- * gcsr is software or hardware. It will be used by get/set_gcsr,
- * if gcsr_flag is HW we should use gcsrrd/gcsrwr to access it,
- * else use software csr to emulate it.
+ * SW_GCSR and HW_GCSR identify guest CSRs emulated in software
+ * and implemented in hardware, respectively.  Unregistered CSR
+ * slots remain accessible through ONE_REG unless explicitly
+ * marked with INVALID_GCSR.
  */
 static void kvm_init_gcsr_flag(void)
 {
+	/*
+	 * KVM uses these slots to save and restore Root.GSTAT and
+	 * Root.GINTC during vCPU context switches.  Keep them
+	 * inaccessible through ONE_REG.
+	 */
+	set_gcsr_invalid_flag(LOONGARCH_CSR_GSTAT);
+	set_gcsr_invalid_flag(LOONGARCH_CSR_GINTC);
+
 	set_gcsr_hw_flag(LOONGARCH_CSR_CRMD);
 	set_gcsr_hw_flag(LOONGARCH_CSR_PRMD);
 	set_gcsr_hw_flag(LOONGARCH_CSR_EUEN);
-- 
2.53.0

