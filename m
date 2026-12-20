Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795650;
	b=JYGZyf8o3hqOudBFvGrV2wJs8wWEsx3+Xx4QFgAEPCBZFtMwCL18X1sypqkERFOsrXJ6
	 8RzHkPArpxlJO21xGdBMQUVWahMqVfE1zwqQ+nK9o83vh5vyX9XfVNHFmW0OC2h9DcMGN
	 wuZKY/UpaPx4hgWGPeCXBAUMW6PzIZM0uLIaL2SJsw/GTwG33OPjJkNnUpLU3PDcVG/4q
	 aco0m/picciHgejb/pjod14KZwGK5UmkxtLQMPoGHfE9UDrWbQLhjAOHJzjHZ6bDJK1jL
	 Q1p2rJ3qpvCZP04dIda61gsCKkiSaREuzxvZHOyyVWqRP17gb404GP/MyCLllyxteMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
	b=2U8LL+iuYlzZqe6eGAOppatDpODRKnoobXExE4JPrS2CSqF4mJwy0L72ku9+LHsbq/Ao
	 QOdkM2YNFaWlRc2HOUBqodOuY/baEkzWtfy1MPoX2ZwfdjWXPmmKRzz6h7CMaF6GyHbPA
	 kP0+uwcl6A+siE8cTaYBfvxvz3PnqKVwOuBhDFU4mJdWqBI0yEvPWTvwIn+HpVkMEBdra
	 dJIEcB7XP/l1GhSC7cSXTogPuo+W41MXjXYkp4WkQi2wAox0Mi4ZYXPzukbUmAJVHW2Cg
	 3kPeYwwAche1GH5OFqs39pD+1H/R10et/POSNS7q5tCLPDTfgPBFlU8pi93Jio/94wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2MVWwSa;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F1B606A33A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F1B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2MVWwSa
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92106d5371dso30197546d6.1
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 11:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795649; x=1798400449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
        b=l2MVWwSaz1dKI8b5maYeo0Ld/4CIIZYgH1j+qhtJKghqq4eMNvVAjfvLh2lhyp8x6K
         sYSS++YRFjs8egF+HYJ32fr/eevxuL89Myl8+ifLsa76pEzbxCRgAAzjdYJH2aiwsGKb
         nNAvSzxeP5+O7tgSwBXqNsSxGrtXGxrEoJlRq20BdI8rrnmbRfC704r/wRiuKyDfZx3i
         lWBEcrk/xpAQYjGPK6BkHbbKsldVYtYqXg4Yvf7QXq2FHXwqcvFCKiRU3fmIOYaPCE6t
         EOOXK7RK5Focym8MYw/0RIQu3pUrkrkRjLSeSYqekGhWUVFLTiObnCSplDNlctNadQmt
         XTHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795649; x=1798400449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
        b=KQOmOqonVwzf+9xelf10aTeE/WFx9iR6xFJik93OZDF452yvAQxRBULyaluRyG/Ykt
         p3my0CEH2SOFWtHPBM8pB0eh8kfVT3JQ7re4q4VQIkEmxszYP00kw1EwhjZZAi9GnGJm
         MTWAI56wgSM0UJ4ALbiROdNbxhBfB15WLeJkiFi2O+6T7jLwuPiDNjr5y2RJ6QZpUAMX
         gqFqjHH77PPqR+dZf0gvQT/nAYac/dWsN657Z2JjmDrOwpKSUSq4GYPyAi2vp2rNRu3M
         QHCoDy0LslqJ3nceOF4XzaBf8xIjWzd8yxulJokkD3RYEh85gwNXiqAP91SfM4JquUtQ
         1g4Q==
X-Forwarded-Encrypted: i=1; AL+hErHunBHLEwoXcgY7Cwb60SecALnSq8PnTwfSHW7h+Egoi+Hkr+jguLNKGpb+Yvyt+xtN1uI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO9TQDL1UiI+hDABoNRG3HiJQWfAlSFSTP+HvHUJ/Sq2y6fxCx
	fCnJ5afkTQTC55LN++TA4tyWmP6zGRBbhhOchM+m3vXb1dFTYNxhsQbV
