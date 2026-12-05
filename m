Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431156;
	b=BMjbkwyu9cPKFV8tBYvhUswl+ZHqLdDGlIzdKct/d6Fr/pifRebnQhWck/XLns3LaLlm
	 /XpON7ovlFAoRDbjEIfMvmnuQOZxM50yUsTV0KLonjJoub8FsTiCGJ4Bn8dDWAoD1yv+Z
	 f0yrR4gtoPiMI5a1x523P0bZqtZPGW+0GXJ+x5hmFLfVZhwFGSr1E7mxe9R7VtqnJO58u
	 lzgKdy+Plq0s6/yrQA7qDZxPYx7iDy+kjAq8pVefubpqVdGJdwOyJv4pWi7ZUCInqQDhU
	 qKsNIZ6/0V3RFUfyJOmqNLpNxdL4NSJfFq9Bzh/J9CMjUsU7W75dSmd5/LnlVzzqD4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=0tvHIlH2KyBQglSrVjAZR2axbq16SIrtF60MhvZTuyA=;
	b=tPWUVm9DzXKhRRmAK7+FCdMj9MTiLE4Ns0u0UYwFvy0zusBfU81rOAdwYTcr69u28ZYa
	 sJzsfDAe2rOj9kGrU+4wdfzbU0XtKTaX7G2KZ2wDzTNAu0OsNWTGFEkHg8Qd88CDcvPeB
	 YOAbRhCpiqRXWravETEa2vdJZutDyqH3dFTMoCMBZMV7KmVg86lpj6W1MWKaKuwVg7bjl
	 FWenOoUq7zRnYCPzv0/AoToaqhDAxiQ1C8my+bxBB8T2wjxcgr2PEFMllz7bFDlilHGQh
	 eO80D81XEvsDcQOFIGgfbHaHkKQ8vx02RqiGNrApyp21CxbIKc76FBupioFvNca2lNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YH8O99S4;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E3E60A3812
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 00:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E3E60A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YH8O99S4
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so17471065ad.0
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 16:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431156; x=1797035956; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tvHIlH2KyBQglSrVjAZR2axbq16SIrtF60MhvZTuyA=;
        b=YH8O99S4sRZqYqwm/24BUZGA6VLIWcCSNwKRFlMh2cJfCUMi/9HFizLF2uL7L8yBOM
         uFdnhZQfuE6ilE1cXQKaKvgpQL8rziEaWEw2k/HH+BBnjl/DnnVhl+g+tK+LMiJ877Vn
         +0Z7FOpuAKyB+4RgHjn264ydbSYdw3z5k052+knxZFVpI1vCmE6CYKDnhKloFzsCkQX+
         SAgkrNJ/CBUjgsdlG8GjZWGS08WnuYVO54IULx94nZPqXA1h3KFp1gvtX+X5isbvZ8ti
         n1EdoZibYy80TieCbSN+7dUMFtZXqyK/uJMYDSomd1nx7G7ctfWZeUYzRhsces7xaEbR
         3zMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431156; x=1797035956;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0tvHIlH2KyBQglSrVjAZR2axbq16SIrtF60MhvZTuyA=;
        b=REvTxrQwObVIT+AOoHaDBA8UJ5uz1k8OjcG04KFmfgRNbllZiUeitwVRRu5/W7Zvuj
         5Ne/uaADuTF8oY1P30BnmN43yQKYgcaFmBDgWd7DFkA3Zv3xObRBIF1adt3i6I/En/og
         aZ6yBb2HiJG9IvwGKv4ZxyGePTAh/cqJwahsAxGkQ8ci+SEroonW0gRwcwxUsvzCgI4S
         yw0cJZbCn1qcxPX2NucUdQxK42h1MwSr3FMAdBtQdzmtahLU97QBJ+fhUezUE4x/78WZ
         Cib4W8SiK5LXXpKqKTQACCUng2LwCB8F0/q8GkRZmD3w+lKqujDa4dCIXKPqpSltRxFk
         7Erg==
