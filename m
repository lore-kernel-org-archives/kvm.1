Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571835;
	b=lqivm5EKO+i4Rq47uv+8hVZdnMI92ukCzreFiLfC1zNHf5wTO5szZGVPcqadpv46I3sS
	 GF/wPjAlEKmyZJkUSZiVKQ3R6Wap1A7EG9xLTjKzG/zb8R+rmaijvsNUgKwpRqf+sQM38
	 se4Xxj6cH0ohwo+4wuRqlANKyXbU7BtY/o47w4HLzYtnBcpzc6fzGoxkva9wEWOnEllT1
	 9tWixsnMpHcz4JkRif9Z6Ce00c8M/oeujTyENOYQaMn6QLur+JTQpP65LsTKXj0FuroPd
	 qEChfGtB95nKDuvw+PhPzUW1EZM5HZEG6jzT6hiZMnVtAez4/W4gkg6Dpvl/Huhw8Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MpVJBx3Vit6dYG7OEulkUeDZ9vvhz6hRAfSfAkTexoc=;
	b=LziSNw4sJxJYDnC9ltnQ7Od0axOqVf5qgV8iJb0DWw8Hs5+iapgMIv8+cXWJIKk4xxHg
	 S/NjGUTrG7kGrhaXIUdI4bO+IQJ7iyj1wTuHLIuEKy9pw0ePAwVDUsNjOE6s+a5+KSHCF
	 lJ8Yo2wmM13pynYm/Q0O5MN4w298/4vqW7hLQ7MnlFRh9KSVO1OTBuJ7RADWakqhDiohS
	 f/YwiSf8zrv/f57Ae4wZtj1500yjoqRi91v1GJ+aqZUt1YAQzMhzjQ31wJSYY4e7HKLEa
	 i0v8gS93QQP8XpuHXqzCrlm8RlNTGp/1E26rGPByiSh7arLmRmqeXE73i3a3EP+rC5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSVNDdt7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5069606B8AB;
	Tue, 29 Dec 2026 19:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSVNDdt7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277A91F00AC4;
	Tue, 29 Dec 2026 19:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571835;
	bh=MpVJBx3Vit6dYG7OEulkUeDZ9vvhz6hRAfSfAkTexoc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RSVNDdt72+G8fXJ/R4wlYHucOTRNzc/tq3jGeoFXz3lHkIKqE5P0Zt+yIwIOLvqc+
	 G75tN8eLI0P0mRFt/AYBzlQJFhbt+LVADhky5vSOaYh2z96xHsQgOW2iqB+Thb/A//
	 0i5kgtFUnecLb5wv58RF/bjPtM3zz2QnZaW7IJv+yY+xvyL5wlW4zSK0moFlbRbusr
	 iyZWuvjnFoKD7drobEI4VszbAF41UrMlQa5I9xOKLpzF1TBzRKeU+FwXvrCwpaAUsS
	 X0FW/EnaUHyHCFFGR+X2GLqmz00ywsUqSE4h2O6ohHbbhmCs1scJbSXLUStDJT15vG
	 Kf86XflyAvQVg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 23/28] KVM: selftests: Verify emulated PMIs arrive right after the WRMSR
Date: Tue, 29 Dec 2026 19:16:39 +0000
Message-ID: <20261229191644.694646-24-yosry@kernel.org>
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

When testing EMUL_PMI, KVM emulates the enabling WRMSR, retires the
emulated instruction (wrapping the counter from -1 to 0), and injects
the PMI on the next VM-Entry before any subsequent guest instruction
executes.  Without checking the interrupted RIP, if KVM ever failed to
count the emulated WRMSR -- or evaluated whether the counter was enabled
based on its state before the WRMSR (matching Intel hardware behavior)
-- the counter would remain at -1 and overflow on the following
instruction in hardware, silently losing coverage of KVM's
emulated-overflow PMI injection path.

Track the active PMI type, move the enabling WRMSR into a noinline
guest_wrmsr_enable_pmc() helper with an inline asm label directly after
wrmsr, and assert in guest_pmi_handler() that EMUL_PMI arrives at that
label.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../testing/selftests/kvm/x86/pmu_pmi_test.c  | 33 ++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/x86/pmu_pmi_test.c b/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
index b60d6034c4ceb..f3898c563b7f8 100644
--- a/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
@@ -27,6 +27,26 @@ enum pmi_type {
  * READ_ONCE/WRITE_ONCE prevents compiler hoisting across wait loops.
  */
 static u32 nr_pmis;
+static enum pmi_type active_pmi_type;
+
+extern char enable_pmc_wrmsr_end;
+
+/*
+ * Force guest_wrmsr_enable_pmc() to not be inlined to prevent
+ * enable_pmc_wrmsr_end from being defined multiple times.
+ */
+static noinline void guest_wrmsr_enable_pmc(u32 msr, u64 val)
+{
+	/*
+	 * Use an inline asm block instead of wrmsr() so enable_pmc_wrmsr_end
+	 * sits directly after wrmsr, allowing guest_pmi_handler() to verify
+	 * KVM injected EMUL_PMI on the emulated WRMSR itself rather than the
+	 * counter overflowing on a subsequent hardware instruction.
+	 */
+	__asm__ __volatile__("wrmsr; enable_pmc_wrmsr_end:" ::
+			     "a"((u32)val), "d"((u32)(val >> 32)),
+			     "c"(msr) : "memory");
+}
 
 static void guest_enable_pmc(u32 pmc)
 {
@@ -45,7 +65,7 @@ static void guest_enable_pmc(u32 pmc)
 		      pmu_info.INSTRUCTIONS_RETIRED;
 	}
 
-	wrmsr(msr, val);
+	guest_wrmsr_enable_pmc(msr, val);
 }
 
 static void guest_disable_pmc(u32 pmc)
@@ -75,6 +95,16 @@ static void guest_pmi_handler(struct ex_regs *regs)
 	global_ctrl = rdmsr(pmu_global_ctrl_msr());
 	wrmsr(pmu_global_ctrl_msr(), 0);
 
+	/*
+	 * KVM injects EMUL_PMI on the next VM-Entry after emulating the
+	 * enabling WRMSR, before any subsequent guest instruction runs.  Verify
+	 * RIP so the test fails if KVM did not inject the PMI on emulation and
+	 * the counter instead overflowed on a following instruction in hardware.
+	 */
+	if (READ_ONCE(active_pmi_type) == EMUL_PMI)
+		GUEST_ASSERT_EQ(regs->rip,
+				(unsigned long)&enable_pmc_wrmsr_end);
+
 	/* Intel auto-masks LVTPC on PMI delivery; AMD leaves it unmasked. */
 	GUEST_ASSERT_EQ(!!(x2apic_read_reg(APIC_LVTPC) & APIC_LVT_MASKED),
 			pmu_info.lvtpc_masked_on_pmi);
@@ -120,6 +150,7 @@ static void __guest_trigger_emul_pmi(u32 pmc)
 static void guest_trigger_pmi(u32 pmc, enum pmi_type type)
 {
 	WRITE_ONCE(nr_pmis, 0);
+	WRITE_ONCE(active_pmi_type, type);
 	wrmsr(pmu_global_ctrl_msr(), 0);
 	wrmsr(pmu_global_status_clr_msr(), rdmsr(pmu_global_status_msr()));
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

