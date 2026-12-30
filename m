Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660807;
	b=5Zcfayv73uyqgr9LSHXrgsUhsMxmB4ngRLshWn4RzTVkp8Hr5M9P5H7a22C7abIPVSrK
	 d+qGD7bB3fJziT1Jr5oFqg8tY2V7pnvGexwsiKsmSIsItwK3x+EpusAoEenY5EdSpSy/p
	 uV43bJ8EcS65c+JtslCPTL4QTR5z7pmIN6tA1bKbvRffZ601Zuvk57zdIfGzAY20rK5XI
	 vU0EZxHIQncQFqqigN19Cq+LiYGyMgc30yeF48b/mzaUCX4lBWXJnGvxc/cOIyHYokhwG
	 mfrQDoxOn/JxDnrw198or5g/FiJayFeHzFRcU17tVj1SQDoEwU5d8pClAMXa+ADCAHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=R0zqv9GOk9vBOwc+YOsOsRVcSPlF+o7+PnF4NPXOluU=;
	b=w6PQFGXdQQgjtxG1b7yXHCbuj5ori1EO6p1j4RVXwLk890clJrg4vC2SUd3j6m/ysv3r
	 tBR0I/gkcFUWha25st9bg9ZEEJ+4KPzW3v9tkHbxbg16/CsOLg980NShjMJnW0HSAmgHA
	 n8yOKEeTIL3gftlq2FXaoNpy48SFfpHt6YnRLXVdaQyiyuauGu45TBBYkaVzG3EAKLPym
	 jC7qTC4lPuV5LY4UKaIT18rDvinFYgmk+bUBdcFbo5556z8a41O+TUdyWaauOAOKJaQSo
	 BcbvNAjgDWID/r7dPXKsPdvtYxZY8sisUgLJTPYTSSo9a69lZpej0P+FeFSeA7nazkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACHBVZ55;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFA8606A6A2;
	Wed, 30 Dec 2026 20:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACHBVZ55
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AAFF1F000E4;
	Wed, 30 Dec 2026 20:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660806;
	bh=R0zqv9GOk9vBOwc+YOsOsRVcSPlF+o7+PnF4NPXOluU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ACHBVZ55rIYvLR1p3Xmjy3+o58Ch3XsbpZmhWQNw7aCXb0w4vLAX0ZU1A+Hbwk2Kb
	 Dgj5rn3eZ1jcAWJYGXRa8HMn89LuGdEb09RkGDENR5yFckc+w/TSBQcTCgNNMpj4mW
	 DXkkRShyraLoN//B44Fb1uZnFdlJp0TYBMe2pLgfHofzst2Li7OSLvzr+Xo6X9Pn75
	 +EgC/5mbMbGjjaQjPcig1sJ2JROeuHsmlgAi1kLsErUd0ubZq5Pl+teP1ljYAKSz1N
	 1HHmEV3PVsVltcsZgSAb5w9Rx0AEj3alGoGcefZeWOAie0TywKLYVYkIK/nz/QLeDV
	 8cdWrATwR9MzQ==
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
Subject: [PATCH 2/3] KVM: nVMX: Load PERF_GLOBAL_CTRL from vmcs12 only on VM-Enter
Date: Wed, 30 Dec 2026 19:59:52 +0000
Message-ID: <20261230195953.608478-3-yosry@kernel.org>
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

Load PERF_GLOBAL_CTRL from vmcs12 in prepare_vmcs02() only on an
emulated nested VM-Enter, when from_vmentry is true.

On KVM_SET_NESTED_STATE, L2's PERF_GLOBAL_CTRL is saved and restored via
KVM_{GET,SET}_MSRS.  Because KVM does not sync L2's MSR writes back to
vmcs12, vmcs12->guest_ia32_perf_global_ctrl can be stale and loading it
unconditionally overwrites L2's restored value if userspace restores
MSRs before nested state.  Skipping it when from_vmentry is false also
ensures a mediated vPMU falls through and propagates global_ctrl into
vmcs02.

Unlike PAT, DEBUGCTL, BNDCFGS, and CET state, which check
nested_run_pending, gate PERF_GLOBAL_CTRL on from_vmentry to match
nested_vmx_load_msr().  On state restore, KVM_SET_MSRS already carries
L2's post-VM-Enter value, including any override from vmcs12's VM-Entry
MSR-load list, which is skipped when from_vmentry is false.  Gating on
nested_run_pending would clobber that value when
KVM_STATE_NESTED_RUN_PENDING is set.  Those fields have the same
theoretical issue and are left untouched here.

Note that on SMI in L2 (vmx_enter_smm()) or in-place KVM_SET_NESTED_STATE
while already in L2 (vmx_leave_nested()), KVM forces a synthetic nested
VM-Exit that loads vmcs12's host PERF_GLOBAL_CTRL before re-entering L2
with from_vmentry=false.  Previously, reloading vmcs12's guest value
masked that overwrite whenever L2 had not modified PERF_GLOBAL_CTRL;
skipping the load leaves L2 with vmcs12's host value instead.  This
brings PERF_GLOBAL_CTRL in line with DEBUGCTL and BNDCFGS (see the TODO
in vmx_enter_smm()).

Fixes: 71f7347025bf ("KVM: nVMX: Load GUEST_IA32_PERF_GLOBAL_CTRL MSR on VM-Entry")
Cc: stable@vger.kernel.org
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/vmx/nested.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 5349ab95d360f..fbb1182be8b18 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -2839,7 +2839,13 @@ static int prepare_vmcs02(struct kvm_vcpu *vcpu, struct vmcs12 *vmcs12,
 		vmcs_write64(GUEST_PDPTR3, vmcs12->guest_pdptr3);
 	}
 
-	if ((vmcs12->vm_entry_controls & VM_ENTRY_LOAD_IA32_PERF_GLOBAL_CTRL) &&
+	/*
+	 * Load vmcs12's PERF_GLOBAL_CTRL only on an actual nested VM-Enter
+	 * (matching nested_vmx_load_msr()), as on state restore KVM_SET_MSRS
+	 * already restores L2's current value.
+	 */
+	if (from_vmentry &&
+	    (vmcs12->vm_entry_controls & VM_ENTRY_LOAD_IA32_PERF_GLOBAL_CTRL) &&
 	    kvm_pmu_has_perf_global_ctrl(pmu)) {
 		r = __kvm_emulate_msr_write(vcpu, MSR_CORE_PERF_GLOBAL_CTRL,
 					    vmcs12->guest_ia32_perf_global_ctrl);
-- 
2.98.0.rc2.307.g244b56dba8-goog

