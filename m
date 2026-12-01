Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167300;
	b=mTJZbCnxd2hffduXLgLCtlb+i3XqCaypR6CBix3KxWUv6EKaBsvWK3h4xrHbPv1NNZ0Q
	 Z9WV4KP+GD48TIg2BWQMO4hWavNFcssE9s//XmI78YHIyHSOIKd48ahh2ghwCpzEVYQ0q
	 jEUVVBOHSX0/BXnm6joQMBCzWXEYxCFyfF6cN23dl9L8m/kTxnMzKyFHpY+paDK+NZBJq
	 TKfOS2Xv8pkamC0vaPdKT3LJYj8undmGSGIvMl1bo4JaAavJ1Uar8JDZQwmMcYZBsOWSJ
	 HjyVYu9qjogVYerWmHoy/2+nFCYltzcRsU81LP6WjmHz5KkaQg7TNn4KSKPBmp88Law==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WtM++zYSZT1hT3MFWlB2Vh0S33xzmFUifAXUDcaCQko=;
	b=gUbw6nPerpCKdjBl+cKeXXbDkBNo/xEbsezeMFc+RwrIoYJ7fyux0RgS9ARxkSK4B6Ko
	 nBlhhX81qPEYW23rWPYoWu2vaEXtQOuKskJpLYCF/MsDLAjPNEho7LnmeGp3SIF+7lQl8
	 De83TkaVsscAXvJ7bVJ91a7a9lEZ7W4JMelFCRmhVXfSH17qypnDFTDfzHc9ECPCx6XRF
	 bmxAOcZh+D0Azc6rXQIE5Ng6ATbN6TyVbvbtC13J8oR2BlhW9hKYqSiwqjT1k//Kx+5zU
	 GCUL48z4D5S5EjDZVOUqRhF/aRzgRDuzRR5NT3tIRWA4NjYF6H7B54R/82JHxlqCvAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hYul5+sN;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE1B60A2623
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 23:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE1B60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hYul5+sN
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b53bfc9534so5580429c88.0
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 15:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796167299; x=1796772099; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtM++zYSZT1hT3MFWlB2Vh0S33xzmFUifAXUDcaCQko=;
        b=hYul5+sNzjxdv3J3V+LoGRoqQctxSHupPSj8hbB6xN9JzcpQZhMuJW9hBGE6EkG4P6
         S7NwPNcPzxTRarxc4j5dk3CyVDydvZ74duLj/895/IrOHw6AVV1zwy57qmHzPRBmdhsf
         /r1+kUW2dM2z5sv1EkIq+L0xNgZ+Ag+PzGAHWFjEH6T1qXky2ivf9dzyUQ0RW3KXxK//
         Dmqeq9+EL3JPrpk4w/hxJQCXUIV9SLvc4Ze+gofFTOPqP/u/3tr59KkQGJa8kOHFcie1
         g0c2ng70xu5bBxsEMtL67GdPVT+jslph4Rrxdohz9+nERqsCRzch5tMNorIfkwi1A45B
         07Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167299; x=1796772099;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtM++zYSZT1hT3MFWlB2Vh0S33xzmFUifAXUDcaCQko=;
        b=XuPcp2SvsuarHX0bnYd4VpUdKqLqUxQ8BFKMGcjwFAp3TvcpXf7yrqB07dDnfoNn+4
         N8CBxv0ksZt9YK8scJSve1okgn5ZrR7K+2p1E2GDWmFmWrmL5JaaGFJ/ExLHI7yWP4pU
         Nh7Iiqfmb1UA4PIzPj2MMAu4PyDoq58tMQ+dzJLRprGTFst2o6+c5w0wDPKeD2yxVBBD
         hQ7v5KtKwyJ8C0ssrNKBg2Tlhryvh1bNflFYsniOpzTpttLy/vRtoIF9Y0u5Xs91dcPJ
         rNL9I+hAM4nIGGL6nRclw8ngJaFmp2725/eUCmBEd2eRakxyYvrtYQDHKC/loL9CzR8Q
         R4XA==
