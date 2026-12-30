Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660806;
	b=CnnMzGBvAGViIRU2HZZQJzgwHyrZp2j6l4uSlqEg8LYwMS8A0O7FKEH+DsVa+qhtnSn1
	 njPoyjcymcp2hWUNwFlValDwvlKlSfniqZqWi2DofWjb+xydBWs1l9rNk/s3pjUhHgcDt
	 wjveN2EcUsOqRMmo4IBmPBM/J/VeRvENcZXfrcwKgz8wDpbar4elrrAHIWh/40brBnqpy
	 ZSVHdO7JosPj6TK9KKoE7ROsBrmh0pdbyv0ZudldTESXfncLx/RJTeH57yC2UFbMzKKTQ
	 KtiwK/QgF162k065VIwIz3mVAZDa2AkQo5ZMCHRnJrfwwi8T4fGrQyqxUSTD0WVdl7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660806;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qu75wMMA+ubDy220io6fFar5uMWbKr1QQZ6U653mW5M=;
	b=Bl2BhwgmsKufsRGfZbYFK/MzaRUVfcfaMzJhjSn8wZOC59kjMYQFGDrAX6tsR3KqaDH1
	 FVI8/spDuEaNXdBkaLjszim1LpTY+SlyVkVEUQANeBJnRRu7+KKkLJS3z0o1WeOLrJaVb
	 xW6yHyYjGqDceI5BmpQy4bSzLg6R9pJvwH/GoFMQ1708kF/ib0zDLvft5Brl+Mb4P58gZ
	 ctQx5r/3aJGeLClkW4wvhEr/n7UHJiq23x1MZYQdwik2fdvTUp/GJba/BSVM0WjcWGx+F
	 u0A8a2Yms0HJ6yuxevsrkw7+8gs4yfh8suaqyUpRVHswlJxBRBTrYZfkeUZOubAwOHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccc6+7hs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4577F606A68D;
	Wed, 30 Dec 2026 20:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccc6+7hs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17421F000DB;
	Wed, 30 Dec 2026 20:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660806;
	bh=qu75wMMA+ubDy220io6fFar5uMWbKr1QQZ6U653mW5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ccc6+7hspMrUYaCueGIe8AD0wQZErjHtfrqiK/jGd8vkuIl5grTtKlEsZIF2AUa+I
	 yOR8ER7eTO8Pd8IDYDXam/nMoca6C6OZrmz/XwoA79DMK4KU3acMkQPNbF3Bvlpn/z
	 lxK+HAkHAP+ttGkl3mNQTuHOTDbSp9tzLV14H58wqZFSIH+P9Oqs4ezwUUWb7tF7Lk
	 rrM61OLF3ny7/3zEEYypYUq7gNJ9xcm5OnaM9Yfl6qxplKg+G5ed0OwJ/0iLuUvPUd
	 0MJviJbgucUD1fRRS6UV02Zy0r216Mw/kxq/QBbtIouU5bwpMrlqQtQQ4huX6g9Bv8
	 0+wseqDLfzKiQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Oliver Upton <oupton@kernel.org>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] KVM: nVMX: Sync shared PERF_GLOBAL_CTRL on nested transitions
Date: Wed, 30 Dec 2026 19:59:51 +0000
Message-ID: <20261230195953.608478-2-yosry@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230195953.608478-1-yosry@kernel.org>
References: <20261230195953.608478-1-yosry@kernel.org>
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

For a mediated vPMU, propagate global_ctrl into the active VMCS's
GUEST_IA32_PERF_GLOBAL_CTRL field on nested VM-Enter and nested VM-Exit
whenever PERF_GLOBAL_CTRL is not loaded from vmcs12.

Architecturally, when a VMCS does not load PERF_GLOBAL_CTRL on VM-Enter
or VM-Exit (i.e. VM_{ENTRY,EXIT}_LOAD_IA32_PERF_GLOBAL_CTRL is clear),
host and guest share PERF_GLOBAL_CTRL and the transition leaves it
unmodified.

With a mediated vPMU, KVM unconditionally loads PERF_GLOBAL_CTRL from
the VMCS on VM-Enter into both L1 and L2 (and zeros it on VM-Exit) so
guest counters are only enabled while running in the guest and cannot
count in the host.  Because KVM only writes GUEST_IA32_PERF_GLOBAL_CTRL
in the active VMCS when emulating a write to PERF_GLOBAL_CTRL, vmcs02
and vmcs01 are only updated across nested transitions when vmcs12 loads
PERF_GLOBAL_CTRL (and the guest vPMU exposes it).

As a result, when vmcs12 does not load PERF_GLOBAL_CTRL:

  - On nested VM-Enter, hardware loads vmcs02's stale value (or 0 on
    first entry, silently disabling all counters in L2) instead of L1's
    value.

  - On nested VM-Exit, hardware loads vmcs01's stale value (from before
    nested VM-Enter) instead of L2's up-to-date value.

This also applies to a v1 mediated vPMU, where the guest has no
PERF_GLOBAL_CTRL, yet host hardware still relies on it to gate the
guest's counters.

Opportunistically move __kvm_emulate_msr_write() out of WARN_ON_ONCE()
in both paths to avoid hiding side-effecting logic inside a WARN macro.

