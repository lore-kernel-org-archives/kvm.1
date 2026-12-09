Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777954;
	b=cjVcbf1wkGRXckHjbKVtPN4ii1LavgYlNyqynrvd0lpt9s0t2LTJdI8DhVSqWTlD/OfV
	 Ay6uMtdrZJG4gmo2S0hLcxF8LWSaEqU/6Gk4gqJNWW23l4fnlyhs0maiVnbepP1J7ZJkU
	 UJGxxpJEV0vMAHf5MmhWEmpho2e4Afb7Bm7cabbirmrm4w+RZN4VvagOGVpFYnlmL8u6R
	 WCR4irQmM7S9+/tewsM9i8oPxc2WCAl9Pkc57F2xJXRTEXHMu5XvnDY/a82n2l6qpaIJl
	 yBZ8LVY4/8UNv44tIldD5Ygym8n4C45LVXfC4alw0HTLcur/mTJ41tHF38ESecGNidQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C+Hf4vWWwID3V5zwZJV1vPojUjofdrkaGqdILpLFKkQ=;
	b=3sDfSkTjSfNPaUMA0Wrsu9HZ4LAall4qdgsSY8qi14ZuSqETYg3yNocmFZyQI4hhNEL3
	 liwd33wOvetemB7X1QoJ9IiefVpTGOgxkGh9XtreOUE0jRfHrdbACWH/YNfWaUHXzVJ6v
	 MErRTFH8rE0q6jULtjdV3g9zzQLvBCbuotHnOb6CNvsl+J1s+x8Sr0Q85GyqX7DMFVmgT
	 UIjQS6Bj1zkyNK/1Hu1Rc1oBGAa3573i2zaXw+GixDveT9xnweNVXZOcP/Kvgtp8YXSUl
	 A1VYbIkf+QRrSnJmHi0+2T6WGuNrAWrLDCzPVfqzHPiCXZD2oXjc29s1FrP8nUkG4SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kq3QEkgI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BDA60A3817;
	Wed,  9 Dec 2026 00:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kq3QEkgI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937301F00A12;
	Wed,  9 Dec 2026 00:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777953;
	bh=C+Hf4vWWwID3V5zwZJV1vPojUjofdrkaGqdILpLFKkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kq3QEkgI3cp9bvjJyBCtbKh3nBQkmSw11ilu8munHAkrC0Vp7xfbt56t/2NfxtO6t
	 X56Q7SrPA3br9igs2vL17ozjYRpPLRlzp/d86Tbdtposk7D0YtZu9Pb9HfKxT6fWbi
	 oZRYesm+hLpXYjBBSV0JP5icGQWyvwAQfaIv7is4tG4pVdRKwIwAKqwyXcEH+c4g+V
	 HdHIggqJJig2IjzNUPx6/BaJaKaAZcPvMFueim9C+uCJYsJ7IyOkf7jzrLn2wd3kVe
	 d2cXjexri53VHORg+l6O4aoc4YTMA4sZNpAHhgNpbUbQwXXi4mrXqfu2r2KAGVmmUj
	 Q/4axonVK5taA==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v4 10/27] KVM: SVM: Use a static ASID per vCPU
Date: Wed,  9 Dec 2026 00:58:45 +0000
Message-ID: <20261209005902.2515312-11-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209005902.2515312-1-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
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

Switch from dynamic ASID allocation to a static per-vCPU ASID.  The
dynamic ASID allocation logic is now only effectively used when running
out of ASIDs on a CPU (uncommon on modern hardware), or switching CPUs.

The per-VMCB ASID generation is initialized to 0, which never matches the
per-CPU ASID generation (bumped every time a CPU is enabled for
virtualization). This leads to a TLB flush of the ASID on the first VMRUN,
allocating a new ASID, and bumping the per-VMCB generation to match the
per-CPU generation. The ASID remains static until one of the following:

- The vCPU runs on a new CPU, in which case KVM resets the generation of
  both VMCBs to allocate a new ASID on the new CPU.

- KVM hits the maximum ASID on a CPU and increments the per-CPU ASID
  generation, at which point all vCPUs on this CPU will allocate a new
  ASID.

- The CPU is re-enabled for virtualization (e.g. after CPU hotplug), at
  which point the per-CPU generation is bumped and all vCPUs that
  previously ran on it will allocate a new ASID.