X-Forwarded-Encrypted: i=1; AL+hErGhoMUJ09Qz2p7xMRXqPwl5HJba4c8ftct74IwFHu3B1oMTYQ7zd6i1aq2WflsnxatQHK4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8T5E8ckwSpQ91bxUNFwyLIg/Y1fnQyOX6njJkPAQ1RXcJqdv4s
	293Nrdqtvf38R5UUqdW6umWrEsrqItgR9LVl3ZBB1XTpl1ssx6GT3fHpQ7+jmkaCWb7NqpZSnQ8
	rY5A0OuzgYQ==
X-Received: from dlah1.prod.google.com ([2002:a05:701b:2601:b0:1b5:1d0c:b35a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:3c0c:b0:149:1b5b:1f25
 with SMTP id a92af1059eb24-1b55688bbeemr30761873c88.15.1796167298560; Tue, 01
 Dec 2026 15:21:38 -0800 (PST)
Date: Tue,  1 Dec 2026 15:21:05 -0800
In-Reply-To: <20261201232116.1988791-1-irogers@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201232116.1988791-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261201232116.1988791-6-irogers@google.com>
Subject: [RFC PATCH 05/16] KVM: arm64: Implement kvm_arch_vcpu_get_ip_gpa()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Marc Zyngier <maz@kernel.org>, Alexei Starovoitov <ast@kernel.org>, linux-perf-users@vger.kernel.org, 
	kvm@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Implement kvm_arch_vcpu_get_ip_gpa() on arm64 so PERF_SAMPLE_HOST_IP
translates the guest PC to a guest physical address using non-faulting
guest memory reads.

Parameterize the Stage-1 translation walk in at.c with a non-faulting
guest read mode backed by kvm_vcpu_read_guest_nofault() and use
__kvm_translate_va() to translate the guest PC with execute permission
checks (including LPA2, contiguous mappings, S1PIE, and S1POE),
returning INVALID_GPA under pKVM or nested Stage-2.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm64/include/asm/kvm_nested.h |  2 ++
 arch/arm64/kvm/arm.c                | 38 ++++++++++++++++++++++++++++
 arch/arm64/kvm/at.c                 | 39 ++++++++++++++++++-----------
 3 files changed, 65 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_nested.h b/arch/arm64/include/asm/kvm_nested.h
index 27ec73da02c6..4e94b57d21e3 100644
--- a/arch/arm64/include/asm/kvm_nested.h
+++ b/arch/arm64/include/asm/kvm_nested.h
@@ -396,6 +396,8 @@ struct s1_walk_info {
 	bool	     		s2;
 	bool			pa52bit;
 	bool			ha;
+	bool			nofault;
+	bool			insn_fetch;
 };
 
 struct s1_walk_result {
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a148e80d0aef..98563c3bbec3 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -983,6 +983,44 @@ unsigned long kvm_arch_vcpu_get_ip(struct kvm_vcpu *vcpu)
 {
 	return *vcpu_pc(vcpu);
 }
+
+gpa_t kvm_arch_vcpu_get_ip_gpa(struct kvm_vcpu *vcpu)
+{
+	struct s1_walk_result wr = {};
+	struct s1_walk_info wi = {
+		.nofault = true,
+		.insn_fetch = true,
+	};
+	u64 va = *vcpu_pc(vcpu);
+
+	if (kvm_vm_is_protected(vcpu->kvm))
+		return INVALID_GPA;
+
+	if (vcpu_mode_is_32bit(vcpu)) {
+		if (vcpu_has_nv(vcpu) &&
+		    (__vcpu_sys_reg(vcpu, HCR_EL2) &
+		     (HCR_EL2_VM | HCR_EL2_DC | HCR_EL2_TGE)))
+			return INVALID_GPA;
+		if (vcpu_read_sys_reg(vcpu, SCTLR_EL1) & SCTLR_ELx_M)
+			return INVALID_GPA;
+		return va & GENMASK_ULL(31, 0);
+	}
+
+	if (is_hyp_ctxt(vcpu))
+		wi.regime = vcpu_el2_e2h_is_set(vcpu) ? TR_EL20 : TR_EL2;
+	else
+		wi.regime = TR_EL10;
+	wi.as_el0 = !vcpu_mode_priv(vcpu);
+
+	if (__kvm_translate_va(vcpu, &wi, &wr, va))
+		return INVALID_GPA;
+	if (wi.s2)
+		return INVALID_GPA;
+	if (wi.as_el0 ? !wr.ux : !wr.px)
+		return INVALID_GPA;
+
+	return wr.pa;
+}
 #endif
 
 static void kvm_init_mpidr_data(struct kvm *kvm)
diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 30d8f062b2c2..f7cfa1793b16 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -274,10 +274,13 @@ static int setup_s1_walk(struct kvm_vcpu *vcpu, struct s1_walk_info *wi,
 		goto addrsz;
 
 	tbi = (wi->regime == TR_EL2 ?
-	       FIELD_GET(TCR_EL2_TBI, tcr) :
+	       (FIELD_GET(TCR_EL2_TBI, tcr) &&
+		(!wi->insn_fetch || !FIELD_GET(TCR_EL2_TBID, tcr))) :
 	       (va55 ?
-		FIELD_GET(TCR_TBI1, tcr) :
-		FIELD_GET(TCR_TBI0, tcr)));
+		(FIELD_GET(TCR_TBI1, tcr) &&
+		 (!wi->insn_fetch || !(tcr & TCR_TBID1))) :
+		(FIELD_GET(TCR_TBI0, tcr) &&
+		 (!wi->insn_fetch || !(tcr & TCR_TBID0)))));
 
 	if (!tbi && (u64)sign_extend64(va, 55) != va)
 		goto addrsz;
@@ -433,7 +436,10 @@ static int kvm_read_s1_desc(struct kvm_vcpu *vcpu, u64 pa, u64 *desc,
 	u64 val;
 	int r;
 
-	r = kvm_read_guest(vcpu->kvm, pa, &val, sizeof(val));
+	if (wi->nofault)
+		r = kvm_vcpu_read_guest_nofault(vcpu, pa, &val, sizeof(val));
+	else
+		r = kvm_read_guest(vcpu->kvm, pa, &val, sizeof(val));
 	if (r)
 		return r;
 
@@ -481,6 +487,9 @@ static int walk_s1(struct kvm_vcpu *vcpu, struct s1_walk_info *wi,
 		ipa = baddr | index;
 
 		if (wi->s2) {
+			if (wi->nofault)
+				return -EOPNOTSUPP;
+
 			ret = kvm_walk_nested_s2(vcpu, ipa, &s2_trans);
 			if (ret == -EAGAIN)
 				return ret;
@@ -580,17 +589,19 @@ static int walk_s1(struct kvm_vcpu *vcpu, struct s1_walk_info *wi,
 		new_desc |= PTE_AF;
 
 	if (new_desc != desc) {
-		if (wi->s2 && !kvm_s2_trans_writable(&s2_trans)) {
-			fail_s1_walk(wr, ESR_ELx_FSC_PERM_L(level), true);
-			return -EPERM;
-		}
+		if (!wi->nofault) {
+			if (wi->s2 && !kvm_s2_trans_writable(&s2_trans)) {
+				fail_s1_walk(wr, ESR_ELx_FSC_PERM_L(level), true);
+				return -EPERM;
+			}
 
-		ret = kvm_swap_s1_desc(vcpu, ipa, desc, new_desc, wi);
-		if (ret == -EAGAIN)
-			return ret;
-		if (ret) {
-			fail_s1_walk(wr, ESR_ELx_FSC_SEA_TTW(level), false);
-			return ret;
+			ret = kvm_swap_s1_desc(vcpu, ipa, desc, new_desc, wi);
+			if (ret == -EAGAIN)
+				return ret;
+			if (ret) {
+				fail_s1_walk(wr, ESR_ELx_FSC_SEA_TTW(level), false);
+				return ret;
+			}
 		}
 
 		desc = new_desc;
-- 
2.56.1.915.g69d5ec7298-goog

