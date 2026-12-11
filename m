Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954037;
	b=CdKSbouaKHIR0UNmtRP50eEmhoolM2L4fzdAQvRD9nbet/VKbimqNG7DXRzcSo2mMPyu
	 92tVmZ/pYYMhwgfzLIhbCdB7ar8hfMyYtCMTmBbkKpkYFgr8tzz4slwMccIzs69kdm1LG
	 MxC6eH5Oa1S6VuH5PAp6hygQtz54BGQXzvvU+5MJP+mhAe1O7CH1cofoFrf0hLBGolFLE
	 dvFRD/LqNKnrQX32gcYW9Y1EsJd/NirJVJKGBp8hAgKNzSOoGbwDO7Z1izO4ruBRnx5sR
	 7+Jz9CcafnzqzpeDS5VI/Tv2oAhKPXbqgkARgwpamPnBhrJ40dXrWHX9HfO4cDuJsJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954037;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C5RFiQ17OH0NwWPuhf85hQD159fLlKgxFx+HU8rKgHI=;
	b=sBj8wxFezVsisQInqKpO1khKTReC17ByTYlBjlB6YeA9M6/lrUURlTd3YSNRCQCmStyI
	 FmlGL/Tjf6okZRxKwBqIzqYDk2MgZxQRjuQvQ8BDbgVgXEMRCN7Df8iQD+0N+TZilLTfQ
	 SVLj/DU8fUpEc1KFd49kn0xsNyo8s3eQanlFF6peJHBmpnreKjUvb5ROx1341IIphY95l
	 /h+3F2ZI+UhglXwp63auSysb3r4rnp4OHH3IODaxENdBilvGQFqe9J4MDdiM4dZGEMTel
	 b2fls40IXR+GnGjZ0zYowqoYe0HdYPi5a5qVkHAQvgfsQwIKcTqMmPBnlk3ofXlnncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sa29vgcG;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C04606A31A;
	Fri, 11 Dec 2026 01:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sa29vgcG
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796954033; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=C5RFiQ17OH0NwWPuhf85hQD159fLlKgxFx+HU8rKgHI=;
	b=sa29vgcGlIF9FY9G9Nnh9whWOCgLrbrFupA6CJulAMOcpletrVowIIDBmGlz2fsUFXD3ldjt6iB+P2JHM0DA4xHfrqBTDZbgQ7vGp8n70r6WcWvyw8uDufO3WKAUlfbYouzKfocvMErlIVObpQaC2bCXYpdsbS+l3wsNoFpGyu8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=fuwenxin@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XGy.ZMJ_1796954032;
Received: from t50b09067.sqa.eu95.tbsite.net(mailfrom:fuwenxin@linux.alibaba.com fp:SMTPD_---0XGy.ZMJ_1796954032 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 09:53:52 +0800
From: Wenxin Fu <fuwenxin@linux.alibaba.com>
To: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Oliver Yang <oliver.yang@linux.alibaba.com>,
	Xunlei Pang <xlpang@linux.alibaba.com>,
	Wenxin Fu <fuwenxin@linux.alibaba.com>
Subject: [PATCH] KVM: SVM: Re-merge L2's MSRPM when recalculating intercepts in guest mode
Date: Fri, 11 Dec 2026 09:53:52 +0800
Message-ID: <20261211015352.332537-1-fuwenxin@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

Since commit 5a1a726e68ff ("KVM: x86: Use KVM_REQ_RECALC_INTERCEPTS to
react to CPUID updates"), the recalc after KVM_SET_CPUID2 is deferred to
vcpu_enter_guest().  KVM_SET_NESTED_STATE activates L2 from ioctl context
and defers the MSRPM merge to KVM_REQ_GET_NESTED_STATE_PAGES, which is
processed before KVM_REQ_RECALC_INTERCEPTS.  On the first KVM_RUN after a
nested state restore, the merge snapshots the "intercept everything"
msrpm01 from init_vmcb(), and the later recalc never re-merges msrpm02.
L2 then runs with a stale bitmap until the next nested VMRUN, exiting on
every MSR access that should be passed through.

On real hardware, a restored L2 exits on every WRMSR/RDMSR FS_BASE that
should be passed through, slowing MSR-intensive workloads by orders of
magnitude.  The same staleness occurs when userspace changes the MSR
filter while L2 runs.

Re-merge the MSRPM at the end of svm_recalc_intercepts() when L2 is
active, and mark VMCB_PERM_MAP dirty.  On merge failure,
force_msr_bitmap_recalc stays set so the next merge retries.  Processing
RECALC before GET_NESTED_STATE_PAGES would fix restore but not the
filter-change case, and would alter the shared x86 request order.

VMX has an analogous issue (RDPMC exiting written to the loaded vmcs02);
it will be addressed separately.

Tested with a KVM selftests-style reproducer: the spurious MSR exits
disappear with this fix.

Fixes: 5a1a726e68ff256f ("KVM: x86: Use KVM_REQ_RECALC_INTERCEPTS to react to CPUID updates")
Signed-off-by: Wenxin Fu <fuwenxin@linux.alibaba.com>
---
 arch/x86/kvm/svm/nested.c | 2 +-
 arch/x86/kvm/svm/svm.c    | 7 +++++++
 arch/x86/kvm/svm/svm.h    | 1 +
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 07554089ec05b..d83a49cfc86a7 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -292,7 +292,7 @@ int __init nested_svm_init_msrpm_merge_offsets(void)
  * is optimized in that it only merges the parts where KVM MSR permission bitmap
  * may contain zero bits.
  */
-static bool nested_svm_merge_msrpm(struct kvm_vcpu *vcpu)
+bool nested_svm_merge_msrpm(struct kvm_vcpu *vcpu)
 {
 	struct vcpu_svm *svm = to_svm(vcpu);
 	nsvm_msrpm_merge_t *msrpm02 = svm->nested.msrpm;
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b7571..1803736d4edcd 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -1133,6 +1133,13 @@ static void svm_recalc_intercepts(struct kvm_vcpu *vcpu)
 {
 	svm_recalc_instruction_intercepts(vcpu);
 	svm_recalc_msr_intercepts(vcpu);
+
+	/*
+	 * Re-merge L2's MSRPM if it was built before this recalc, e.g. the
+	 * deferred recalc processed after KVM_SET_NESTED_STATE on restore.
+	 */
+	if (is_guest_mode(vcpu) && nested_svm_merge_msrpm(vcpu))
+		vmcb_mark_dirty(to_svm(vcpu)->vmcb, VMCB_PERM_MAP);
 }
 
 static void init_vmcb(struct kvm_vcpu *vcpu, bool init_event)
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index cd3242811e430..24a699be38935 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -547,6 +547,7 @@ static inline bool vmcb12_is_intercept(struct vmcb_ctrl_area_cached *control, u3
 }
 
 void nested_vmcb02_recalc_intercepts(struct vcpu_svm *svm);
+bool nested_svm_merge_msrpm(struct kvm_vcpu *vcpu);
 
 static inline void svm_mark_intercepts_dirty(struct vcpu_svm *svm)
 {
-- 
2.43.7