X-Gm-Gg: AZFdTZd+rHgQE6nzk7tIanyDmTkS7MzpKgAt4mYpe1l8HXlNgE2g5PaFiJh4o41fx6Z
	6KzopnaMC/zxLr5IeI664ZtKEB8Pgvc210ByT/oxGeqO0tk6HZL4ac2/NGYLOSj46nocNyYS4/o
	p0MmXq39g3SpMf3HzmGiFG0lNEe+23SIxh/5CN5lr16e3K44mUoexIRDrweWovJOOwyXM8545yE
	igunmJV9eLVFNbc9zvLQXBgYq5BApr8r3I+DM0vj4Dt4nx2o7tYxtZCNJxl1B7+yzzL/cZnFAEK
	h21PrI99LkoTC/52lV+gzFgtwcnCZO2BpJ9DhkVCrvygJcRDK49gubDp9UXW/q/i6lngawQFkRh
	tcH91Na6pxLVswYqmQgxZhY69hyER6ZD0A7/qrdp6DuAkFqCQ0diFxTjekv0xba8t/00Qf+czqV
	UlSmlmVvRY/fI4nKAuoJNCGqOLl/cf4GN3cjV1WWuSN4cpLYf4OfXDCqi04jFLWwqniYtpW2khk
	xvJHAG9e3gJ2NQi8+zd5ucECC7cgBQFb3hSdw0dBgRZDFLOi90Scb7o0W8keqm0cybEXEFFTzuQ
	HBeAIpAofx5Hz401Dv15KrrOwyooVF/yyleUfNiUdkUBbyWC6buD7mnKhiypmLEmoMzkMWPKeea
	xkOaUDKNN7oh2E/9C7flXXdKBQQ==
X-Received: by 2002:ad4:5fc7:0:b0:924:877c:19b4 with SMTP id 6a1803df08f44-924877c1d2amr29385826d6.25.1797795648719;
        Sun, 20 Dec 2026 11:40:48 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm38103816d6.36.2026.12.20.11.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:47 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 22:40:36 +0300
Message-ID: <20261220194038.58967-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220194038.58967-1-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest with the pending event still set.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
svm_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.
Keep returning 1 for other non-zero results, including
X86EMUL_RETRY_INSTR for SEV-ES.

An SEV-SNP guest can take a reserved-bit NPF with PFERR_GUEST_ENC_MASK
set, e.g. for an encrypted access to a GPA whose MMIO SPTE was installed
via a shared access.  Reserved-bit NPFs are MMIO faults and emulated MMIO
is shared-only; translating PFERR_GUEST_ENC_MASK to
PFERR_PRIVATE_ACCESS for such a fault would hit
KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault().
Do not mark reserved-bit NPFs private.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..be43c6ece2c8 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,11 +2039,13 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 			return 1;
 
-		if (nrips && svm->vmcb->control.next_rip &&
+		if (!r && nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 			trace_kvm_fast_mmio(gpa);
 			return kvm_skip_emulated_instruction(vcpu);
@@ -2062,7 +2064,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 			error_code &= ~PFERR_USER_MASK;
 	}
 
-	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK))
+	/*
+	 * Reserved-bit #NPFs are MMIO faults, and emulated MMIO is
+	 * shared-only.  Do not mark them private even if the guest used an
+	 * encrypted (C-bit=1) access, i.e. even if PFERR_GUEST_ENC_MASK is
+	 * set; doing so would trip KVM_BUG_ON() in kvm_mmu_page_fault().
+	 */
+	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK) &&
+	    !(error_code & PFERR_RSVD_MASK))
 		error_code |= PFERR_PRIVATE_ACCESS;
 
 	trace_kvm_page_fault(vcpu, gpa, error_code);
-- 
2.43.0

