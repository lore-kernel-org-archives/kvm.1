Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660807;
	b=vLABhJ0OQIkAMqJ7dbvDPbz5X/KOPKmeuavszGggVJ6hK66v9KWJgiByQpBce6WAyRo0
	 0LswtFfjGlkW0c3H4tslkMMk/xGyVGCChuRxKSBwKKuX2SaDsYfPIYG8WXtsIWzxOZW3q
	 dDts9Px0oqR2ZinM3nLVjCgHKJ/wREIKkuiQhyBOsJErvBTXB2du46V6KvNuA4FTJ5Gw8
	 PADlJBBJ5qCbU+4YqWYHP9DsWKEpDfRKOA7aGjx/f1b0SntrO837mbnD5u1vwUKxsFdd0
	 sZz3VUSMyaLWpGuD1zRlXZdINCQkinNKv5Op8cNbDet9TzXubf6vLG1OXC8JBvIQxVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1fiJwfMeLjlZ+CfggXfY4FempB/BGbXieg0DV0Fzh88=;
	b=XZjs8xjfItaWbuQ3YqBVozq9HG9dZR2OP3rm1UZZaJKtRPJ/BkRbd2zE44EQVtTTCs8F
	 SQqMCztrs6EBfp+iMd+KuGs87xM7apjczVp5TdcVrSGxbXFw1K1/uZmNs3A8nlRV70iic
	 mphK3AE4yVenziGPq0Cgc1LSqNoxKzpY6i1OsHK0YQKJdKsnl+5hDYIoSWo1tZWrSKLcL
	 ASrUIrRRU0swD9s7GF4CsV0rwGWsoF36Tece+3kdtNkyywwvwuvN9Q4w2TyWI0aZhgAuc
	 XERh6bK68DYXvJ61AckQ/0qacxhdJMOd4HEyFVt2CKyMSiTGJiuZst6BRL4WuifuDgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=af+ka9Yp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8252D606A6A1;
	Wed, 30 Dec 2026 20:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=af+ka9Yp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7DD31F000E8;
	Wed, 30 Dec 2026 20:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660807;
	bh=1fiJwfMeLjlZ+CfggXfY4FempB/BGbXieg0DV0Fzh88=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=af+ka9Ypu7Z8iJS6T00YQd5rx3dv4fXESNUeiMHymLQX9Poay1DC4ml1N4jR0k7Dk
	 I13S4zAaiccRU2f/ggO3gPVZKvg5RrWzf9PBDB1u6kxf+9cPqF0dAp2RJjfQMAMF7K
	 KFdOPP2yS0nFu8GcIE+YbrEZcjGAykOQGQTzC41DFGOT95qijXUc7OB1AT6RlerwzS
	 1c8QRs+NfakTq1ayJ9boPv4S6rW2CsHBJDhqTZY0Gnhw/TdJfV9a+9UG1+uPAPUNpE
	 3zoSih4SLxcdOQfxSeRxwvr5i8UKR6z4WEki2rgfaxs8oNDkcxu4v0qyQF/JGr4xOU
	 766I6JjH8jzFg==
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
Subject: [PATCH 3/3] KVM: nVMX: Restore PERF_GLOBAL_CTRL on late hardware VM-Fail
Date: Wed, 30 Dec 2026 19:59:53 +0000
Message-ID: <20261230195953.608478-4-yosry@kernel.org>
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

Stash L1's global_ctrl before entering L2 and restore it in
nested_vmx_restore_host_state() if hardware detects a VM-Fail
consistency check that KVM missed.

When the guest vPMU exposes PERF_GLOBAL_CTRL, nested VM-Enter may
update global_ctrl before entering vmcs02, either from vmcs12's guest
field or via the VM-Entry MSR-load list.  If hardware then fails
VM-Enter on vmcs02 with VM-Fail, nested_vmx_restore_host_state()
unwinds KVM's software model back to L1's pre-VM-Enter state, but
currently leaves global_ctrl clobbered with L2's value.

Unlike PAT, PERF_GLOBAL_CTRL in vmcs01 does not track L1's value without
a mediated vPMU; for an emulated vPMU, it holds host perf's mask rather
than the guest's global_ctrl.  Stash L1's global_ctrl before entering L2
and restore it after the MSR-load-list loop whenever the guest vPMU
exposes PERF_GLOBAL_CTRL, rather than gating on
VM_ENTRY_LOAD_IA32_PERF_GLOBAL_CTRL.  This avoids duplicating the
control check and also unwinds modifications from the VM-Entry MSR-load
list.

While updating the comment for pre_vmenter_cr3 in struct nested_vmx,
also fix its inaccurate "vmcs01.HOST_CR3" reference to "vmcs12's host
state".

