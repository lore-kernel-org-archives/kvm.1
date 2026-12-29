Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571825;
	b=RPK4dna9+j87ABosL7YDXP5fR51LhGNacB60sjPQb2mo2suXhrd0lDXllZA5I7zLcVOS
	 HTcLlfvXslLfluHCzTOewRyRyeqbX/ao6UpQwvfZgpWDmUBE0dpyYVVMjT51EdhUpFgn6
	 nClkzKZPinY5sRL0/RDZJbbbbhZRuuu+c+cL2F2XK0C3BF7A2czAdxcviRvn4ct45Y5Gm
	 m2I7WXXHgfqVHc6LpNIQrgePJdxlWv29JrEsDRkzAHRSqc+5ErToRSj4T2DPNC43Givpv
	 y0pnCtSwpmcsBPcUW4YQlLNB1Jz4C2uXXe7Uf6fH+Yw8z6up0S8wLOFCN6Rqp0656yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QVE+xFjonyFvWWvG1/Fua7LdmUTeEq68K7atABbLMY0=;
	b=xPdLPbP9TZtb8ppntRsCH0aOX4wuWsNe0Od74y/xBbMgsg38tiIcy5T4ohQ/uLxmEboG
	 dCChdIGGz1EEBHIgn/cNaeuOuMvATuoFS2cEBmGT8/spK6ABqHe7jWewkfyxb/nzFzWsO
	 l4bPGkCBGSoN3asjdAqm/3mW6UYxWeX/Ko2SHWJFLAFVfTuWiI+obUEFQbKbnIi1coYrY
	 b+iUsL6r8oFBnGAOCcPmt05nL8e+95qjQz1ohJhv6DVb3fDeApVvpSzzw/oUJkl8pnEIJ
	 RUS516Trk3t+qDAbUPujKy+PgRVGocCrFnDxXpgsARjpp8bbNJLEic80VHLewOa4g6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MH0FFlJP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7564606A6AA;
	Tue, 29 Dec 2026 19:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MH0FFlJP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 438031F00936;
	Tue, 29 Dec 2026 19:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571825;
	bh=QVE+xFjonyFvWWvG1/Fua7LdmUTeEq68K7atABbLMY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MH0FFlJPE+UaxEe9lm3U3fgCx5O5ic9sOyrjkeBsJ6nz7jK0gNoYTZBpbrYU0lgY1
	 WjlD5Ydpx5fAdMhCktW0P3zEcvmrK1RpkLIJ5j0UIH/apxeZewTcd1Wz23aLR3DPgB
	 r16Ww+iJCiORwHJJE/yVgRhliZG+vkI1kK/PPxUgaysTAR3d4fDrd1pJchtURjAfzX
	 wljSf5LC/naVsd2iLJmv8+TAIR6BFN/abvSi3AtmkYRwQOy+MXOsKJTYxoE5IdMc7l
	 1lmHi5q4xWRYxADhAZIKtcQdYIN/T0Z0rQNePonN+mlwKdHVgTwlLP5gkArDvjmiuP
	 11gQiW3mkEJnQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 03/28] KVM: selftests: Rename pmu_counters_test to vmx_pmu_counters_test
Date: Tue, 29 Dec 2026 19:16:19 +0000
Message-ID: <20261229191644.694646-4-yosry@kernel.org>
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

Add a "vmx" prefix to the PMU counters test, as it only runs on Intel
CPUs and mostly tests Intel's architectural PMU, e.g. CPUID enumeration
and fixed counters.  This matches vmx_pmu_caps_test, and avoids
confusion with upcoming PMU tests that run on both Intel and AMD.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/Makefile.kvm                        | 2 +-
 .../kvm/x86/{pmu_counters_test.c => vmx_pmu_counters_test.c}    | 0
 2 files changed, 1 insertion(+), 1 deletion(-)
 rename tools/testing/selftests/kvm/x86/{pmu_counters_test.c => vmx_pmu_counters_test.c} (100%)

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc438..0aa76a1771c84 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -117,7 +117,6 @@ TEST_GEN_PROGS_x86 += x86/nested_vmsave_vmload_test
 TEST_GEN_PROGS_x86 += x86/nested_x2apic_test
 TEST_GEN_PROGS_x86 += x86/pic_lvt0_extint_test
 TEST_GEN_PROGS_x86 += x86/platform_info_test
-TEST_GEN_PROGS_x86 += x86/pmu_counters_test
 TEST_GEN_PROGS_x86 += x86/pmu_event_filter_test
 TEST_GEN_PROGS_x86 += x86/private_mem_conversions_test
 TEST_GEN_PROGS_x86 += x86/private_mem_kvm_exits_test
@@ -158,6 +157,7 @@ TEST_GEN_PROGS_x86 += x86/xss_msr_test
 TEST_GEN_PROGS_x86 += x86/debug_regs
 TEST_GEN_PROGS_x86 += x86/tsc_msrs_test
 TEST_GEN_PROGS_x86 += x86/vmx_pmu_caps_test
+TEST_GEN_PROGS_x86 += x86/vmx_pmu_counters_test
 TEST_GEN_PROGS_x86 += x86/xen_shinfo_test
 TEST_GEN_PROGS_x86 += x86/xen_vmcall_test
 TEST_GEN_PROGS_x86 += x86/sev_dbg_test
diff --git a/tools/testing/selftests/kvm/x86/pmu_counters_test.c b/tools/testing/selftests/kvm/x86/vmx_pmu_counters_test.c
similarity index 100%
rename from tools/testing/selftests/kvm/x86/pmu_counters_test.c
rename to tools/testing/selftests/kvm/x86/vmx_pmu_counters_test.c
-- 
2.98.0.rc2.307.g244b56dba8-goog