Drop the complexity and make the ASID static for each vCPU.  This makes
SVM's handling of ASIDs closer to VMX's handling of VPIDs, and
simplifies the code. It also completely avoids full TLB flushes (i.e.
TLB_CONTROL_FLUSH_ALL_ASID) on systems with FlushByAsid.  Full flushes
previously happened when updating the generation, so not so common, but
should generally be avoided as they cause a VMRUN to invalidate the TLB
entries for other VMs as well as the host.

When a vCPU is migrated to a new physical CPU, flush the (now static)
ASID instead of allocating a new one. This might cause extra TLB flushes
when switching CPUs (compared to just using a new ASID), but odds are
that the TLB is cold on the new CPU anyway.

Static ASIDs also make the following fixes to the dynamic ASID
allocation scheme unnecessary, so drop them:

- Bumping the per-CPU generation when enabling virtualization on a CPU,
  added by commit 25f744ffa0c8 ("KVM: SVM: Bump asid_generation on CPU
  online to avoid ASID collision after hotplug").  A vCPU can no longer
  run with an ASID that is (re)assigned to another vCPU.

- Resetting the generation of both VMCBs on a CPU switch, added by
  commit bf260dc9e7b8 ("KVM: SVM: Trigger new ASID allocation in both
  VMCBs on pCPU switch") and subsequently fixed by commit d41766c45065
  ("KVM: SVM: Update tracked pCPU on pCPU switch").  An ASID is now
  owned by the same vCPU on all CPUs, so a VMCB that misses a CPU switch
  can no longer end up using an ASID owned by another vCPU on that CPU.

- Tracking a pending full flush per-CPU (i.e. flush_all_asids), added by
  commit 60d93c27859f ("KVM: SVM: Preserve TLB control (i.e. pending TLB
  flush) on failed VMRUN").  The full flush on generation wraparound was
  needed on behalf of all vCPUs on the CPU, as their ASIDs were about to
  be recycled, so it had to be tracked per-CPU instead of in the VMCB of
  the vCPU that happened to trigger the wraparound.  With static ASIDs,
  TLB flushes are only needed for the vCPU's own ASID, so tracking them in
  the VMCB is sufficient, and a pending flush in the VMCB is still
  preserved on a failed VMRUN.

As using ASIDs cannot be disabled like VPIDs, allocate a fallback ASID
to be shared by all vCPUs after running out of ASIDs (and flushed on
every vCPU run, for now).  If a fallback ASID cannot be allocated, fail
vCPU creation (for non-SEV guests), but do not fail SVM initialization,
to allow for allocating all ASIDs for SEV (if at all possible).

For SEV, the same ASID continues to be used by all vCPUs in a VM. Move
svm->asid initialization from SEV-specific VMCB initialization to vCPU
creation, such that svm->asid is always initialized on vCPU creation for
both SEV and non-SEV vCPUs. This makes the logic simpler to follow, and
makes it easier to hide it in allocate_asid() and free_asid() helpers.
Decide whether to free an ASID based on the ASID range rather than the
VM type, as an SEV VM's vCPUs may stop being SEV vCPUs (or vice versa)
as a result of SEV VM migration.

Keep the ASID initialization in sev_init_vmcb(), even though it's
already done in init_vmcb(), to handle SEV VM migration.  svm->asid is
already reinitialized on destination SEV VMs during migration before
VMCB initialization, so the ASID ends up correctly in the VMCB.
Additionally, free any existing non-SEV ASID on the destination vCPU
before overwriting it, to avoid leaking ASIDs when creating vCPUs then
migrating an SEV VM onto them. The ASID is left as-is on the source VM
vCPUs, but that is marked dead in sev_vm_move_enc_context_from() anyway.

Note: A nice side-effect is reading the min/max ASIDs once during
initialization, instead of once per-CPU.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c |  4 +-
 arch/x86/kvm/svm/sev.c    |  7 ++-
 arch/x86/kvm/svm/svm.c    | 89 ++++++++++++++-------------------------
 arch/x86/kvm/svm/svm.h    | 25 +++++++----
 4 files changed, 57 insertions(+), 68 deletions(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index d0b33ad0861e1..764f40d22a38f 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -934,9 +934,9 @@ static void nested_vmcb02_prepare_control(struct vcpu_svm *svm)
 	else
 		vmcb02->control.bus_lock_counter = 0;
 
-	/* Done at vmrun: asid.  */
+	vmcb02->control.asid = vmcb01->control.asid;
 
-	/* Also overwritten later if necessary.  */
+	/* Overwritten later if necessary.  */
 	vmcb_set_no_flush(vmcb02);
 
 	/* Use vmcb01 MMU and format if guest does not use nNPT */
diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index 3707ba70c801a..730da91665d30 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -2035,6 +2035,11 @@ static void sev_unlock_two_vms(struct kvm *dst_kvm, struct kvm *src_kvm)
 static void sev_vcpu_migrate_asid(struct vcpu_svm *dst_svm,
 				  unsigned int asid)
 {
+	/*
+	 * Free the (potentially non-SEV) ASID on the destination vCPU before
+	 * setting the new SEV ASID.
+	 */
+	free_asid(dst_svm->asid);
 	dst_svm->asid = asid;
 }
 
@@ -4890,7 +4895,7 @@ void sev_init_vmcb(struct vcpu_svm *svm, bool init_event)
 	svm->vmcb->control.misc_ctl |= SVM_MISC_ENABLE_SEV;
 	clr_exception_intercept(svm, UD_VECTOR);
 
-	svm->asid = sev_get_asid(vcpu->kvm);
+	WARN_ON_ONCE(svm->asid != sev_get_asid(vcpu->kvm));
 	svm->vmcb->control.asid = svm->asid;
 	vmcb_mark_dirty(svm->vmcb, VMCB_ASID);
 
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 15a8de2d1d076..8fbd05d101db5 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -192,6 +192,8 @@ DEFINE_PER_CPU(struct svm_cpu_data, svm_data);
 
 static DEFINE_MUTEX(vmcb_dump_mutex);
 
+kvm_tlb_tag_t fallback_asid;
+
 /*
  * Only MSR_TSC_AUX is switched via the user return hook.  EFER is switched via
  * the VMCB, and the SYSCALL/SYSENTER MSRs are handled by VMLOAD/VMSAVE.
@@ -578,15 +580,6 @@ static int svm_enable_virtualization_cpu(void)
 		return r;
 
 	sd = per_cpu_ptr(&svm_data, me);
-	/*
-	 * Bump the current asid_generation value to ensure any vCPU that
-	 * previously ran on this CPU sees a stale generation and is forced
-	 * to acquire a new ASID, preventing a latent ASID collision.
-	 */
-	sd->asid_generation++;
-	sd->max_asid = cpuid_ebx(SVM_CPUID_FUNC) - 1;
-	sd->next_asid = sd->max_asid + 1;
-	sd->min_asid = max_sev_asid + 1;
 
 	wrmsrq(MSR_VM_HSAVE_PA, sd->save_area_pa);
 
@@ -989,6 +982,8 @@ static void svm_hardware_unsetup(void)
 
 	__free_pages(__sme_pa_to_page(iopm_base), get_order(IOPM_SIZE));
 	iopm_base = 0;
+
+	kvm_destroy_tlb_tags();
 }
 
 static void init_seg(struct vmcb_seg *seg)
@@ -1241,8 +1236,8 @@ static void init_vmcb(struct kvm_vcpu *vcpu, bool init_event)
 	if (gmet_enabled)
 		control->misc_ctl |= SVM_MISC_ENABLE_GMET;
 
-	svm->current_vmcb->asid_generation = 0;
-	svm->asid = 0;
+	control->asid = svm->asid;
+	vmcb_set_flush_asid(vmcb);
 
 	svm->nested.vmcb12_gpa = INVALID_GPA;
 	svm->nested.last_vmcb12_gpa = INVALID_GPA;
@@ -1370,6 +1365,12 @@ static int svm_vcpu_create(struct kvm_vcpu *vcpu)
 		goto error_free_avic;
 	}
 
+	svm->asid = allocate_asid(vcpu);
+	if (!svm->asid) {
+		err = -EINVAL;
+		goto error_free_msrpm;
+	}
+
 	svm->x2avic_msrs_intercepted = true;
 	svm->lbr_msrs_intercepted = true;
 
@@ -1381,6 +1382,8 @@ static int svm_vcpu_create(struct kvm_vcpu *vcpu)
 
 	return 0;
 
+error_free_msrpm:
+	svm_vcpu_free_msrpm(svm->msrpm);
 error_free_avic:
 	avic_vcpu_free(vcpu);
 error_free_sev:
@@ -1412,6 +1415,8 @@ static void svm_vcpu_free(struct kvm_vcpu *vcpu)
 
 	__free_page(__sme_pa_to_page(svm->vmcb01.pa));
 	svm_vcpu_free_msrpm(svm->msrpm);
+
+	free_asid(svm->asid);
 }
 
 #ifdef CONFIG_CPU_MITIGATIONS
