Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431158;
	b=UmYUqpzgbeZqelIxf0834TCPOCYDZ25hbuflhd2f/oxTvoAmn9+ampfJTteBuyEQ/DRD
	 YQbAvnZUlT7R8/emZaW+v14s//xcCyhU+59rv8pfccnYTlMYD9/R5RXqKnrgyuGKiBMw6
	 vQRKS+0nJ2lFBQFCfoF+RYF2r8yss60JuMX3JC1EcbcHnL80r4BF1CSk0OvaG7yDBAA2q
	 W1a4M4TVxMz/7qiP9RSPkVrAbpG4QrHPTPAp5N8dPp77L+1AaPP4VN4iBSklGEufQX8R9
	 4pRdNE8XtnXTskDSTbcmm58rDV9/wYkb3rj+GsjOjPI482VgTJSncTOhHMpYftCsOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uJEZ5XllMOnHzYZDIVq91CVvd6+Lzov95qNOZcbUUo8=;
	b=vxbbLTX1cTCfr5IQHNAnQi3mmD8B73ezIROc0328qwdqAR6eum2Ht20Cx3LUqjw56XGl
	 sS5x1REesvjl/4K6XeZV0olNTgrj0NslhN5xPBnwc0JPuG8P+I4n622Q+zTqjJ2xFD71l
	 //AJswkEM5MSoALyVBAvY62B2t0HLk4Se3CrBAXzFRc56hDwftZcKucTml1zTmoGPOsSA
	 mFiuzYIPdebFzHqnPCnhPfz7IvIpH2pRVyayqtq6dC7nqCh9n/3JV08ANr5k1Xw0avjog
	 hOWi/rzpDbfJiF2hdyW/2xd4wLIEz3iY4Vc4EP4dgzNDkBb9Xbt1Du9UB0dUI8hwecg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ViXELOxy;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA97860A3836
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 00:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA97860A3836
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ViXELOxy
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f14314e32eso10919585ad.1
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 16:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431157; x=1797035957; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJEZ5XllMOnHzYZDIVq91CVvd6+Lzov95qNOZcbUUo8=;
        b=ViXELOxyYCNjatql4pCy9g67wDRQ6e5KzRU5Egtzzw/a0s9jFo7PexMFHQaUsxvlHk
         iXEVeE3m1tvGMU2ZlGFgOFMEkbysX0KXPzZ0TlBBPZx7fKbQANsHX/J0NfkVuspjANoM
         YANWah+9Yzl+WGZYl8eZqU4efEq7MHg+K0EktT7Db4Qc2u6sux8peKJ8KELvWKFMb/Zs
         8YeHXo2cfY0rCFPkdBSZCs6oAEKkVsLebuT/y7yJnJ+yZX0/80pjImmKL9XsCsdU52N2
         ep6ty7u8ZlrW0wirGKcsU8/0JLpbrNtUVbe/+ep56Cr9H5hFdBHaRsdGju9zIDfWRgM8
         T8Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431157; x=1797035957;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJEZ5XllMOnHzYZDIVq91CVvd6+Lzov95qNOZcbUUo8=;
        b=vaZyg80qxEWPwbJSqzEvZC8ux4RiqeLG8pwpJ+Sc51tNEi6zzhxFM8p2Of5zjCbaG6
         INcTIqGkTrQQlS69kyh6hxUbRBLe52u7BEEkfpcYu1kiyiPsGRq0bBv6OyUkmfsZqDbn
         yM61gzpoUurxWwvrL52TO4ybLM+fGZfPp/VxS3NXqTHSJSglqSiFUNl46mkrs1tIAZVE
         N4Ud4rai2d4or/vZL7d9AK2Xxu0Nj+JLCMhGhBZhxY42V71Cyl/6ZDhLRQRNQE5RFL0p
         y55PBVfgPHhJxVZDXYjBm3kiQNmPnxNDVGEIZIvKhwpqv2HglP4xjdmndYB6xP15pA5L
         TyCA==
X-Forwarded-Encrypted: i=1; AL+hErFtCMBxw3QQwqg94ra1l8p/iHs7Nq4ip3ZuqBRK0pVAIxraogM9ZzPq8s4Powh3os5x+2w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kCZt3GaXc07aYhw/TxeAXtqGDaBwSviTbn+SEFTTmXqriidkI
	igPQJkG+bMYenrK0PFs/ZHBWwNbgBIyoYdwYBY9cktIswy/Z3jR5RT+MRFzBM6tlR64OhrLQIAv
	iXJAjRg==
X-Received: from plhj7.prod.google.com ([2002:a17:903:247:b0:2f0:f191:89ae])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:ce82:b0:2ef:ced4:35e8
 with SMTP id d9443c01a7336-2f1ba223741mr35096515ad.52.1796431156829; Fri, 04
 Dec 2026 16:39:16 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:44 +0000
In-Reply-To: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Developer-Key: i=wyihan@google.com; a=ed25519; pk=cRi0fKzS5BMxlHyHY2pJv3w/1zcgfYKr6EYGYppdMYc=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=3844;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=FAC1XdYK+MFO1LLwwpxy7loBzm5IfeVjCxBZQul9xNo=; b=XxXhtLG4UNYnPg/nOoDr4pLPzZApI4DUmaQsJFZdhooY0tZplSSOySMmsB965ThLif8cuQhqv
 mghshLTEGN1CdXRbYrQ6/oK0dHU/GobFEXaedS3r32gUR6Ap+Q9hUQi
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-9-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 9/9] KVM: selftests: TDX: Add TDX CPUID leaf 0x1 test
From: Lisa Wang <wyihan@google.com>
To: Ackerley Tng <ackerleytng@google.com>, Binbin Wu <binbin.wu@linux.intel.com>, 
	Chao Gao <chao.gao@intel.com>, Chenyi Qiang <chenyi.qiang@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Ira Weiny <iweiny@kernel.org>, Isaku Yamahata <isaku.yamahata@intel.com>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-kselftest@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
	"Pratik R. Sampat" <pratikrajesh.sampat@amd.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Roger Wang <runanwang@google.com>, 
	Ryan Afranji <afranji@google.com>, Sagi Shahar <sagis@google.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Andrew Jones <andrew.jones@linux.dev>
