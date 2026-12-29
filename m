Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571830;
	b=2HzscAPkQIT4RkpesvKZlQVv/V1Cxhws/ND9KZwuUyFfSxLUfOfIINtS6HowhtG6bFBl
	 zWyOj1hGinjpZkyl/O+HvRSDwEa8O7VKUhJfr1FbGuGHltLIvE/Afza9l0OaB1xHPASWk
	 nVRwcK/sLn+nXT24wCAoVqez/4h/KAGQAyEJj1Y5Uv3RH7GYc8+8RYHEmyAkjaw5vhli6
	 689r8nNqr6wgIPBuJ3x2sal21b6ZQXUAu25Cvk9GOrhbOuVOs7sCoQBYk1iWl3Fa4CV2M
	 w87Fh+/wH7AfxEL6PvUe29KEx0cDWli9upI2THNK1Y0xC49J1l3l8XlphZi08qIMP7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6SahSEtZq3RyiNyjZfyF9sipGxI9z/sja5YZ3892XTo=;
	b=ogbTcComkF62GCHPXMUEWirVWODuryLrrqn4O3SWLBftIRs6aYgFN90buyPLaZvdyGlZ
	 LROu62FW4iHyFgNggOa1kJhmlIOJwKvPzgIaqOHkv98oKFqIz5O0yfuhQz+2T5t8paIod
	 3QZIDytY/RP0TFFULLxZ/VSJ3cRxlueXu/1gOZOTP11GOXM0xrtatjDDe1cRJ88xByBEM
	 Prnrcn5Tpm6RCisFVsvVPevOPYhmAzCaFAx0eDQFT3caMXjlichAQ4yKMZlR8jaqjnhog
	 D8APKS8bqIVc8CIqoejuXFZt5m6Fam15wH4XUBxnVDoAq9wE8sMacrUnIs0PjKENB5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEvxe6+D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600CB60A5BE7;
	Tue, 29 Dec 2026 19:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEvxe6+D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B30BB1F00AEC;
	Tue, 29 Dec 2026 19:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571830;
	bh=6SahSEtZq3RyiNyjZfyF9sipGxI9z/sja5YZ3892XTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iEvxe6+DhmeaLgjiw/NL5JV7c08hRTrN9NEL48Z7YW7lf8u/XDOYIOyPxo4rR7y5m
	 NSfWAdwSAACxT03Mr47yErKgOWBv5fruvJY/KsUh0l1BVcxF8ZMh5yNSVfwkenhPNz
	 ZvELr9Xdo3OEXh+juF5U7ZtSLDyJY1mYC8Z2H/PVfwiWUsx+K/nd2VHt4400rNJeFY
	 n+3OH1AzRUMJJ470e4apfA6D5DsCpjD4R+G6zepxZujc2s+whBwMm4gOwNAaSJT6mg
	 28cGygtyTdAx/fzXTRyxZeA/hg8TVpeqqHS3f4K47pw/98MxjTHKo0hnJV+xyrIg0q
	 HwAkzaTnbMQCQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 12/28] KVM: selftests: Allow overcounting instructions retired on AMD Zen CPUs
Date: Tue, 29 Dec 2026 19:16:28 +0000
Message-ID: <20261229191644.694646-13-yosry@kernel.org>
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

AMD Zen CPUs (Family 17h+) occasionally overcount Instructions Retired
(PMCx0C0).

On bare metal (tested across two hosts each of Zen 3 EPYC 7B13, Zen 4
EPYC 9B14, and Zen 5 EPYC 9B45), measuring repeated loops of NOP, CPUID,
or RDMSR with interrupts disabled while counting PMCx0C0 (Instructions
Retired), PMCx0C2 (Branches Retired), PMCx1C1 (Retired Microcoded
Instructions), PMCx1C2 (Retired Microcode Ops), interrupts (PMCx02C),
and SMIs (PMCx02B) at the same time showed the following percentages of
loops overcounting PMCx0C0 by 1 (or more):

  CPU                  NOP (64 iters)   CPUID (512 iters)
  Zen 3 (EPYC 7B13)    ~0.0008%         ~0.035%
  Zen 4 (EPYC 9B14)    ~0.0011%         ~0.17%
  Zen 5 (EPYC 9B45)    ~0.0017%         ~0.13%

Each extra instruction in PMCx0C0 coincided with +1 in PMCx1C1 and
microcode ops in PMCx1C2 (+50 on Zen 3 and Zen 4, rarely +116 on Zen 4,
and +59 on Zen 5), with no extra branches, interrupts, or SMIs.
Overcounts also occur in userspace and inside KVM guests, and Zen 5's
PreciseRetirePmc2Manual bit does not suppress them.

Assume older Zen (Family 17h) and Hygon (Family 18h) CPUs are also
affected, and set INSTRUCTIONS_RETIRED_OVERCOUNT in amd_init_pmu() for
Family 17h+ so tests expecting exact instruction counts relax their
assertions to >=.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/lib/x86/pmu_amd.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
index be05086f6c013..bb4beca96f3a7 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
@@ -33,10 +33,25 @@ static u32 amd_guest_eventsel_msr(u8 idx)
 		return MSR_K7_EVNTSEL0 + idx;
 }
 
+static void amd_init_pmu(void)
+{
+	/*
+	 * AMD Zen 3-5 CPUs occasionally overcount Instructions Retired
+	 * (PMCx0C0), coinciding with a retired microcoded instruction
+	 * (PMCx1C1) and retired microcode ops (PMCx1C2), with no extra
+	 * branches (PMCx0C2).  Assume older Zen (Family 17h) and Hygon
+	 * (Family 18h) CPUs are also affected.
+	 */
+	if (this_cpu_family() >= 0x17)
+		pmu_errata_mask = BIT_ULL(INSTRUCTIONS_RETIRED_OVERCOUNT);
+}
+
 const struct x86_pmu_info amd_pmu_info = {
 	.INSTRUCTIONS_RETIRED = AMD_ZEN_INSTRUCTIONS_RETIRED,
 	.BRANCHES_RETIRED = AMD_ZEN_BRANCHES_RETIRED,
 
 	.guest_gp_pmc_msr = amd_guest_gp_pmc_msr,
 	.guest_eventsel_msr = amd_guest_eventsel_msr,
+
+	.init = amd_init_pmu,
 };
-- 
2.98.0.rc2.307.g244b56dba8-goog

