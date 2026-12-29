Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571825;
	b=1qZ7Yg+4O2qjvf0Xqavm/uwgzDMY5dFIzx2AUK5wr0INr1EY83qHn79BYHXPaEWY0S/W
	 8lDRJw7NlHA/NPjzIRV1oTxaTThN342xiscIXBm3+lrDttj9NswUWaC5uSxD0kPqBUS22
	 T6K2DAhZORk3UUUR/zRMG9cUZnuo5v9M89ZiK/XeW/R7Y+sgTHHs5rcsjAnCB3iz5exjO
	 NruhJaLfC4Aa+/3qyZr144vTbAhZEgHjDodsd73ipkfJYFYn3hiXvkYJEx3Y8eGhF3edu
	 H1r66si2HhSKbfOwAFBs3gtrTTKEgkS1+aKm6tkoboLTO+7puEEZ8Sx47i847JeGvTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ig0KOGhMWOHRzkoOZvrS/V2HMfB4DHPxVfu+IH/A9W4=;
	b=HCDd3GuHGQULHoYtjcUtpvfTfytltnW6ptXR+qb/nJMY0DdjM4qm7q6ff/dziVGJ9623
	 Fa/I1bpf5dI07Vv5fefn1JpIdZUBp6GRJl+ACe2OjZTlY/bb2hDOOXMdbl+nZtpXW7yuG
	 /aypitqeeXtJAcVaibbk7xZHHreAHZsnIzhv4JclrgEW4IuDCxroJL91NDoRjVhnuCIY1
	 mL+ULhVnQ6B4DLgB+gd0wI5B8II8AjvION0wotmkw+C9KoM2GmJGrr7IjGD1qi1ssDBl7
	 UULJ4WU9uHkMaAnBWObmXnE5IrrPLxh7MEUKZRH7MXQ+8MINiC15t7IvVp3mWhI2HFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pa4JBSET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689B7606A69E;
	Tue, 29 Dec 2026 19:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pa4JBSET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEF1D1F000DB;
	Tue, 29 Dec 2026 19:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571825;
	bh=ig0KOGhMWOHRzkoOZvrS/V2HMfB4DHPxVfu+IH/A9W4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pa4JBSETW9pJD0fx1H9J2wv/eklpdA+wWbRSIajBv1xjl6I68oeKNN4Wlu72wLSEs
	 efMo5qNJQLIgZbOD8380YdFC2W2ikGJ21AkMK9P02JWpQhuvolzdmogSIYlW/IgoPt
	 xAdhNpxpo78kGRkOtgrppyebTiqT3X0e4Z63zgCxbfKQ1vgmcVD/qOgQ/WjaBf/ast
	 YODentqdlyyB70qg0+e2twNKkBaLMw/0ECa9V9rl8zeIfeRC/v7igiUlViDHWiUxqn
	 hXiHapF9U6TTLBuPqwyHlXrF7rHQgZ0ntvNw+yeXsvelVU/mV7lixDYCdLGRNHhiEx
	 f1UL+xO5M8VaA==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 02/28] KVM: selftests: Run test_without_filter() before test_amd_deny_list()
Date: Tue, 29 Dec 2026 19:16:18 +0000
Message-ID: <20261229191644.694646-3-yosry@kernel.org>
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

Run the "no filter" testcase of the PMU event filter test before the AMD
deny list testcase, so that it actually runs without a filter on AMD.
The deny list testcase leaves its filter installed, and the "no filter"
testcase only passes because the filter doesn't match the events that
the guest is counting.

Fixes: c41ef29cc1d4 ("selftests: kvm/x86: Verify the pmu event filter matches the correct event")
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/x86/pmu_event_filter_test.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c b/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
index 2d401ff091124..6d466e94c58e8 100644
--- a/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
@@ -856,10 +856,11 @@ int main(int argc, char *argv[])
 
 	TEST_REQUIRE(sanity_check_pmu(vcpu));
 
+	test_without_filter(vcpu);
+
 	if (use_amd_pmu())
 		test_amd_deny_list(vcpu);
 
-	test_without_filter(vcpu);
 	test_member_deny_list(vcpu);
 	test_member_allow_list(vcpu);
 	test_not_member_deny_list(vcpu);
-- 
2.98.0.rc2.307.g244b56dba8-goog

