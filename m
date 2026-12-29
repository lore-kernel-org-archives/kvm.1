Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571836;
	b=JJRISh7NtATI8j4G9vz1XC9akLboNmAq4e4HH+SWPdgRIo0ng3ZDEsbcV+SKde/Pajcg
	 Pd5Jrcvh0NdyzoZIlKzQUTWQO29JmSzZz+1/jHqMzdlJ5wtCKZF4y5HNHwGPDHqLFQhma
	 8zMpENwhkAKXY54sj0PvC7bgXd5a+SQlROXHx6+5acERilw3FXdhmpU56+gSRuMqi3xf8
	 Hkk5v7+aCIcLx3FGxvN4TJvs4wJqkUZxFyMytJTrUIjSB6TYX7u7z0zUPmOnLoT244gkN
	 jysN4t9SnOxh127SmShFy86dDtv1rK1tgItnxM/w+w7vMXa+r7fjXkERub02PIYeJ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WqWT1o/gqqyV7ZL3Pwod8bfCHLeKVPWgC0SwKllYYxI=;
	b=BUuPH9Ta0f9NnuwQgg5Ou1FLXM0Y3ku71cVqfg2SU43eCjsQwZnndtNWsh+6REn241TE
	 2dqVeP57ZGR76fMrqgsJQoJk1pQsRFOcTJV+Bn6o6QXR20ksN9JVG1Dpk2z0lTzAOUdeK
	 xZ5loD9EL7T/dnl8OMF/+U2lEVLJQ06xWrVgd33pAmHdRzL71BW/HA56ZlT18AaqH3Edf
	 BQkOjg879yABdYXJIyqNBG86sSOKG5+viYt93FMxRbxv1o1LKtf7W6WScXm+jP5r8KfKF
	 mf+IuE1R6xS8n1LY/bV4oMJIxV/ykluOqSJX8Ax5d/AzaZ+JTz5iSScWMqm3uJ8F2HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kqvoKq9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CED606C38B;
	Tue, 29 Dec 2026 19:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqvoKq9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24A021F000DA;
	Tue, 29 Dec 2026 19:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571836;
	bh=WqWT1o/gqqyV7ZL3Pwod8bfCHLeKVPWgC0SwKllYYxI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kqvoKq9/3e9+rTjwNt5itd7LXWxavjcFU3AyueJnt6orkwtNU60tcPIqglgAu4Blf
	 KDiPxtviXBLSfhOFhOcL5w0a2z58Meq6Ce3DQ+RPM7wKOy9uLCrg7wTYtf/cBKZhKK
	 0d4HV+BSkEOxNeWDsZlRK2inhJuO1l1izc1wYtCafmJJdDOEVqC4e8AsNnGPb3uKh5
	 9uR5mjm7Pq4zhCeCwj8a3gyaBqU6pqBDw4fIaToCb4maYSGRXrzy3hvU0zb4emVC72
	 /AasRutyYKlxyy/7KMc31tDQ0ilKG0eECg3tiU91TNl7tKsGAb3uzEZfjvc6bdgdQr
	 sK7JZaGtbbwMg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 25/28] KVM: selftests: Test PMIs with intercepted global status/ctrl MSRs
Date: Tue, 29 Dec 2026 19:16:41 +0000
Message-ID: <20261229191644.694646-26-yosry@kernel.org>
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

Rerun pmu_pmi_test with a single GP counter when the host supports more
than one.  With a mediated PMU, KVM must intercept accesses to
GLOBAL_CTRL and GLOBAL_STATUS MSRs when exposing fewer counters than
hardware, so rerunning with 1 GP counter covers both direct and
intercepted global MSR handling during PMI delivery and masking.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../testing/selftests/kvm/x86/pmu_pmi_test.c  | 29 +++++++++++++++----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/pmu_pmi_test.c b/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
index 900f93cfb898a..0b3de53a451e0 100644
--- a/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
@@ -279,18 +279,14 @@ static void guest_code(void)
 	GUEST_DONE();
 }
 
-int main(int argc, char *argv[])
+static void test_pmis(u8 nr_gp_counters)
 {
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
 	struct ucall uc;
 
-	TEST_REQUIRE(kvm_is_pmu_enabled());
-	TEST_REQUIRE(kvm_pmu_has_global_ctrl());
-	TEST_REQUIRE(kvm_pmu_nr_gp_counters() >= 1);
-	TEST_REQUIRE(kvm_pmu_has_insns_retired());
-
 	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	vcpu_set_pmu_nr_gp_counters(vcpu, nr_gp_counters);
 	vm_install_exception_handler(vm, PMI_VECTOR, guest_pmi_handler);
 
 	vcpu_run(vcpu);
@@ -307,5 +303,26 @@ int main(int argc, char *argv[])
 	}
 
 	kvm_vm_free(vm);
+}
+
+int main(int argc, char *argv[])
+{
+	u8 nr_host_gp_counters;
+
+	TEST_REQUIRE(kvm_is_pmu_enabled());
+	TEST_REQUIRE(kvm_pmu_has_global_ctrl());
+	TEST_REQUIRE(kvm_pmu_nr_gp_counters() >= 1);
+	TEST_REQUIRE(kvm_pmu_has_insns_retired());
+
+	nr_host_gp_counters = kvm_pmu_nr_gp_counters();
+	test_pmis(nr_host_gp_counters);
+
+	/*
+	 * Rerun with a single GP counter so KVM intercepts GLOBAL_CTRL and
+	 * GLOBAL_STATUS MSRs.
+	 */
+	if (nr_host_gp_counters > 1)
+		test_pmis(1);
+
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