Fixes: d3ba32d1ff2a ("KVM: x86/pmu: Load/save GLOBAL_CTRL via entry/exit fields for mediated PMU")
Cc: stable@vger.kernel.org
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/vmx/nested.c | 40 +++++++++++++++++++++++++++++++--------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index d0e09d59c416f..5349ab95d360f 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -2718,7 +2718,9 @@ static int prepare_vmcs02(struct kvm_vcpu *vcpu, struct vmcs12 *vmcs12,
 {
 	struct vcpu_vmx *vmx = to_vmx(vcpu);
 	struct hv_enlightened_vmcs *evmcs = nested_vmx_evmcs(vmx);
+	struct kvm_pmu *pmu = vcpu_to_pmu(vcpu);
 	bool load_guest_pdptrs_vmcs12 = false;
+	int r;
 
 	if (vmx->nested.dirty_vmcs12 || nested_vmx_is_evmptr12_valid(vmx)) {
 		prepare_vmcs02_rare(vmx, vmcs12);
@@ -2838,11 +2840,21 @@ static int prepare_vmcs02(struct kvm_vcpu *vcpu, struct vmcs12 *vmcs12,
 	}
 
 	if ((vmcs12->vm_entry_controls & VM_ENTRY_LOAD_IA32_PERF_GLOBAL_CTRL) &&
-	    kvm_pmu_has_perf_global_ctrl(vcpu_to_pmu(vcpu)) &&
-	    WARN_ON_ONCE(__kvm_emulate_msr_write(vcpu, MSR_CORE_PERF_GLOBAL_CTRL,
-						 vmcs12->guest_ia32_perf_global_ctrl))) {
-		*entry_failure_code = ENTRY_FAIL_DEFAULT;
-		return -EINVAL;
+	    kvm_pmu_has_perf_global_ctrl(pmu)) {
+		r = __kvm_emulate_msr_write(vcpu, MSR_CORE_PERF_GLOBAL_CTRL,
+					    vmcs12->guest_ia32_perf_global_ctrl);
+		if (WARN_ON_ONCE(r)) {
+			*entry_failure_code = ENTRY_FAIL_DEFAULT;
+			return -EINVAL;
+		}
+	} else if (kvm_vcpu_has_mediated_pmu(vcpu)) {
+		/*
+		 * For a mediated vPMU, vmcs02.GUEST_IA32_PERF_GLOBAL_CTRL is
+		 * loaded unconditionally on VM-Enter into L2.  Propagate
+		 * global_ctrl into vmcs02 whenever PERF_GLOBAL_CTRL is not
+		 * loaded from vmcs12.
+		 */
+		vmcs_write64(GUEST_IA32_PERF_GLOBAL_CTRL, pmu->global_ctrl);
 	}
 
 	kvm_rsp_write(vcpu, vmcs12->guest_rsp);
@@ -4751,8 +4763,10 @@ static void prepare_vmcs12(struct kvm_vcpu *vcpu, struct vmcs12 *vmcs12,
 static void load_vmcs12_host_state(struct kvm_vcpu *vcpu,
 				   struct vmcs12 *vmcs12)
 {
+	struct kvm_pmu *pmu = vcpu_to_pmu(vcpu);
 	enum vm_entry_failure_code ignored;
 	struct kvm_segment seg;
+	int r;
 
 	if (vmcs12->vm_exit_controls & VM_EXIT_LOAD_IA32_EFER)
 		vcpu->arch.efer = vmcs12->host_ia32_efer;
@@ -4819,9 +4833,19 @@ static void load_vmcs12_host_state(struct kvm_vcpu *vcpu,
 		vcpu->arch.pat = vmcs12->host_ia32_pat;
 	}
 	if ((vmcs12->vm_exit_controls & VM_EXIT_LOAD_IA32_PERF_GLOBAL_CTRL) &&
-	    kvm_pmu_has_perf_global_ctrl(vcpu_to_pmu(vcpu)))
-		WARN_ON_ONCE(__kvm_emulate_msr_write(vcpu, MSR_CORE_PERF_GLOBAL_CTRL,
-						     vmcs12->host_ia32_perf_global_ctrl));
+	    kvm_pmu_has_perf_global_ctrl(pmu)) {
+		r = __kvm_emulate_msr_write(vcpu, MSR_CORE_PERF_GLOBAL_CTRL,
+					    vmcs12->host_ia32_perf_global_ctrl);
+		WARN_ON_ONCE(r);
+	} else if (kvm_vcpu_has_mediated_pmu(vcpu)) {
+		/*
+		 * For a mediated vPMU, vmcs01.GUEST_IA32_PERF_GLOBAL_CTRL is
+		 * loaded unconditionally on VM-Enter into L1.  Propagate
+		 * global_ctrl back into vmcs01 whenever L1 inherits L2's
+		 * PERF_GLOBAL_CTRL.
+		 */
+		vmcs_write64(GUEST_IA32_PERF_GLOBAL_CTRL, pmu->global_ctrl);
+	}
 
 	/* Set L1 segment info according to Intel SDM
 	    27.5.2 Loading Host Segment and Descriptor-Table Registers */
-- 
2.98.0.rc2.307.g244b56dba8-goog