Fixes: 71f7347025bf ("KVM: nVMX: Load GUEST_IA32_PERF_GLOBAL_CTRL MSR on VM-Entry")
Cc: stable@vger.kernel.org
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/vmx/nested.c | 26 ++++++++++++++++++++------
 arch/x86/kvm/vmx/vmx.h    |  8 +++++---
 2 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index fbb1182be8b18..27b29e8770328 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3630,14 +3630,15 @@ enum nvmx_vmentry_status nested_vmx_enter_non_root_mode(struct kvm_vcpu *vcpu,
 				    &vmx->nested.pre_vmenter_ssp_tbl);
 
 	/*
-	 * Stash L1's CR3, so that in the event of a "late" VM-Fail, i.e. a
-	 * VM-Fail detected by hardware but not KVM, KVM can unwind its
-	 * software model to the pre-VM-Entry host state.  When EPT is
-	 * disabled, GUEST_CR3 holds KVM's shadow CR3, not L1's "real" CR3,
-	 * and so simply restoring from vmcs01.GUEST_CR3 would corrupt
-	 * vcpu->arch.cr3.
+	 * Stash L1's CR3 and PERF_GLOBAL_CTRL, so that in the event of a
+	 * "late" VM-Fail, i.e. a VM-Fail detected by hardware but not KVM, KVM
+	 * can unwind the vCPU's software model to the pre-VM-Entry host state.
+	 * When EPT is disabled, vmcs01.GUEST_CR3 holds KVM's shadow CR3, not
+	 * L1's "real" CR3, and without a mediated vPMU,
+	 * vmcs01.GUEST_IA32_PERF_GLOBAL_CTRL does not track L1's MSR value.
 	 */
 	vmx->nested.pre_vmenter_cr3 = kvm_read_cr3(vcpu);
+	vmx->nested.pre_vmenter_perf_global_ctrl = vcpu_to_pmu(vcpu)->global_ctrl;
 
 	vmx_switch_vmcs(vcpu, &vmx->nested.vmcs02);
 
@@ -4943,6 +4944,7 @@ static void nested_vmx_restore_host_state(struct kvm_vcpu *vcpu)
 	struct vmx_msr_entry g, h;
 	gpa_t gpa;
 	u32 i, j;
+	int r;
 
 	vcpu->arch.pat = vmcs_read64(GUEST_IA32_PAT);
 
@@ -5038,6 +5040,18 @@ static void nested_vmx_restore_host_state(struct kvm_vcpu *vcpu)
 		}
 	}
 
+	/*
+	 * Unconditionally restore L1's stashed PERF_GLOBAL_CTRL after the
+	 * MSR-load-list loop so L1's pre-VM-Enter value is recovered whether
+	 * PERF_GLOBAL_CTRL was loaded via vmcs12's guest field or the
+	 * VM-Entry MSR-load list.
+	 */
+	if (kvm_pmu_has_perf_global_ctrl(vcpu_to_pmu(vcpu))) {
+		r = __kvm_emulate_msr_write(vcpu, MSR_CORE_PERF_GLOBAL_CTRL,
+					    vmx->nested.pre_vmenter_perf_global_ctrl);
+		WARN_ON_ONCE(r);
+	}
+
 	return;
 
 vmabort:
diff --git a/arch/x86/kvm/vmx/vmx.h b/arch/x86/kvm/vmx/vmx.h
index 144ccf31be619..43f12ed0abe62 100644
--- a/arch/x86/kvm/vmx/vmx.h
+++ b/arch/x86/kvm/vmx/vmx.h
@@ -160,11 +160,13 @@ struct nested_vmx {
 	bool preemption_timer_expired;
 
 	/*
-	 * Used to restore L1's CR3 if hardware detects a VM-Fail Consistency
-	 * Check that KVM does not, in which case KVM needs to unwind CR3 back
-	 * to its pre-VM-Enter state, NOT to vmcs01.HOST_CR3.
+	 * Used to restore L1's CR3 and PERF_GLOBAL_CTRL if hardware detects a
+	 * VM-Fail Consistency Check that KVM does not, in which case KVM needs
+	 * to unwind CR3 and PERF_GLOBAL_CTRL back to L1's pre-VM-Enter state,
+	 * NOT to vmcs12's host state.
 	 */
 	unsigned long pre_vmenter_cr3;
+	u64 pre_vmenter_perf_global_ctrl;
 
 	/*
 	 * Used to snapshot MSRs that are conditionally loaded on VM-Enter in
-- 
2.98.0.rc2.307.g244b56dba8-goog

