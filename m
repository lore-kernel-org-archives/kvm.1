Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797737538;
	b=ZkMIxft667Dr6J+OmuRTa8RoL3porBHUT3SZAISvQe0zw6B7nLyLm5ZMwILpr2D2aLZE
	 nBzTBubToKM43ZfYhbbqRYkJUfEtHoU0KR4EMp4dKDbr7T94xPhxk1pbhtRBSy06DgK0u
	 7R4dc2v9jN/nNrSzX7KVpmJ6CqZT8o0a7xtrTXeOGfVi2jAlowcnsiobyFziu/uPiNnGd
	 UqK0HHDDbMB/rAWccOnPgkJHtWZdpDgoV9/TX/tP0YJLkLSLyPhfVBTgyeEG21viOwbHd
	 8x9POxQr0w0moVc6sKrWvTowCKiuglYL4FKEAGYNknSZfkQKQiWiVVQy50ecvopVysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FrKozbDV7033ezFAtcVsGzrH0A8ZHjiwyd38J6K05Tc=;
	b=uFq3CCshW+fhWAodsIVf4bbUI9lcQKozEeY/qJBvp2fCkDwOpBXJciioYgBZes+h43pL
	 7gf0xhQXGAawl9NPKmp3vIubBEYxNDUhOY2dQ3FnQTPP0dHVi4LKwH3gruz1K9VzcS5pJ
	 n66kVWHmGg+aF5HFnFfIXQzth1sBXvkki9hsz3KSDIv3rA2UEpcyOltnJqA40SfHT702q
	 2X0Rb+j3kZ+8adtwtzB7NZU7YI3BLIKL17Fl/4jQ94C4QXPW01rIGHER/m8piCqDTZh5M
	 rD2Wa6eyItMN/iZZ4zWqB61Op0H8jOvNRtdyaLiWzNN6gptJIQjOTFj6ZLwEzRooiLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbC4tF5z;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98280606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 03:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98280606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbC4tF5z
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so80922a91.3
        for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 19:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797737537; x=1798342337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FrKozbDV7033ezFAtcVsGzrH0A8ZHjiwyd38J6K05Tc=;
        b=MbC4tF5zx2unGASyVaBY+DqJnKqJc3bPO3EzZquiLq6g78HJJ9z1takl3qUGNUvhKz
         z/S2ARfhJRU+CX/825XlqoNiIEdDfA0gJ8WGlgSDYQbZ11qtAX01mUhtG/mpukU9cUxi
         TVzFkx38c9FS2VlQ+RybSKy9eUOngJn0nGpXu3n3KfvQOC2hbc/tCMcMrYlu4p2DpAHX
         Fu6XNGZgarfh48EEXjyErF93kfYS95DaNVP5ZOKClSZ8XvKxwH+JCKmt7/o98DRco3JT
         sn13bLFVELvDY0IXu7rPqgZTzIk8i1pA/j0G6JhwrfKyJDVQsXjHZwk0bBcEfCyNWq3s
         pqug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797737537; x=1798342337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FrKozbDV7033ezFAtcVsGzrH0A8ZHjiwyd38J6K05Tc=;
        b=mYC/7wpeWewPMznHMK0xj+Jsdivuku1c2p3r9FKjIMypak3eW8aWq1EEpi8A/YBFyx
         8C053pVNpv7dT40EQoq4tsxl0EvTUiArA60yvKxmXMd+62ovCi62VsNe949eLWm4gZwu
         7rFMI6wes2iXpWorZOWoGAjf3WcpKJXxrsNdllSRWaLJtBQquINsjDTYBEtSKTl3cqGD
         WECvBrJ6RrTKaZIfVog0XONK+isGQpRhH0GZLcR8hp8Tr/IMDm8ko7PzBygfRVkZwQTW
         NWKAU9fmiTQUyKjKqIvBQCSU7uXpdOcQnXgcWSfA7Sb12TlZbAydOg28/sYNuQKxpHmA
         oMoQ==
X-Forwarded-Encrypted: i=1; AL+hErE9qeCeKtcHFNqlyeOOdMmGwPoB/UWS1GHoYavCBMnuFVjhmgXevusHy+poxTzSirMhnL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwiTEQEWbD3TY9IHc+o2ezsRM1W8E3fvogcBG9LSmpO7pu8uxI
	bnVmNd/y6fC7MGSWOofnVLuJA/5wXK9pt3wMb/NEEnVr0g9lE9ukT0dn
X-Gm-Gg: AZFdTZdNHgnA4+YaFPJlA1tbbfgxs+yspj05LUZzx7cXrt5GOHCxl/Kmv+wt0ez8zDJ
	Ugkefdgt8FHDjyAK8PKCezPxIB/BtICkKoW107JYn2CC3rEHWjcg159YP8G9sFLk3DCXlOViHo+
	apz+yd+43Rl2Ub1vbeXORt22xkAGSpQ5FuU+j2fZGFEKcNdogzzK98eU029Z9onCJLfGRzOyx/L
	+2YUFXBLaxthnwABXAod6NFnP7VPkTcRS0lUvpGyQz7dPwlPrllowLoZ4g4RQcfMp4HHDTaTihp
	UNCpTcqb4JoKfEy6/CbNZGkPTPrmFqTEDGXd7b5+A7Xay8rmbHrUjDNX/phXRc3ppebqFL73iyp
	q2S8KmHWzNgbdgh6UnmsKBYzad64iIZokDOWtHSUul8+DZUwutqf4hC81NtQVCL4rf2J20X++tH
	QbkWVc5zeI0cL2p2/WsmkRB/wos42g/8MRxPhIPaQirnyazwKge9Dtjh3SZJNwws9JZw5zNa4NQ
	lQkTJCMfgmpEjiXvnD4zayzPQd9jB6b1ib47FiUU0yZj0Nmhd3KfZBtEf0LmjcxHCKFGyfQHZ+Y
	5BOze8geyats3m7qTt2skPlxnxxknr8k2KkVOsrU5OUkHmArU3Fy49rlFPZVI7V+dRM=
