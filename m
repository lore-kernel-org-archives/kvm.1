Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777952;
	b=HCHDfca1utR4ttAq+R4XjLQCT3tBSXbOI0NpKCIpkFbeA+KR7WH+pmzlriE6PDL5MqoJ
	 ArBoyJSejRCfCcI/RAQewfCzaR4KtoYx5FijFzGfngMqlrJffM/g/0uCI54nMXVIQvjvW
	 hsUVybX0dmLcEIkbweZ37LAKEzTolpvJzL810NTw+rjTckeQuSW+r9xcmBo6wn4miCwTZ
	 4ySXFBtaQiyzEsczpKyUaTG2AiNHGhHVXGtLL2oj+LzpoJY48Gsxrhw/4xw/7K8btmcNn
	 nlz6zW9t6m/9YBp2Wbl5N4/A7I62OdapAgoe+7vBM4WAiaZ1C2KnE6l2zzvUnSfQLyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777952;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0v/Qyt2jON2C+piEhGluW53BqGY8aXa5/oUJbo7NWe0=;
	b=jZGmCGdJJtDpYkgjtKnGtnYh6V1x7gDhPMZCf9lHc3mnZt5JY6HslTpcdeLEObhteY20
	 Af6eU9xKntUjfE4yr3bgpOX9XnvFwe44iB8yOnlIY0l3TH2xLNfv4b+bm+cdY01530mck
	 LNEL8rNuUl+CNvRzVPAHTsCMqe8Wi5RN6o6r4kHrpCMFq6DahUv2008UnWZwSUsIg6gOb
	 VX2jaEL3Ha3NGm8IaSv5n/yqFFKNE8YgeJJUjPtJqDbUmyopHmUmlo8xmFGe26aEL63Xy
	 bEpoZDXO1VEP0bKHjnzBWqioCi0DvEn+PmsQUrmiU0EqsMut0fxFYNyvJB8h66lphDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbSS97kM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E1260A261C;
	Wed,  9 Dec 2026 00:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbSS97kM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1083E1F00A1A;
	Wed,  9 Dec 2026 00:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777952;
	bh=0v/Qyt2jON2C+piEhGluW53BqGY8aXa5/oUJbo7NWe0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FbSS97kMu56E1N+uw6h8q8bVUsvIKWoGDFbYOotQ3avGjpTwjPqOwMIArYCzda5Uk
	 ibVbeUQ6yZrSINPLF+abxi1/skYG10xl2orMEyFgsxWFF7GgjcfzRcxAzG3iVKY1wG
	 IQJF9J/5USODUhg7fM1LOBhfxcHAYrov0kpnRmH+p9OEZ+ZwUiUNYquw8AkWzusXJR
	 EPuJe/ps9QgSZR3xCCsqj320JaDo6osUsHS+cN+L+W2HgAWr6UTsGPgGoeoG47Na8m
	 UDZR+TTbrgmAcfMD5AR1/fPzH3Vejia3VfzNKKhEoC/ICGnRRjronzqIbGrMClJobp
	 jCufHgRd2s7WQ==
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
Subject: [PATCH v4 07/27] KVM: SEV: Do ASID initialization at VMCB initialization
Date: Wed,  9 Dec 2026 00:58:42 +0000
Message-ID: <20261209005902.2515312-8-yosry@kernel.org>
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

The per-vCPU ASID does not change for SEV guests, so move the per-vCPU
(and per-VMCB) ASID initialization to sev_init_vmcb() to do it once,
instead of setting it before every VMRUN.

No functional change intended.

Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/sev.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index 64ba32d8cb577..efc184f7d3b59 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -3625,9 +3625,6 @@ int pre_sev_run(struct vcpu_svm *svm, int cpu)
 	if (!cpumask_test_cpu(cpu, to_kvm_sev_info(kvm)->have_run_cpus))
 		cpumask_set_cpu(cpu, to_kvm_sev_info(kvm)->have_run_cpus);
 
-	/* Assign the asid allocated with this SEV guest */
-	svm->asid = asid;
-
 	/*
 	 * Flush guest TLB:
 	 *
@@ -4891,6 +4888,10 @@ void sev_init_vmcb(struct vcpu_svm *svm, bool init_event)
 	svm->vmcb->control.misc_ctl |= SVM_MISC_ENABLE_SEV;
 	clr_exception_intercept(svm, UD_VECTOR);
 
+	svm->asid = sev_get_asid(vcpu->kvm);
+	svm->vmcb->control.asid = svm->asid;
+	vmcb_mark_dirty(svm->vmcb, VMCB_ASID);
+
 	/*
 	 * Don't intercept #GP for SEV guests, e.g. for the VMware backdoor, as
 	 * KVM can't decrypt guest memory to decode the faulting instruction.
-- 
2.56.1.987.g2ec0ab4260-goog

