Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666931;
	b=UaYspM6acFPEvxOJ7tHyIE8Ln0Ne6Ao0/iCrtPBmnZbGzE+kpY7esp25Z2dG7+OpjG6v
	 YxnmnQ3kKHgQwEDfL12cKQ/qNUuAKtnE/wYuhjJvUICtDIW2A+bSVApmJljin5ETgOsXK
	 Fcn1hYEsaebHCriek7Dai+XT+jrzM7rTDAjqjvFOIv9Vfmrrw4ESnx0LXdMw2XpK73ztJ
	 Y4ggLlxlbn4j92Vj4oB5ajuzWwkyjHVOYdCkgSrOrk92EOZDDiTFW+saYkxPmgCMsUzt9
	 cOGZZ5qXtku1UIAX+mPG5dg+GjJQO5mMKz2sKXiQAgvnc5tJ2rc97wbwQuBFK3PvxKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CeNt6zYQ3KAOxZX8LpjGrObUt6eAF8ZkPvoovRF8wwk=;
	b=ec0Yhl2xmh4kJFOiZIdhSw3vHkSHBD40bq1uqyRbX93Xjdpi++x7NMfUxOCdESfvxuDV
	 q4BqNVJzW0SvbVLPgOHIhCVpTCCQxqvf00KSfZ+0gF9Ny2WU8wnXByu4gdU9d0uFtUS+p
	 e5tguZ0YjsyebS18UeYvWCu3AuTGK579u6br8Upm/mGy3RAY+PVvyzzgmR+ahsAQnybvB
	 4vRH21pUAXE+t/KxfOOjYfGxosuNqnh4Ar1DFwQ6FxhwLfioTcmB1l3AS/UAplN+AvnhE
	 EVLTzZRJ1hbvqSP3uarqundN1h9bxbg+bpgv7XwIR3hwHOQXwM0j1VPpcly5YNLRWZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTpCmyzk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E30606A31D;
	Mon,  7 Dec 2026 18:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTpCmyzk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321BE1F00A10;
	Mon,  7 Dec 2026 18:08:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666930;
	bh=CeNt6zYQ3KAOxZX8LpjGrObUt6eAF8ZkPvoovRF8wwk=;
	h=From:To:Cc:Subject:Date;
	b=UTpCmyzkEMEJKh3zR1p9VNQI76wstzKMrUYd9znSksQ+YaobGxL/SZKbCGOm1oIcD
	 T+vg8boLSSdVRck+gh3w1RhpGzuS68gbOGwxTmA1RfGRyvtYvQgk9o9tUPGna8hhSk
	 /X1mcmoHZmYCsccRhppJ6ZlN6pQ28EOSD13Kdq0zHaqgGTsKEaqeX5ATN6rrtXpizD
	 Ot0G+oCoWxeL/s2lUc7yrTckl0DUGCOOZhzVWrTZnn3AcvbmNeD2uRq56snTCBwikc
	 Vpm/qDXH0WRkcF2Lk0rTpPupGH5DFLVwA02/Bdm0nrqN8mOnCG3BbhiTatzPmaIOR2
	 DtsGCCzMt88MA==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Nathan Tempelman <natet@google.com>,
	Peter Gonda <pgonda@google.com>,
	Marc Orr <marcorr@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free and VM migration
Date: Mon,  7 Dec 2026 18:08:43 +0000
Message-ID: <20261207180843.920630-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

Clear per-CPU VMCB pointers for an ASID in sev_vmcbs[] when a vCPU is
freed or when an SEV VM is migrated, not just when freeing an ASID.

SEV tracks last used VMCB per ASID per pCPU in sev_vmcbs[], to flush the
ASID when switching vCPUs from the same VM on the same pCPU (as they all
use the same ASID).  When an SEV VM is destroyed, sev_asid_free() frees
the ASID and clears all the VMCB pointers in sev_vmcbs[] on all pCPUs.

However, when an SEV VM is mirrored (via
KVM_CAP_VM_COPY_ENC_CONTEXT_FROM) or migrated (via
KVM_CAP_VM_MOVE_ENC_CONTEXT_FROM), the VMCBs can be freed but not the
ASID. This leaves dangling pointers to freed VMCBs in sev_vmcbs[]. If
the same freed page is re-allocated as a VMCB, the tracking could miss
that the ASID is now used for a new vCPU, leading to a new VM using
stale TLB entries of an old one.

Refactor clearing sev_vmcbs[] for a specific ASID out of
sev_asid_free(), and call it in the vCPU teardown path. This covers the
mirroring case, since the source VM remains alive and attached to the
ASID after mirroring, so cleaning up the VMCB pointers can only be done
when the mirror VM is destroyed. Note that clearing has to be done for
each vCPU destruction, not on VM destruction, as that would leave a
window between the VMCB being freed and the dangling pointers being
cleared.

