Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932993;
	b=YUqa4IQoP63wXyZqG8Cus4u2d9wECrvRp4gZppeLgmQZoGpJrwNpAb08S9yECJd7B/qE
	 lYBxf/THQMAxp/pzovhDY17ZZhNQBJ+c72L+LCc5xLGE7RJQEn8Eu0pSAHvGc184eExsP
	 +BWh7VwqK4iANZMRoG/Bs2w7Unql1vDoDHS5qRQrShUHlfRzy69fsndATLwQdOijDU3e3
	 TB4nSAojTcE7rzcxWd+beum6vcj5bLbvB7Tg+199nc58h+qU8VQ14R5ebFyu5SPEGH2WL
	 SlVUZcrIfjIL/X1XGbu9RbyKeZCjHZYMygiUJH/ed6p8fQ/nckNQLHDyU7MlaWbdWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6m3OfP3vfhuBkU1xPS7Q3yf6Y6JGshRyHLB8eD4M4i0=;
	b=VpRsDGCN1HLilVyPvbsj3vOdHjiSst3bYvUQykCzXRVfBARMXGQUW8yA6W6KHyhFYVO1
	 InKxlItzHhLhBtq++xdm+6C2+VrLN1bP8yl2u4vQTCTw06ACdnLjhp3a7bHzNP8bmbc6g
	 iw7K/iPy/jUP2CJyOcfcJt+oxBVItxV//YttBXzhruH6vL0UVWuvZhaT1xgZJdcKCJRUU
	 THytoW2BCy/roMwgIxN5RFDQHhZorxNYND++mRlLaWUvVF+S5KPrmqKRI9PKY8siJP5O4
	 Q3BeHbvz84VW88qUHDX9O5lsyZtzBGGzz/59KERHcsnIY392KY9Xh2rh5xaL/i68jXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDo14oUJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB15606A682;
	Thu, 10 Dec 2026 20:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDo14oUJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1891B1F00A10;
	Thu, 10 Dec 2026 20:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932993;
	bh=6m3OfP3vfhuBkU1xPS7Q3yf6Y6JGshRyHLB8eD4M4i0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YDo14oUJpoSedE6ohtM7u5TiCu0rnIQ6KNZdjyXZWEUdua7ZVGwfXa9cFeFCzVGhZ
	 sUupOB0GX8lQpTEB1TcdkB0Uy2wprCI3wh5WqweQ1MeAHYYzGcFbQEtDSMRGUnTQ2y
	 qcy4xzpOwR3XaI/5X1nsGHp7NboWOEUH2yZOtVuxMjEqAxpSIB2SC7upYH079w7V4O
	 hMhtcZnF2fp7kerfjVsonG3ZUmRJhbraYcFtRzGhHxGRsChpdczfdIRpaadMTLo1ZU
	 532B+V54Lv0O/UqH3Z74KQtjv0JwDmox3nzJ60ESmBo+gILWx7RtVq1+ZG7vZVydiC
	 Dq1bu7aOaVkRg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Nathan Tempelman <natet@google.com>,
	Peter Gonda <pgonda@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v2 4/4] KVM: SEV: Track ASID->vCPU instead of ASID->VMCB
Date: Thu, 10 Dec 2026 20:03:03 +0000
Message-ID: <20261210200303.769043-6-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200303.769043-1-yosry@kernel.org>
References: <20261210200303.769043-1-yosry@kernel.org>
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

Track the last vCPU that ran with a specific ASID on each pCPU, instead
of tracking the last VMCB. This is functionally equivalent when SEV VMs
are not using nested.

When using nested, in theory, tracking the VMCB can cause spurious ASID
flushes on nested transitions (once nested_svm_transition_tlb_flush()
stops doing that unconditionally [1]).

Tracking the vCPU conveys the intention of the code more clearly: Flush
the ASID when switching vCPUs on the same pCPU (in the same VM). It also
avoids leaving a dangling pointer to the vmcb02 if EFER.SVME is cleared.

[1] https://lore.kernel.org/kvm/20261012233638.2546339-26-yosry@kernel.org/

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/sev.c | 26 +++++++++++++-------------
 arch/x86/kvm/svm/svm.c |  2 +-
 arch/x86/kvm/svm/svm.h |  4 ++--
 3 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index be839b39b9d10..4838779bfe0fe 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -320,14 +320,14 @@ static unsigned int sev_get_asid(struct kvm *kvm)
 	return to_kvm_sev_info(kvm)->asid;
 }
 
