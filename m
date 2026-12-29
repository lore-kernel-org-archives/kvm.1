Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571834;
	b=gpB/B0yBYPYBK+8IkUUml+DAvfKZMuqaWLlEhvwHyXcaOvGl7OTdI1zA6aNKVeENNV6t
	 YNtZcS8llgJq4UtVZW5LVgeu3jETS7fpd75nC/6IiPrHNd6reLHnLEDIExGYlNT669soo
	 /gP+EYO87pnpUA7Kz/zGpn5zzqTAFK8quQTXJ3JqRgX7mujHSCah0ndEN4LZMUrcxHEb/
	 P51pxcCkKC+lQ+yQxES8kQc5vzZBO4se/JmxSQD2faHm7YEa/HptQJy7tGZqSZAU2mbBp
	 V3xczXms/ILB8hYsW0Ayo+qdl2p45ADldRsGMN+w5waCor17cc7Q5LUrfFP8IFn2ucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=J/NcH+oVpbgCUworfep38h4zq+uvWydTigRpF5KA5NM=;
	b=jXQIoW3UgkXCX3Jg9VXfyVhsc2qJ2HN2GsITXmSIZCwhNVk6IqSztfLo8IQP62uFz6z5
	 SbVv4r0fRkKGcrsKoGggA2YYayFLbAip1G8LkpLCy7XR9BA+rYKWNnpjJHbADVkUhym/0
	 OqS8TnxkuSZYWITcygXbAhx+2GEgQgXNbXpGEuUobxDCVcobvf5oP0Bk0AaCmPU7exCEV
	 2wVHXbPvCKYSSkCtC5cZNMR2VHS40nFzz7NqmrpckTdRE+aaWHvDjjCDtTZqSK16zMegw
	 poD5vLptRjqg45Jguz8pYGGa0Qk3yy2ZScY1nd15dNlYELtpXWBuQIwIDnPKwDROcdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isSApwRD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6B3606AF6F;
	Tue, 29 Dec 2026 19:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isSApwRD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6A11F00936;
	Tue, 29 Dec 2026 19:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571834;
	bh=J/NcH+oVpbgCUworfep38h4zq+uvWydTigRpF5KA5NM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=isSApwRDsHmb4mOQySj4CFjXF/tNv4xU79lKvdiA8WMjTRGNMpOp2P1cR5bSFkU1u
	 xrkJlVs8E6jyGyrQyieIfAFaQKAccU1aYFQ3nn9qcDedo/7Gi358txc0lwR3bW6Pjw
	 zn6RoFh34GqCuu0pgwjGZ9jO3WgwETLWqCNIRRLjiTFdVrckJkwoo9P6O9KHEDbYpE
	 eR0iae/ZqT/rJHH7A7veIUxAS75djmmc6PDnyTlXNPSl+P+t2eT2IHZQLunUh+YWes
	 NlTaHn61BfRbk++yVWjFtinbYzXwJcGg7m8ycpdEQh7SMTAcOucKTk9i9Tl99v7Dze
	 ChXIBSDAFyMOQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 21/28] KVM: selftests: Verify userspace writes to reserved GLOBAL_CTRL bits
Date: Tue, 29 Dec 2026 19:16:37 +0000
Message-ID: <20261229191644.694646-22-yosry@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229191644.694646-1-yosry@kernel.org>
References: <20261229191644.694646-1-yosry@kernel.org>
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

Verify that KVM doesn't allow userspace to set reserved bits in the PMU
global control MSR.  KVM should reject the write on Intel, and ignore
the reserved bits on AMD, similar to writes from the guest.

Hide one of the GP counters from the vCPU and use its enable bit.  Using
a bit that is reserved in hardware would break if future CPUs define it,
and enabling a counter that exists but isn't exposed to the vCPU is the
more interesting case anyway.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../selftests/kvm/x86/pmu_state_test.c        | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/tools/testing/selftests/kvm/x86/pmu_state_test.c b/tools/testing/selftests/kvm/x86/pmu_state_test.c
index 921e04553fe7e..a7e6882b854c0 100644
--- a/tools/testing/selftests/kvm/x86/pmu_state_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_state_test.c
@@ -172,8 +172,32 @@ static void test_live_pmu_state(bool fw_writes)
 	kvm_vm_free(vm);
 }
 
+static void test_global_ctrl_rsvd_bits(u8 nr_gp_counters)
+{
+	int expected_nr_msr_writes = pmu_info.global_ctrl_rsvd_gp ? 0 : 1;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	int r;
+
+	vm = vm_create_with_one_vcpu(&vcpu, NULL);
+	vcpu_set_pmu_nr_gp_counters(vcpu, nr_gp_counters);
+
+	/*
+	 * Host writes of reserved bits in GLOBAL_CTRL are rejected on Intel,
+	 * whereas AMD ignores reserved bits without making them sticky.
+	 */
+	vcpu_set_msr(vcpu, pmu_global_ctrl_msr(), 0);
+	r = _vcpu_set_msr(vcpu, pmu_global_ctrl_msr(), BIT_ULL(nr_gp_counters));
+	TEST_ASSERT_EQ(r, expected_nr_msr_writes);
+	TEST_ASSERT_EQ(vcpu_get_msr(vcpu, pmu_global_ctrl_msr()), 0);
+
+	kvm_vm_free(vm);
+}
+
 int main(int argc, char *argv[])
 {
+	u8 nr_host_gp_counters;
+
 	TEST_REQUIRE(kvm_is_pmu_enabled());
 	TEST_REQUIRE(kvm_pmu_has_global_ctrl());
 	TEST_REQUIRE(kvm_pmu_nr_gp_counters() >= 1);
@@ -184,5 +208,9 @@ int main(int argc, char *argv[])
 	if (kvm_cpu_has(X86_FEATURE_PDCM))
 		test_live_pmu_state(true);
 
+	nr_host_gp_counters = kvm_pmu_nr_gp_counters();
+	if (nr_host_gp_counters > 1)
+		test_global_ctrl_rsvd_bits(nr_host_gp_counters - 1);
+
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

