Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777954;
	b=ZkN7aH5Tkn/Y8MjaFGiWE1BWgeU1ARE3pjamppezZp8lJmLJDxqUM+IlTYLEFOk6uxWQ
	 rez7U2brQSV1sUGjJKSN92AmCT/xvoTjC4szAk2sjfosVAK/fjcm1CYQCmje8QFy50l+S
	 zDIgwcsszbnIBbALXs5d3hGDM4OEdayOm2Tl6Xerug0xm0D5ODi/okYhYj3Atft6I+PbA
	 y+fHbCx0GA5ptF3c23QOyG0YpXwCN3WQcV7WflE1rrfDCS2GlfTBcmufxfs9MxEaBXhBq
	 PTeat6vbGlDQBM6tBc9tRh4HEqo8vmlD+YvmdDTRvMTUAg60ycU1k/h4f8ikuP7tffA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4dI1HuOoNoPoOmMeRIF5GQq4nxiItEGbaKJPw1HwmrA=;
	b=Jk4BfeZ/FWQzgMJKXQZkOw3YKzMsBcyH4xR4i6ZjIBdPuDtctHwOqoF3EH8Jn7enzYjC
	 CYqnWDr8IP01bzDD8Weu5E6YQaztX6SQwLkZ7/JfVVIea6HgDPELQWmAQy8IoVyah7RTh
	 wArqzvvZyJCxZ4Yri0/Ef7/YXKSqeVuimPk+DZgvNB1Bjngrk/dJZSQtejNgDaZXOl1uL
	 lr/jSCh0INx78WfeSHPCtBG/g2cyEMh/b9DSsDBw3SsTdP5Ltd6DcU/VfR22ZvErgFAYP
	 K4BlDESsp55aNNiKHE/ARlcGFxKVl6TcLMI894szjomGSqPstbxdUU+xReHli+xo/BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S7YB/7pe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E4D60A381F;
	Wed,  9 Dec 2026 00:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7YB/7pe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BEBF1F00A15;
	Wed,  9 Dec 2026 00:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777954;
	bh=4dI1HuOoNoPoOmMeRIF5GQq4nxiItEGbaKJPw1HwmrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S7YB/7peA5SON8cMw+erkVct28Z9mSeVB2M8Rod533d6KuScJSx6qhrwNYTiG3MVS
	 GLISz8n29jS/qj5JLahhpjSUZRlmw8SkWLZl/lUs071/oZjhNklXGiwTcW4kJSFW8G
	 WclSB0yVo5ZcT+9nLoOnDn5jlKaPWSao2gAgcCq1lYUGk4q8mEKXGd2cH35LdTqbZy
	 klZ1EEY+CARyXDY/JOM8VjW+ro3Po/RU6Fwzl4LrPZ0IC27H6gP+5njsanREZ3JROm
	 dePjl4kF+i6u8c3c/GyRzzSB/a3e5eP4PqC/hGyuUCdh3iyuJ2vL9GimJVueHZ+cHl
	 +Pe2995oIhO6g==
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
Subject: [PATCH v4 11/27] KVM: SVM: Only flush the fallback ASID when used by a different vCPU
Date: Wed,  9 Dec 2026 00:58:46 +0000
Message-ID: <20261209005902.2515312-12-yosry@kernel.org>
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

Instead of always flushing the fallback ASID on every vCPU run, only
flush it if the last vCPU that used it on the pCPU changes. This avoids
constant TLB flushing on a vCPU using the fallback ASID if no other
vCPUs that use the same ASID ran on the same pCPU.

Note that checking (and flushing) the current ASID on vCPU load is not
sufficient, as it is possible that a vCPU is using the fallback ASID
only for L1 or only for L2. To do this correctly on vCPU load, both L1
and L2 ASIDs would need to be checked, and the respective VMCB would
need to be flushed. This would not be much simpler, and would perform
unnecessary flushes in some cases (e.g.  loading a vCPU that uses the
fallback ASID for L2, but L2 doesn't actually run until the vCPU is
unloaded).

Another alternative is always flushing on vCPU load if the current ASID
is the fallback ASID, and flushing on nested transitions if the new ASID
is the fallback ASID. Again, this is not much simpler and also incurs
unnecessary flushes in some cases.

Do the logical thing and track the vCPU using the fallback ASID instead.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/svm.c | 13 ++++++++++++-
 arch/x86/kvm/svm/svm.h |  3 +++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 8fbd05d101db5..90847188c1de9 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -1400,6 +1400,8 @@ static int svm_vcpu_create(struct kvm_vcpu *vcpu)
 static void svm_vcpu_free(struct kvm_vcpu *vcpu)
 {
 	struct vcpu_svm *svm = to_svm(vcpu);
+	struct svm_cpu_data *sd;
+	int cpu;
 
 	WARN_ON_ONCE(!list_empty(&svm->ir_list));
 
@@ -1417,6 +1419,11 @@ static void svm_vcpu_free(struct kvm_vcpu *vcpu)
 	svm_vcpu_free_msrpm(svm->msrpm);
 
 	free_asid(svm->asid);
+
+	for_each_possible_cpu(cpu) {
+		sd = per_cpu_ptr(&svm_data, cpu);
+		cmpxchg(&sd->fallback_asid_vcpu, vcpu, NULL);
+	}
 }
 
 #ifdef CONFIG_CPU_MITIGATIONS
@@ -3847,6 +3854,7 @@ static void svm_set_nested_run_soft_int_state(struct kvm_vcpu *vcpu)
 
 static int pre_svm_run(struct kvm_vcpu *vcpu)
 {
+	struct svm_cpu_data *sd = this_cpu_ptr(&svm_data);
 	struct vcpu_svm *svm = to_svm(vcpu);
 
 	/*
@@ -3863,8 +3871,11 @@ static int pre_svm_run(struct kvm_vcpu *vcpu)
 	if (is_sev_guest(vcpu))
 		return pre_sev_run(svm, vcpu->cpu);
 
-	if (unlikely(svm->vmcb->control.asid == fallback_asid))
+	if (unlikely(svm->vmcb->control.asid == fallback_asid &&
+		     READ_ONCE(sd->fallback_asid_vcpu) != vcpu)) {
 		vmcb_set_flush_asid(svm->vmcb);
+		WRITE_ONCE(sd->fallback_asid_vcpu, vcpu);
+	}
 
 	return 0;
 }
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index 1bbd6db3a4f18..cee8c57834f0a 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -376,6 +376,9 @@ struct svm_cpu_data {
 	struct vmcb *save_area;
 	unsigned long save_area_pa;
 
+	/* Last vCPU to use fallback_asid on this CPU */
+	struct kvm_vcpu *fallback_asid_vcpu;
+
 	/* index = sev_asid, value = vmcb pointer */
 	struct vmcb **sev_vmcbs;
 };
-- 
2.56.1.987.g2ec0ab4260-goog

