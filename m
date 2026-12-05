Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431156;
	b=14f4Wo8+EBrMidBSlTmKgliubhAzB8EcJ+RhiKuBok7dmn0/S706VdMQtNWA1b3VtWzE
	 hL4WNcCFzjM8RZnN9q86E9HHhrowq9Qiqey7SoQ5YAmXxJHg4xBGMXuXG+prkg91tTB2z
	 A61UxtJAA/+OxUYskHHV7GtsENiCPkhyZO3fcDPKobEXhlUMq6D/02SApOgPgqvCPp4NB
	 cmIiO/3KrJvdWeILNAOQ56VuVS5a7+eCz7WbceOZMHCueefGEYYKNio4TZs3pDaYwvyT0
	 VWEBa46lqZwebsIWeU5U1LFMYDxJeDg7ix1YanomZIFTbbwfIzLHbn2C3qvIH6CIgmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rS9xcTpiqhVYzk6nwdVDV/jw6oPQqd/BOuYqgUUULKk=;
	b=tPERStyWoGmBGE14MZWlF+4NOHLal9mS7TRMk5qgEh2T4dhZxwZ7oLY0Wtnz+C7mn80j
	 YfvCztOGVaybt3KLmMB8WKxx1KhJtQg0lzEvhVuak1thMvWU6GNp3C7KlSAz8f3ubg5dr
	 j2cpxhpm260ErjTnU9DiWjseEbPBqoP6CQWQKLGXgohtaNRCPaO8z+lBBe1Xz5yiutYOK
	 HhYAqT19XDZ7YjMMuJ5XqQLWeaozxYStAB6cPFfFjeWJ89yJ374vdDQCx969ltAlVvUG8
	 go2k0K04DPzfZClzQULvSYIU8r4O7vFaoTwG1P2G9l05xbHIJe3BY2CVMdbPCFNoAnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dw1TQpPD;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB24F606A69F
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 00:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB24F606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dw1TQpPD
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so20486715ad.2
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 16:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431155; x=1797035955; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rS9xcTpiqhVYzk6nwdVDV/jw6oPQqd/BOuYqgUUULKk=;
        b=dw1TQpPD+LWNRiCBykKhCH3+7Ere9uYhlALsfxnNkuvpQjjUiiQPKnS24Ec3e0lhPd
         20+PC2zpDm/uUbBrenVLU46/aDuAeORe0/J9Ev2jrVh/srXsSJ7rK1SjoXInhHJv+D42
         au8QGEXn4y90R/Vj3NsWy2EKJkT6L4PHcug6jXqdbFi1JC9doWTBQd1urcyFsrg9vLEI
         Zo3bNQgePu0DCElL3m2EI0Bh5JvJuPgYTppUjfeHAXYxjlXvOp6XW9+8KpeBCQN4bgGF
         Q+vLLS4XBWVk8ihv/amTXRiyyHUELK3evAI3FWxnjA1xzmrQVvPAdRR37TYaO8JoSrP4
         aI0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431155; x=1797035955;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rS9xcTpiqhVYzk6nwdVDV/jw6oPQqd/BOuYqgUUULKk=;
        b=oyH9fAFT7AjTFg+Wa+4/m62nqC8uyIkz41wrvGReDi6wZEnps9suQlYxDA54PRtLHv
         pHxdU7RMAfXk69Ar+cB1ZxUB2q1EpKity8hirQeqnU9bmyGFkLNn3vUJiS2AqvvwDyq2
         ZQltzlFp+ZTqZSzySOdxw2OU2r2EX24bgTEhWBMWd54Paky23IHWHM/V8DtXYTvBgIO3
         S/wFhgIWJwGit3Kub2UJoxKaKcN/VbEGHOuw+CzjzJxmKOok4pmFlgM5S0Pfdw2028ij
         hEPNpzbjSNIQPjTaTPZf9of4WTojf+/9PoRevp2kHkyCU0AB/+KC1OAUSRMVdaUYx6TL
         omsw==
X-Forwarded-Encrypted: i=1; AL+hErHyNpRqvC96aadJVv2jsdW7NUcs4WLnf10q7yWR+VuIFSTM3QMAwIi3L7VQzO8PVQNW8Vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuz6R8Fj1LsO+aKqbNakob1euLASvZyckFOsWSzDpJVGNYen1d
	iRDpywa9iIVU7u7xfG6G7zB4wh7zZD51rfoxYScwh1ekayMpcoPSBsb1pV7IEO+I6V0WTjNrTEG
	7iw3niQ==
