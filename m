Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571829;
	b=DkclPJT3j9maQNYCbM74cUpLR+KQ8+aZ1VGh8ROwkGvYoRRlVtx6lTUtPSq75lD36fKd
	 AN/vV05MPH7V0zjNxy1z2TPWVtbKUTd80WSRN6+znb+7QAxqHSFTCrM4/SMQML/KvrqQE
	 BqOl8xWO2+T/My/gtRIU3cldSxBiFlilxX77HZctG50hIR+B+mV7hqyV4gmVSJBDq3g3E
	 dKyYAjvnlSA0R7SjiFuk8C4U46FIuz+Z5W3W14U3vfLrxYT+LwrVJLp5xJFsZ1ORNLkg9
	 O4Xw+MW2g8K2kXTHfSpJuOwHR8XmXEppdVFYMWUlNrUhLpsFIFaHp3vVY8Sl1+t+mPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571829;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=O8HECNU/fVikyStn27lh7+mVK/uC0oRIKCA0UMeDfA0=;
	b=yzg548VIUu88Evo4jHqkLJ2k57uktIv4qZ2Q0GwgQQsaX/7XbTMX/3JbGuCYdN9f3HAe
	 MPVVT6aFSOYCUzOU6KLmUl7uRgdhj9fm4e982YvXLToeveunSkMn8q5FrowogsYZmBtUs
	 8S8O00Y3pJMzn3cxdQ2EjdZ9t3yS/m+d6qT2/qXhRtdMjBT45844dExXMVu1pOdqZy9zD
	 LWD7BEFlThTx+ObpfrqLmssQGLGqbxtpfkjzoaUm4BPJrfwLyYa2Jnf/Mcm6WMMBs1E8e
	 g732M+6gDMn2Ncczu/0ZYfY9iRI+NDW/WffP2+8B3DpuPqQgy630yfBUhMojLnyjyVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLfH4ECP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3476160A3830;
	Tue, 29 Dec 2026 19:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLfH4ECP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42AB1F00AF4;
	Tue, 29 Dec 2026 19:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571829;
	bh=O8HECNU/fVikyStn27lh7+mVK/uC0oRIKCA0UMeDfA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aLfH4ECPlwzyTurINwI7RhksKO/nTwgf9PJOZf+/DBdGGoDcok5G1PB2kETaVfwt2
	 BFJSucbAgy/HuUdx4ZlX//nxLz8KGwiLROb/gqpAB0BbPiFdy6BJRrGFaP1mXQY8/x
	 Kn3cNSDtZIsP5MqnyPHrSOKlre7QZI2BIrz7JaKmcGsZXmjgfdyiIpYSnqt//ni5Ze
	 rO0Eq6vnY2/juB9M37d3ZAcsQHuOH8D+YqID/im5wI98HEhjE6lYYHl6ncIpZsndgx
	 iwdTPvbW62vASCC+6WXKrTl3uX9QyHaGYjEIN8qFyrdgMxT2rrSRNuwxYprAFY2J7R
	 jn6+9qdtXWxQQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 10/28] KVM: selftests: Tighten instruction count assertion in svm_pmu_host_guest_test
Date: Tue, 29 Dec 2026 19:16:26 +0000
Message-ID: <20261229191644.694646-11-yosry@kernel.org>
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

Assert that counters which should be counting count at least the
instructions in the measured loop, instead of only checking for a
non-zero count.  The latter passes even if a counter misses the loop
entirely, e.g. if it only counts the RDMSRs used to read the counters.

Opportunistically print the index of the counter on failure.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c b/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c
index 3f743dbaf851f..a5fba3a1dd124 100644
--- a/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c
+++ b/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c
@@ -77,9 +77,13 @@ static void assert_pmc_counts(uint64_t *deltas, unsigned int expected_counting)
 
 	for (i = 0; i < NR_PMCS; i++) {
 		if (expected_counting & BIT(i))
-			GUEST_ASSERT_NE(deltas[i], 0);
+			__GUEST_ASSERT(deltas[i] >= LOOP_INSNS,
+				       "PMC %d: expected >= %u, got %lu",
+				       i, LOOP_INSNS, deltas[i]);
 		else
-			GUEST_ASSERT_EQ(deltas[i], 0);
+			__GUEST_ASSERT(!deltas[i],
+				       "PMC %d: expected 0, got %lu",
+				       i, deltas[i]);
 	}
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