For the migration case, clear all VMCB pointers for the ASID right away
as the ASID is detached from the source VM during migration, so it
cannot wait until vCPU destruction.

Since sev_vmcbs[] can now be written/read concurrently from remote CPUs,
use READ_ONCE()/WRITE_ONCE() for accesses.

Note that resetting the tracked VMCB pointers is always safe. It can
cause extra TLB flushes, but never missing a flush.

Fixes: 54526d1fd593 ("KVM: x86: Support KVM VMs sharing SEV context")
Fixes: b56639318bb2 ("KVM: SEV: Add support for SEV intra host migration")
Cc: stable@vger.kernel.org
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/sev.c | 36 ++++++++++++++++++++++++++----------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index f91a477fbbbbb..d71856b8d3235 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -320,19 +320,30 @@ static unsigned int sev_get_asid(struct kvm *kvm)
 	return to_kvm_sev_info(kvm)->asid;
 }
 
-static void sev_asid_free(struct kvm_sev_info *sev)
+static void __sev_clear_asid_vmcb_tracking(unsigned int asid, struct vmcb *vmcb)
 {
 	struct svm_cpu_data *sd;
 	int cpu;
 
+	for_each_possible_cpu(cpu) {
+		sd = per_cpu_ptr(&svm_data, cpu);
+		if (!vmcb || READ_ONCE(sd->sev_vmcbs[asid]) == vmcb)
+			WRITE_ONCE(sd->sev_vmcbs[asid], NULL);
+	}
+}
+
+static void sev_clear_asid_vmcb_tracking(unsigned int asid)
+{
+	__sev_clear_asid_vmcb_tracking(asid, NULL);
+}
+
+static void sev_asid_free(struct kvm_sev_info *sev)
+{
 	mutex_lock(&sev_bitmap_lock);
 
 	__set_bit(sev->asid, sev_reclaim_asid_bitmap);
 
-	for_each_possible_cpu(cpu) {
-		sd = per_cpu_ptr(&svm_data, cpu);
-		sd->sev_vmcbs[sev->asid] = NULL;
-	}
+	sev_clear_asid_vmcb_tracking(sev->asid);
 
 	mutex_unlock(&sev_bitmap_lock);
 
@@ -2128,6 +2139,8 @@ static void sev_migrate_from(struct kvm *dst_kvm, struct kvm *src_kvm)
 		src_svm->vmcb->control.vmsa_pa = INVALID_PAGE;
 		src_vcpu->arch.guest_state_protected = false;
 	}
+
+	sev_clear_asid_vmcb_tracking(dst->asid);
 }
 
 static int sev_check_source_vcpus(struct kvm *dst, struct kvm *src)
@@ -3568,12 +3581,15 @@ void sev_es_unmap_ghcb(struct vcpu_svm *svm)
 
 void sev_free_vcpu(struct kvm_vcpu *vcpu)
 {
-	struct vcpu_svm *svm;
+	struct vcpu_svm *svm = to_svm(vcpu);
 
-	if (!is_sev_es_guest(vcpu))
+	if (!is_sev_guest(vcpu))
 		return;
 
-	svm = to_svm(vcpu);
+	__sev_clear_asid_vmcb_tracking(sev_get_asid(vcpu->kvm), svm->vmcb01.ptr);
+
+	if (!is_sev_es_guest(vcpu))
+		return;
 
 	/*
 	 * If it's an SNP guest, then the VMSA was marked in the RMP table as
@@ -3634,11 +3650,11 @@ int pre_sev_run(struct vcpu_svm *svm, int cpu)
 	 * 1) when different VMCB for the same ASID is to be run on the same host CPU.
 	 * 2) or this VMCB was executed on different host CPU in previous VMRUNs.
 	 */
-	if (sd->sev_vmcbs[asid] == svm->vmcb &&
+	if (READ_ONCE(sd->sev_vmcbs[asid]) == svm->vmcb &&
 	    svm->vcpu.arch.last_vmentry_cpu == cpu)
 		return 0;
 
-	sd->sev_vmcbs[asid] = svm->vmcb;
+	WRITE_ONCE(sd->sev_vmcbs[asid], svm->vmcb);
 	svm->vmcb->control.tlb_ctl = TLB_CONTROL_FLUSH_ASID;
 	return 0;
 }

base-commit: c1b9315f601c33327f94f1bd104b88265432421d
-- 
2.56.1.987.g2ec0ab4260-goog