-static void sev_clear_asid_vmcb_tracking(unsigned int asid)
+static void sev_clear_asid_vcpu_tracking(unsigned int asid)
 {
 	struct svm_cpu_data *sd;
 	int cpu;
 
 	for_each_possible_cpu(cpu) {
 		sd = per_cpu_ptr(&svm_data, cpu);
-		WRITE_ONCE(sd->sev_vmcbs[asid], NULL);
+		WRITE_ONCE(sd->sev_vcpus[asid], NULL);
 	}
 }
 
@@ -2132,7 +2132,7 @@ static void sev_migrate_from(struct kvm *dst_kvm, struct kvm *src_kvm)
 		src_vcpu->arch.guest_state_protected = false;
 	}
 
-	sev_clear_asid_vmcb_tracking(dst->asid);
+	sev_clear_asid_vcpu_tracking(dst->asid);
 }
 
 static int sev_check_source_vcpus(struct kvm *dst, struct kvm *src)
@@ -3003,10 +3003,10 @@ void sev_vm_pre_destroy(struct kvm *kvm)
 		return;
 
 	/*
-	 * Clear the ASID->VMCB tracking before destroying vCPUs, to avoid
-	 * leaving a dangling VMCB reference from the VM being destroyed.
+	 * Clear the ASID->vCPU tracking before destroying vCPUs, to avoid
+	 * leaving a dangling vCPU reference from the VM being destroyed.
 	 */
-	sev_clear_asid_vmcb_tracking(sev_get_asid(kvm));
+	sev_clear_asid_vcpu_tracking(sev_get_asid(kvm));
 }
 
 void sev_vm_destroy(struct kvm *kvm)
@@ -3324,8 +3324,8 @@ int sev_cpu_init(struct svm_cpu_data *sd)
 	if (!sev_enabled)
 		return 0;
 
-	sd->sev_vmcbs = kcalloc(nr_asids, sizeof(void *), GFP_KERNEL);
-	if (!sd->sev_vmcbs)
+	sd->sev_vcpus = kcalloc(nr_asids, sizeof(void *), GFP_KERNEL);
+	if (!sd->sev_vcpus)
 		return -ENOMEM;
 
 	return 0;
@@ -3648,14 +3648,14 @@ int pre_sev_run(struct vcpu_svm *svm, int cpu)
 	/*
 	 * Flush guest TLB:
 	 *
-	 * 1) when different VMCB for the same ASID is to be run on the same host CPU.
-	 * 2) or this VMCB was executed on different host CPU in previous VMRUNs.
+	 * 1) When a different vCPU for the same ASID is to be run on the same host CPU.
+	 * 2) When this vCPU was executed on different host CPU in previous VMRUNs.
 	 */
-	if (READ_ONCE(sd->sev_vmcbs[asid]) == svm->vmcb &&
-	    svm->vcpu.arch.last_vmentry_cpu == cpu)
+	if (READ_ONCE(sd->sev_vcpus[asid]) == vcpu &&
+	    vcpu->arch.last_vmentry_cpu == cpu)
 		return 0;
 
-	WRITE_ONCE(sd->sev_vmcbs[asid], svm->vmcb);
+	WRITE_ONCE(sd->sev_vcpus[asid], vcpu);
 	svm->vmcb->control.tlb_ctl = TLB_CONTROL_FLUSH_ASID;
 	return 0;
 }
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 9dccaecae604a..630c52edd5dbe 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -614,7 +614,7 @@ static void svm_cpu_uninit(int cpu)
 	if (!sd->save_area)
 		return;
 
-	kfree(sd->sev_vmcbs);
+	kfree(sd->sev_vcpus);
 	__free_page(__sme_pa_to_page(sd->save_area_pa));
 	sd->save_area_pa = 0;
 	sd->save_area = NULL;
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index f15e5c7243fec..dc47624dabcd6 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -382,8 +382,8 @@ struct svm_cpu_data {
 	struct vmcb *save_area;
 	unsigned long save_area_pa;
 
-	/* index = sev_asid, value = vmcb pointer */
-	struct vmcb **sev_vmcbs;
+	/* index = sev_asid, value = vcpu pointer */
+	struct kvm_vcpu **sev_vcpus;
 };
 
 DECLARE_PER_CPU(struct svm_cpu_data, svm_data);
-- 
2.56.1.987.g2ec0ab4260-goog