X-Forwarded-Encrypted: i=1; AL+hErHBwAbOMO5ipbHDRzhNb+M4OfaVkZ9HQHcPrjPnZ9RP+VmuXzZJiM4R2Gn2Yg0gqN5FCog=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu/v0SqxRgs3P2/IbUU1/wYomBDio+6uqBDmnUwopEIdpZJsjP
	WisNbjE4rDXkGExvxwXbkqg8m/JdomrWh9WqtDEhkO6DpAPB791oJClUFufnCbUScdCEME0nsu4
	uYWp09g==
X-Received: from plblq4.prod.google.com ([2002:a17:903:1444:b0:2e5:ffbf:77d8])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2acc:b0:2ef:da10:bea3
 with SMTP id d9443c01a7336-2f1ba135609mr32407615ad.11.1796431155599; Fri, 04
 Dec 2026 16:39:15 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:43 +0000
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=2980;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=mHBpThlkEETPAbwjMejRfyMur6Hw8wGIkQE5A739tMI=; b=aX30scyOGH/ECTUit4XmzDy3YpyUa9nupTp32MGbcP64qUPumFJnM6qeZWcg6LAcR5jWzIlME
 pQwtuS8URbhA6iCrqeJTeSXjM8vVnhm2WERu+HP+3c1ER1coswTqIK8
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-8-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 8/9] KVM: selftests: TDX: Add TDX MMIO reads test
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

The test verifies legal and illegal MMIO reads from the guest.

Co-developed-by: Isaku Yamahata <isaku.yamahata@intel.com>
Signed-off-by: Isaku Yamahata <isaku.yamahata@intel.com>
Signed-off-by: Sagi Shahar <sagis@google.com>
Co-developed-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h |  7 +++++
 tools/testing/selftests/kvm/x86/tdx_vm_test.c     | 36 +++++++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index 055756b74b45..7e691f2b3ff4 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -21,6 +21,7 @@
 /* TDX hypercall direction arguments */
 #define TDVMCALL_IO_READ			0
 #define TDVMCALL_IO_WRITE			1
+#define TDVMCALL_MMIO_READ			0
 #define TDVMCALL_MMIO_WRITE			1
 
 u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15, u64 *out_r11);
@@ -53,4 +54,10 @@ static inline u64 tdx_mmio_write(u64 address, u32 size, u64 data_in)
 			  data_in, NULL);
 }
 
+static inline u64 tdx_mmio_read(u64 address, u32 size, u64 *data_out)
+{
+	return __tdvmcall(TDVMCALL_MMIO, size, TDVMCALL_MMIO_READ, address, 0,
+			  data_out);
+}
+
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 06748ffaebdc..80d1cb1f8d1a 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -219,6 +219,42 @@ TDX_TEST(verify_td_mmio_write, guest_mmio_write)
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
 }
 
+static void guest_mmio_read(void)
+{
+	u64 mmio_gpa = TEST_MMIO_GPA | PTE_S_BIT_MASK(&guest_mmu);
+	u64 data = 0, ret;
+
+	ret = tdx_mmio_read(mmio_gpa, sizeof(TEST_MMIO_DATA_VALUE), &data);
+	GUEST_ASSERT(!ret);
+	GUEST_ASSERT_EQ(data, TEST_MMIO_DATA_VALUE);
+
+	ret = tdx_mmio_read(mmio_gpa, 5, &data);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+
+	/* Unshared address should fail */
+	ret = tdx_mmio_read(TEST_MMIO_GPA, sizeof(TEST_MMIO_DATA_VALUE), &data);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_mmio_read, guest_mmio_read)
+{
+	struct ucall uc;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_MMIO);
+	TEST_ASSERT_EQ(vcpu->run->mmio.phys_addr, TEST_MMIO_GPA);
+	TEST_ASSERT_EQ(vcpu->run->mmio.len, sizeof(TEST_MMIO_DATA_VALUE));
+	TEST_ASSERT_EQ(vcpu->run->mmio.is_write, 0);
+
+	/* Provide the data requested by the guest */
+	*(u32 *)vcpu->run->mmio.data = TEST_MMIO_DATA_VALUE;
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