Cc: Jeremiah McReynolds <jmcrey@google.com>, kvm@vger.kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, x86@kernel.org, Lisa Wang <wyihan@google.com>
Content-Type: text/plain; charset="utf-8"

From: Sagi Shahar <sagis@google.com>

Add a test that verifies KVM's TDX CPUID/XFAM setup (KVM_TDX_INIT_VM)
and vCPU ID initialization (KVM_TDX_INIT_VCPU) through CPUID leaf 0x1
executed inside a TD guest.

Co-developed-by: Isaku Yamahata <isaku.yamahata@intel.com>
Signed-off-by: Isaku Yamahata <isaku.yamahata@intel.com>
Signed-off-by: Sagi Shahar <sagis@google.com>
Co-developed-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Lisa Wang <wyihan@google.com>
---
 .../testing/selftests/kvm/include/x86/processor.h  |  2 +
 tools/testing/selftests/kvm/x86/tdx_vm_test.c      | 45 ++++++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/processor.h b/tools/testing/selftests/kvm/include/x86/processor.h
index 3e4351ccb359..6da71c735077 100644
--- a/tools/testing/selftests/kvm/include/x86/processor.h
+++ b/tools/testing/selftests/kvm/include/x86/processor.h
@@ -170,6 +170,7 @@ struct kvm_x86_cpu_feature {
 #define	X86_FEATURE_MWAIT		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 3)
 #define	X86_FEATURE_VMX			KVM_X86_CPU_FEATURE(0x1, 0, ECX, 5)
 #define	X86_FEATURE_SMX			KVM_X86_CPU_FEATURE(0x1, 0, ECX, 6)
+#define X86_FEATURE_FMA			KVM_X86_CPU_FEATURE(0x1, 0, ECX, 12)
 #define	X86_FEATURE_PDCM		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 15)
 #define	X86_FEATURE_PCID		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 17)
 #define X86_FEATURE_X2APIC		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 21)
@@ -177,6 +178,7 @@ struct kvm_x86_cpu_feature {
 #define	X86_FEATURE_TSC_DEADLINE_TIMER	KVM_X86_CPU_FEATURE(0x1, 0, ECX, 24)
 #define	X86_FEATURE_XSAVE		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 26)
 #define	X86_FEATURE_OSXSAVE		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 27)
+#define X86_FEATURE_AVX			KVM_X86_CPU_FEATURE(0x1, 0, ECX, 28)
 #define	X86_FEATURE_RDRAND		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 30)
 #define	X86_FEATURE_HYPERVISOR		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 31)
 #define X86_FEATURE_PAE			KVM_X86_CPU_FEATURE(0x1, 0, EDX, 6)
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 80d1cb1f8d1a..5de0ffccf075 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -255,6 +255,51 @@ TDX_TEST(verify_td_mmio_read, guest_mmio_read)
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
 }
 
+static void guest_code_cpuid(void)
+{
+	u32 eax, ebx, ecx, edx;
+
+	cpuid(0x1, &eax, &ebx, &ecx, &edx);
+	GUEST_SYNC3((u64)eax, (u64)ebx, (u64)ecx);
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_cpuid, guest_code_cpuid)
+{
+	u32 guest_max_addressable_ids, supported_max_addressable_ids;
+	const struct kvm_cpuid_entry2 *supported_entry;
+	u32 guest_initial_apic_id;
+	bool guest_fma, guest_avx;
+	u32 eax, ebx, ecx;
+	struct ucall uc;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_SYNC);
+	eax = uc.args[0];
+	ebx = uc.args[1];
+	ecx = uc.args[2];
+
+	supported_entry = get_cpuid_entry(kvm_get_supported_cpuid(), 1, 0);
+	guest_max_addressable_ids = (ebx >> 16) & 0xFF;
+	supported_max_addressable_ids = (supported_entry->ebx >> 16) & 0xFF;
+	guest_initial_apic_id = (ebx >> 24) & 0xFF;
+	guest_fma = !!(ecx & BIT(X86_FEATURE_FMA.bit));
+	guest_avx = !!(ecx & BIT(X86_FEATURE_AVX.bit));
+
+	/*
+	 * Verify KVM's TDX CPUID/XFAM setup (KVM_TDX_INIT_VM) and vCPU ID
+	 * initialization (KVM_TDX_INIT_VCPU) through guest CPUID leaf 0x1.
+	 */
+	TEST_ASSERT_EQ(eax, supported_entry->eax);
+	TEST_ASSERT_EQ(guest_max_addressable_ids, supported_max_addressable_ids);
+	TEST_ASSERT_EQ(guest_initial_apic_id, vcpu->id);
+	TEST_ASSERT_EQ(guest_fma, false);
+	TEST_ASSERT_EQ(guest_avx, false);
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
+}
+
 int main(int argc, char **argv)
 {
 	TEST_REQUIRE(is_tdx_supported());

-- 
2.56.1.915.g69d5ec7298-goog