X-Received: by 2002:a17:90a:ec83:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b9b4221ad5mr2741591a91.34.1797737536921;
        Sat, 19 Dec 2026 19:32:16 -0800 (PST)
Received: from fedora ([211.178.18.119])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143cbcsm2447898a12.16.2026.12.19.19.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:32:16 -0800 (PST)
From: UYeol Jo <jouyeol8739@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: shuah@kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	UYeol Jo <jouyeol8739@gmail.com>
Subject: [RFC PATCH] KVM: selftests: Test nested VMCALL with hypercall fixup disabled
Date: Sun, 20 Dec 2026 12:30:27 +0900
Message-ID: <20261220033027.246200-1-jouyeol8739@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The existing svm_vmcall_test verifies that executing VMCALL in an
SVM guest results in a nested VMMCALL exit.

Extend the test to cover the case where
KVM_X86_QUIRK_FIX_HYPERCALL_INSN is disabled. Configure L1 to intercept
exit instead of a VMMCALL exit.

Skip the new subtest when running under a hypervisor, as L0 may
rewrite the hypercall instruction independently of the quirk setting
in the KVM under test.

Assisted-by: ChatGPT:GPT-6.2

Signed-off-by: UYeol Jo <jouyeol8739@gmail.com>
---

Testing:
- AMD bare metal (Linux 7.2.11): both subtests passed.
- virtme-ng (kvm-x86/next): the enabled subtest passed and the
  disabled subtest was skipped.
- Before adding the nested-environment check, both subtests passed
  in virtme-ng with hypercall fixup disabled in L0.

Tracing L0 confirmed that it could rewrite VMCALL into VMMCALL
before the KVM under test handled the instruction.

Feedback is welcome on whether skipping the disabled-quirk
subtest under a hypervisor is appropriate, or whether a more
targeted approach is preferred.

The full selftest and KVM-unit-tests suites have not been rerun
with the final patch.

 .../selftests/kvm/x86/svm_vmcall_test.c       | 46 +++++++++++++++++--
 1 file changed, 41 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/svm_vmcall_test.c b/tools/testing/selftests/kvm/x86/svm_vmcall_test.c
index 7c57fb7e6422..fc0a6af677dc 100644
--- a/tools/testing/selftests/kvm/x86/svm_vmcall_test.c
+++ b/tools/testing/selftests/kvm/x86/svm_vmcall_test.c
@@ -17,31 +17,44 @@ static void l2_guest_code(struct svm_test_data *svm)
 	__asm__ __volatile__("vmcall");
 }
 
-static void l1_guest_code(struct svm_test_data *svm)
+static void l1_guest_code(struct svm_test_data *svm, bool disable_quirk)
 {
 	struct vmcb *vmcb = svm->vmcb;
 
 	/* Prepare for L2 execution. */
 	generic_svm_setup(svm, l2_guest_code);
 
+	if (disable_quirk)
+		vmcb->control.intercept_exceptions |= 1U << UD_VECTOR;
+
 	run_guest(vmcb, svm->vmcb_gpa);
 
-	GUEST_ASSERT(vmcb->control.exit_code == SVM_EXIT_VMMCALL);
+	if (disable_quirk)
+		GUEST_ASSERT_EQ(vmcb->control.exit_code,
+				SVM_EXIT_EXCP_BASE + UD_VECTOR);
+	else
+		GUEST_ASSERT_EQ(vmcb->control.exit_code, SVM_EXIT_VMMCALL);
+
 	GUEST_DONE();
 }
 
-int main(int argc, char *argv[])
+static void test_vmcall(bool disable_quirk)
 {
 	struct kvm_vcpu *vcpu;
 	gva_t svm_gva;
 	struct kvm_vm *vm;
 
-	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_SVM));
+	pr_info("Testing nested VMCALL with hypercall fixup %s\n",
+		disable_quirk ? "disabled" : "enabled");
 
 	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
 
+	if (disable_quirk)
+		vm_enable_cap(vm, KVM_CAP_DISABLE_QUIRKS2,
+			      KVM_X86_QUIRK_FIX_HYPERCALL_INSN);
+
 	vcpu_alloc_svm(vm, &svm_gva);
-	vcpu_args_set(vcpu, 1, svm_gva);
+	vcpu_args_set(vcpu, 2, svm_gva, (u64)disable_quirk);
 
 	for (;;) {
 		struct ucall uc;
@@ -63,5 +76,28 @@ int main(int argc, char *argv[])
 	}
 done:
 	kvm_vm_free(vm);
+}
+
+int main(int argc, char *argv[])
+{
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_SVM));
+
+	test_vmcall(false);
+
+	/*
+	 * When running nested, L0 may patch VMCALL into VMMCALL
+	 * regardless of the quirk setting in the KVM under test.
+	 */
+	if (this_cpu_has(X86_FEATURE_HYPERVISOR)) {
+		pr_info("Skipping disabled quirk test when running nested\n");
+		return 0;
+	}
+
+	if (kvm_check_cap(KVM_CAP_DISABLE_QUIRKS2) &
+	    KVM_X86_QUIRK_FIX_HYPERCALL_INSN)
+		test_vmcall(true);
+	else
+		pr_info("Skipping hypercall fixup disablement test\n");
+
 	return 0;
 }

base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.56.1