X-Received: from plnn2.prod.google.com ([2002:a17:902:d0c2:b0:2ef:e2d8:5cc3])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2a83:b0:2eb:3599:aa2a
 with SMTP id d9443c01a7336-2f1ba236550mr37646925ad.56.1796431154794; Fri, 04
 Dec 2026 16:39:14 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:42 +0000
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=3128;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=HBQzcAK0j4E2eCXNsOfExZ7ZiEP1S/2m0puqO7GZ6go=; b=CMh0h3o3C7dKBbuxUTEc8bWvYt9woS9dJajI9kCvkViL2TW4I0RRTCevnwzZueLL1b9QfJE02
 xKiI2VyUBCEARizvjCDebGFyE4QmYGxizoVfzy4HoYBUTiIgcCvSuMK
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-7-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 7/9] KVM: selftests: TDX: Add TDX MMIO writes test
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

The test verifies legal and illegal MMIO writes from the guest to the
host.

Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h |  8 +++++
 tools/testing/selftests/kvm/x86/tdx_vm_test.c     | 41 +++++++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index e0916d9bce4b..055756b74b45 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -8,6 +8,7 @@
 #define TDVMCALL_IO				30
 #define TDVMCALL_RDMSR				31
 #define TDVMCALL_WRMSR				32
+#define TDVMCALL_MMIO				48
 #define TDVMCALL_GET_TD_VM_CALL_INFO		0x10000
 #define TDVMCALL_MAP_GPA			0x10001
 #define TDVMCALL_GET_QUOTE			0x10002
@@ -20,6 +21,7 @@
 /* TDX hypercall direction arguments */
 #define TDVMCALL_IO_READ			0
 #define TDVMCALL_IO_WRITE			1
+#define TDVMCALL_MMIO_WRITE			1
 
 u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15, u64 *out_r11);
 
@@ -45,4 +47,10 @@ static inline u64 tdx_msr_read(u32 index, u64 *data_out)
 	return __tdvmcall(TDVMCALL_RDMSR, index, 0, 0, 0, data_out);
 }
 
+static inline u64 tdx_mmio_write(u64 address, u32 size, u64 data_in)
+{
+	return __tdvmcall(TDVMCALL_MMIO, size, TDVMCALL_MMIO_WRITE, address,
+			  data_in, NULL);
+}
+
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 935d9463fd3f..06748ffaebdc 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -178,6 +178,47 @@ TDX_TEST(verify_td_msr_read, guest_msr_read)
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
 }
 
+#define TEST_MMIO_GPA		0x80000000
+#define TEST_MMIO_DATA_VALUE	0x87654321
+
+static void guest_mmio_write(void)
+{
+	u64 mmio_gpa = TEST_MMIO_GPA | PTE_S_BIT_MASK(&guest_mmu);
+	u64 ret;
+
+	ret = tdx_mmio_write(mmio_gpa, sizeof(TEST_MMIO_DATA_VALUE),
+			     TEST_MMIO_DATA_VALUE);
+	GUEST_ASSERT(!ret);
+
+	ret = tdx_mmio_write(mmio_gpa, 5, TEST_MMIO_DATA_VALUE);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+
+	/* Unshared address should fail */
+	ret = tdx_mmio_write(TEST_MMIO_GPA, sizeof(TEST_MMIO_DATA_VALUE),
+			     TEST_MMIO_DATA_VALUE);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_mmio_write, guest_mmio_write)
+{
+	struct ucall uc;
+	u32 data;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_MMIO);
+	TEST_ASSERT_EQ(vcpu->run->mmio.phys_addr, TEST_MMIO_GPA);
+	TEST_ASSERT_EQ(vcpu->run->mmio.len, sizeof(TEST_MMIO_DATA_VALUE));
+	TEST_ASSERT_EQ(vcpu->run->mmio.is_write, 1);
+
+	data = *(u32 *)vcpu->run->mmio.data;
+	TEST_ASSERT_EQ(data, TEST_MMIO_DATA_VALUE);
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

