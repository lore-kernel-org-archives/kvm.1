Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189284;
	b=iB3FmsJ2/Z8VDxc5abSe8/zamZp+p8uK63FcRVtIjGz5upLvMtLVofafA/lPt6ddTi5+
	 ahOJcpjLruK0Aw7wEcMzrku0BcMwb0TV/TZjaaKZH7QGseeDOApTWBceyocry4Fyv8dpw
	 N3KsqBHEQVnx5mHLpZvkKkfBQ0Ge9VjOl4plVevvhDIv7OG27l8nrNbm7n8Px2oejtlVn
	 WY/6uk2/wvpbBHKIiMEbJldqyNIq8jpUsM0cOqf3DlyebO8drNXkuvUvGKgYR0ypHbFaM
	 qHbYqferUKRwfwnXcHF+794Mq3ZtZJzzktOi+lT5NwlTkwoXD9bAsWjJOJVYk+nh/aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KZf4v5xTG+DFKxSZR4xfQMh4VBPy5TicfPgLU+EBMCg=;
	b=0yi+bi+d5yOPCCjpcZwHAR7bWlJ5fbmXkhmoAj4IgF1ec+JGXBc3UbyqfCcExRJK+HEY
	 COwjDA3NOA48QlH/a+E7YOtax6rP1qbmURWIeeZBbP2tFB8QUO/q5RJWv7dfvv9Q2YXdC
	 07UpBZWfJuMiO8Wo49bdI0zH7I46UKEltM/R5fp2vXADdt6xogEB8J7Z5/16mLzhVNoEw
	 weIdH0R+1ojJ13T8FbPJ4vdkCsE51u17phzONEQZ0Jv2rTzQbq930PMdJEE77tL5tqg+2
	 QedKC3giJguG6QP9ieOPpjXOATAdO3XuzJHGX5g8wPwmr91AXaMeRNYNhGYm8mmv1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icmSZi60;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52082606A681;
	Wed,  2 Dec 2026 05:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icmSZi60
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D8761F00934;
	Wed,  2 Dec 2026 05:28:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796189283;
	bh=KZf4v5xTG+DFKxSZR4xfQMh4VBPy5TicfPgLU+EBMCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=icmSZi60LFp8DMkDEF5TyjPjAueHxMZyOqLGEiZe/wQUFpD0+R8LV38/a8BoHiein
	 0EONkdwKX5tL0vXmDYIh43ily9Ojc3zgO81Wsh7IDHnVv0h6xRfic6H5d04DPnLed4
	 Byh7vXBa9pWfO8J/+F0dlA4MrWeIyIAkP+y1gWX6vBP2oAn9YpRx8kQW10/DlCDBA5
	 YU+Fn0fcA6J3QEj2+IhT1XRAqgj4EatuGGt9d/IOTG7xSI072yVtyPOH0+VXmEHfU6
	 02wew7tjpLAC/SyY4I4RsLMVSzP1qHARWeDF1BgWpnf5xUlqxbIXtDGtVbRTlvrZ7U
	 Sv7VkHaEWovyQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v2 4/4] KVM: selftests: Set EFER.SVME via KVM_SET_SREGS in svm_pmu_host_guest_test
Date: Wed,  2 Dec 2026 05:27:54 +0000
Message-ID: <20261202052754.3170526-5-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261202052754.3170526-1-yosry@kernel.org>
References: <20261202052754.3170526-1-yosry@kernel.org>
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

Extend svm_pmu_host_guest_test to set EFER.SVME from userspace via
KVM_SET_SREGS and verify that Host-Only counters resume counting. Switch
the existing filter syncs to GUEST_SYNC2() so the guest can select
between updating the PMU event filter and setting EFER.SVME.

Setting EFER.SVME via KVM_SET_SREGS exercises the __set_sregs_common()
-> svm_set_efer() -> svm_pmu_handle_nested_transition() path from
userspace (and specifically from KVM_SET_SREGS, where kvm->srcu was
previously not held).

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../kvm/x86/svm_pmu_host_guest_test.c         | 31 ++++++++++++++++---
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c b/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c
index c5b5cd788d93f..3f743dbaf851f 100644
--- a/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c
+++ b/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c
@@ -37,6 +37,11 @@
 
 #define LOOP_INSNS	1000
 
+enum sync_cmd {
+	SYNC_SET_FILTER,
+	SYNC_SET_SVME,
+};
+
 static __always_inline void run_instruction_loop(void)
 {
 	unsigned int i;
@@ -128,12 +133,12 @@ static void l1_guest_code(struct svm_test_data *svm)
 	assert_pmc_counts(deltas, BIT(PMC_NONE) | BIT(PMC_H) | BIT(PMC_HG));
 
 	/* Step 5: Set KVM_PMU_EVENT_DENY - all counters stop */
-	GUEST_SYNC(KVM_PMU_EVENT_DENY);
+	GUEST_SYNC2(SYNC_SET_FILTER, KVM_PMU_EVENT_DENY);
 	run_and_measure(deltas);
 	assert_pmc_counts(deltas, 0);
 
 	/* Step 6: Set KVM_PMU_EVENT_ALLOW - back to all except Guest-only */
-	GUEST_SYNC(KVM_PMU_EVENT_ALLOW);
+	GUEST_SYNC2(SYNC_SET_FILTER, KVM_PMU_EVENT_ALLOW);
 	run_and_measure(deltas);
 	assert_pmc_counts(deltas, BIT(PMC_NONE) | BIT(PMC_H) | BIT(PMC_HG));
 
@@ -153,6 +158,11 @@ static void l1_guest_code(struct svm_test_data *svm)
 	run_and_measure(deltas);
 	assert_pmc_counts(deltas, BIT(PMC_NONE));
 
+	/* Step 10: Set SVME via KVM_SET_SREGS - Host-Only counters resume */
+	GUEST_SYNC1(SYNC_SET_SVME);
+	run_and_measure(deltas);
+	assert_pmc_counts(deltas, BIT(PMC_NONE) | BIT(PMC_H) | BIT(PMC_HG));
+
 	GUEST_DONE();
 }
 
@@ -174,6 +184,7 @@ static struct kvm_pmu_event_filter *alloc_event_filter(u64 event)
 int main(int argc, char *argv[])
 {
 	struct kvm_pmu_event_filter *filter;
+	struct kvm_sregs sregs;
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
 	struct ucall uc;
@@ -201,8 +212,20 @@ int main(int argc, char *argv[])
 		case UCALL_DONE:
 			goto done;
 		case UCALL_SYNC:
-			filter->action = uc.args[1];
-			vm_ioctl(vm, KVM_SET_PMU_EVENT_FILTER, filter);
+			switch (uc.args[0]) {
+			case SYNC_SET_FILTER:
+				filter->action = uc.args[1];
+				vm_ioctl(vm, KVM_SET_PMU_EVENT_FILTER, filter);
+				break;
+			case SYNC_SET_SVME:
+				vcpu_sregs_get(vcpu, &sregs);
+				sregs.efer |= EFER_SVME;
+				vcpu_sregs_set(vcpu, &sregs);
+				break;
+			default:
+				TEST_FAIL("Unknown sync cmd %lu", uc.args[0]);
+				goto done;
+			}
 			break;
 		default:
 			TEST_FAIL("Unknown ucall %lu", uc.cmd);
-- 
2.56.1.911.g883d8bcb20-goog