@@ -1935,18 +1940,6 @@ static void svm_update_exception_bitmap(struct kvm_vcpu *vcpu)
 	}
 }
 
-static void new_asid(struct vcpu_svm *svm, struct svm_cpu_data *sd)
-{
-	if (sd->next_asid > sd->max_asid) {
-		++sd->asid_generation;
-		sd->next_asid = sd->min_asid;
-		sd->flush_all_asids = true;
-	}
-
-	svm->current_vmcb->asid_generation = sd->asid_generation;
-	svm->asid = sd->next_asid++;
-}
-
 static void svm_set_dr6(struct kvm_vcpu *vcpu, unsigned long value)
 {
 	struct vmcb *vmcb = to_svm(vcpu)->vmcb;
@@ -3854,43 +3847,24 @@ static void svm_set_nested_run_soft_int_state(struct kvm_vcpu *vcpu)
 
 static int pre_svm_run(struct kvm_vcpu *vcpu)
 {
-	struct svm_cpu_data *sd = per_cpu_ptr(&svm_data, vcpu->cpu);
 	struct vcpu_svm *svm = to_svm(vcpu);
 
 	/*
 	 * If the previous VMRUN of the VMCB occurred on a different physical
-	 * cpu, mark the VMCB dirty and reset the ASID generation, as hardware's
-	 * clean bits and ASIDs are per pCPU.
-	 *
-	 * Reset the ASID generation in both VMCBs. This will lead to assigning
-	 * a new ASID now, and then again when switching to the other VMCB.
-	 * However, this is needed as the ASID is shared between the VMCBs, and
-	 * otherwise it would be possible to use an ASID allocated on one pCPU
-	 * on another, for example:
-	 * - vCPU migrates from pCPU A to pCPU B, allocates a new ASID.
-	 * - vCPU migrates back to pCPU A, and then switches the VMCB.
-	 * - The new VMCB does not detect a pCPU change and runs on pCPU A with
-	 *   the new ASID allocated on pCPU B, which is potentially used by
-	 *   another vCPU/VM.
+	 * cpu, then mark the VMCB dirty and flush the ASID, as hardware's clean
+	 * bits and TLB entries are per pCPU.
 	 */
 	if (unlikely(svm->current_vmcb->cpu != vcpu->cpu)) {
-		vmcb_mark_all_dirty(svm->vmcb01.ptr);
-		svm->vmcb01.cpu = vcpu->cpu;
-		svm->vmcb01.asid_generation = 0;
-
-		if (svm->nested.initialized) {
-			svm->nested.vmcb02.cpu = vcpu->cpu;
-			svm->nested.vmcb02.asid_generation = 0;
-			vmcb_mark_all_dirty(svm->nested.vmcb02.ptr);
-		}
+		vmcb_mark_all_dirty(svm->vmcb);
+		svm->current_vmcb->cpu = vcpu->cpu;
+		vmcb_set_flush_asid(svm->vmcb);
 	}
 
 	if (is_sev_guest(vcpu))
 		return pre_sev_run(svm, vcpu->cpu);
 
-	/* FIXME: handle wraparound of asid_generation */
-	if (svm->current_vmcb->asid_generation != sd->asid_generation)
-		new_asid(svm, sd);
+	if (unlikely(svm->vmcb->control.asid == fallback_asid))
+		vmcb_set_flush_asid(svm->vmcb);
 
 	return 0;
 }
@@ -4629,13 +4603,6 @@ static __no_kcsan fastpath_t svm_vcpu_run(struct kvm_vcpu *vcpu, u64 run_flags)
 
 	sync_lapic_to_cr8(vcpu);
 
-	if (unlikely(svm->asid != svm->vmcb->control.asid)) {
-		svm->vmcb->control.asid = svm->asid;
-		vmcb_mark_dirty(svm->vmcb, VMCB_ASID);
-	}
-	if (this_cpu_ptr(&svm_data)->flush_all_asids)
-		svm->vmcb->control.tlb_ctl = TLB_CONTROL_FLUSH_ALL_ASID;
-
 	svm->vmcb->save.cr2 = vcpu->arch.cr2;
 
 	if (guest_cpu_cap_has(vcpu, X86_FEATURE_ERAPS) &&
@@ -4725,7 +4692,6 @@ static __no_kcsan fastpath_t svm_vcpu_run(struct kvm_vcpu *vcpu, u64 run_flags)
 	}
 
 	if (!svm_is_vmrun_failure(svm->vmcb->control.exit_code)) {
-		this_cpu_ptr(&svm_data)->flush_all_asids = false;
 		vmcb_set_no_flush(svm->vmcb);
 
 		/*
@@ -5752,6 +5718,7 @@ static __init void svm_set_cpu_caps(void)
 
 static __init int svm_hardware_setup(void)
 {
+	unsigned long nr_asids;
 	void *iopm_va;
 	int cpu, r;
 
@@ -5909,6 +5876,14 @@ static __init int svm_hardware_setup(void)
 
 	kvm_caps.inapplicable_quirks &= ~KVM_X86_QUIRK_CD_NW_CLEARED;
 
+	/* Consumes max_sev_asid initialized by sev_hardware_setup() */
+	nr_asids = cpuid_ebx(SVM_CPUID_FUNC);
+	r = kvm_init_tlb_tags(nr_asids, max_sev_asid + 1);
+	if (r)
+		goto err;
+
+	fallback_asid = kvm_alloc_tlb_tag();
+
 	for_each_possible_cpu(cpu) {
 		r = svm_cpu_init(cpu);
 		if (r)
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index 11acb478cdbb0..1bbd6db3a4f18 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -26,6 +26,7 @@
 #include "regs.h"
 #include "x86.h"
 #include "pmu.h"
+#include "mmu.h"
 
 /*
  * Helpers to convert to/from physical addresses for pages whose address is
@@ -145,7 +146,6 @@ struct kvm_vmcb_info {
 	struct vmcb *ptr;
 	unsigned long pa;
 	int cpu;
-	uint64_t asid_generation;
 };
 
 struct vmcb_save_area_cached {
@@ -284,7 +284,7 @@ struct vcpu_svm {
 	struct vmcb *vmcb;
 	struct kvm_vmcb_info vmcb01;
 	struct kvm_vmcb_info *current_vmcb;
-	u32 asid;
+	kvm_tlb_tag_t asid;
 	u32 sysenter_esp_hi;
 	u32 sysenter_eip_hi;
 	uint64_t tsc_aux;
@@ -371,12 +371,6 @@ struct vcpu_svm {
 };
 
 struct svm_cpu_data {
-	u64 asid_generation;
-	u32 max_asid;
-	u32 next_asid;
-	u32 min_asid;
-
-	bool flush_all_asids;
 	bool bp_spec_reduce_set;
 
 	struct vmcb *save_area;
@@ -1067,6 +1061,21 @@ static inline struct vmcb_save_area *sev_decrypt_vmsa(struct kvm_vcpu *vcpu)
 static inline void sev_free_decrypted_vmsa(struct kvm_vcpu *vcpu, struct vmcb_save_area *vmsa) {}
 #endif
 
+extern kvm_tlb_tag_t fallback_asid;
+
+static inline kvm_tlb_tag_t allocate_asid(struct kvm_vcpu *vcpu)
+{
+	if (is_sev_guest(vcpu))
+		return sev_get_asid(vcpu->kvm);
+	return kvm_alloc_tlb_tag() ?: fallback_asid;
+}
+
+static inline void free_asid(kvm_tlb_tag_t asid)
+{
+	if (asid > max_sev_asid && asid != fallback_asid)
+		kvm_free_tlb_tag(asid);
+}
+
 /* vmenter.S */
 
 void __svm_sev_es_vcpu_run(struct vcpu_svm *svm, unsigned int flags,
-- 
2.56.1.987.g2ec0ab4260-goog

