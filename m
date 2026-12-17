Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504018;
	b=aNAWkL2hBh8pfVk2czOhK6gPzFJjTHqKKCHg6OlV0VafhfDeHTKiuwQHq/H2rZJ6PSqO
	 /lL0nWCWz/EKY8WkKQZnwYYTpKTnvjc3B0mlJYVZ1cXvcCPzKmbj5r0lbaO1VzAbyVV0B
	 Fz+H5pBZ8WU1zLOk14kBbAHM7STzfnS7U5BwaZoOlqMZwBi/Dll6KgHW5SvhqIoYemDE/
	 fgeIua7bjYcFy1tz0/gWwbDa5ach9IRYsmyzQax62+KVem+2hZPlKn5Xw7b2UV1CTbIB4
	 nS/q7AD73dQcjQrs9dYaa85LFocvq3U/NHdp8/TpeYgkyjdGayhpVcUjJKUtY3Q1urA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504018;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V6z7vIB4jcIzYTzI6fhFRfeS2VjZTpjGSJo0nC4XB0U=;
	b=uewZ5hTnvStwdOM68TdYb18h5XPKLwlb0iqp9ufitUhG4Frxl/bFWH+ibcWQr4KSX3k7
	 S510CUN9Or7abwkHk4a4ymRDmucaxCfIocIafWvPZeInlVaIyMQq8Nn1Yz34bhB+5/Iht
	 1Bar6Sm1olua9HNd4+vEINm8aJyxcllJt6U3Yq/c/BL6TFD8dgTLagZZVLI0gV/nVRJw3
	 1MTSe9+qsslpMMBuZjVWmkyH73k5auus/aAw4omwaFGivbxBHwc9q5nr07slZmx2/3I5M
	 DBOXIImPJ2CbNiTq6CH5TMG7O2TAu6tKUWBM8MtaKDtrTITZpqJ06BBEE+7fNw8o/ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crHdovnd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A16606A332;
	Thu, 17 Dec 2026 10:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crHdovnd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797504018;
	b=VgN/DIh2P9/hJHqyQRa60D1FONJXANDrzrofHHtqWDcj3E8fTL59Hx5xu5WZarLyy5fO
	 Hy3M1cpW38jItfAfCqKVSKpzN6n2bN9XaXorbQPv+mGXKhQwAZ5Kj/dHlHXn1w8pqIwig
	 Wn9g3UD/Vv4JLZHaRSQHiR62jou10aqyVZVdtRDdk4RH6X+h6wmMje2rHyQgLqamzBgAD
	 paGiMZlfrFDG0c7cMvSM9WVXTrrrVjguhADKzYbjWOScycv+vsh9YvQDgM9pTwN8UOz2z
	 JqlLPLAZ7EVMwLUdQB4BhEnj0TD+hlSeyN0QBa7eHYdbEaf1yDwfdwYZIiVr5+5Tu4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797504018;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V6z7vIB4jcIzYTzI6fhFRfeS2VjZTpjGSJo0nC4XB0U=;
	b=C6xGNDx1e2+eaGFS7fTEb+dzUB13aE3S+/nz5xLCihAlTedu9KwxrwFc13cUKslIjJ9L
	 5Pn7MIPX6eGrNFHcF+onOMsuYvXT20FfGlBMSnP09nsjE/p8u0wQdiSJ516dWEuB9piFP
	 DI1DPm6U7+93Kv4/tNqlHeTlnxj59jdYVLUnLT09ZL79YTraz6xTGBqqm5fre/lscuLKl
	 9uNQiH/mOB8+Ulc7RrwFm6Fo+HmlLh/sMRRvlb4rHNoahsgzorte1LclkHGHAEZTje62z
	 Ck3vqm/7JyW5H37Uc87UL50USwOliwKQGR7SWIKO/RjATNHUzZ+FurlneMyIGRqQbTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C44631F01566;
	Thu, 17 Dec 2026 10:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504018;
	bh=V6z7vIB4jcIzYTzI6fhFRfeS2VjZTpjGSJo0nC4XB0U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=crHdovnd5/tmsgFeQ0hgp4UkHMpkckrw8LjJCrGzHDe0FsHO51FwQ0E1OShsKuXvc
	 +jEM3DiBD8zNhZC8vu4mUtjrIgpJfMkbbtkQsQ95FdFytxEajmq9GS13ryQhHf3Tbg
	 vf0YGfqrzi901ZyS3Dq9ix5l6oiTOkUtQatf84wjOxWHLspt+0S7VQlviB61Lij8te
	 DTrhwaqMYF9KVf3N1lijQDVhDK75T975dY2Ls5syH98pMdwqqunIdIUOuARqOp9j82
	 iC6w4KIwF5XCTaq9s84fLn982k2n/9+uzmLdIHeJNcA1pJCmuNQs12LCCXDdbq/ocE
	 E0LmzjzGNTD2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 56D0254BB2;
	Thu, 17 Dec 2026 10:40:17 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Thu, 17 Dec 2026 12:40:15 +0200
Subject: [PATCH 2/2] KVM: selftests: Verify the MSR filter applies to
 fastpath MSR writes
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-kvm-msr-filter-fastpath-v1-2-0b71a18a249b@ahmedabdelfattah.dev>
References: <20261217-kvm-msr-filter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev>
In-Reply-To: <20261217-kvm-msr-filter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Alexander Graf <graf@amazon.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504016; l=3051;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=20KkDF+XnTnchSrB/gFphGUUu/5e0fddUkc0ut70vnI=;
 b=0aviCpAGvrv1xXITVOY3aXSwr8ao9NYHF2RuumWNfNLFlPztAR0FyIcZPRbeBPasZpym42uO+
 1nTZf5if0d7A9fc5vBKKk2zwa/xnE6FZEVNoNhGOGtJLBCg6O3/JoFP
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Add a testcase to userspace_msr_exit_test that denies writes to
MSR_IA32_TSC_DEADLINE, which KVM handles in its VM-Exit fastpath, and
verify that a guest WRMSR exits to userspace with
KVM_MSR_EXIT_REASON_FILTER.

Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 .../selftests/kvm/x86/userspace_msr_exit_test.c    | 46 ++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/tools/testing/selftests/kvm/x86/userspace_msr_exit_test.c b/tools/testing/selftests/kvm/x86/userspace_msr_exit_test.c
index 2808ce727e5f..302e58164c19 100644
--- a/tools/testing/selftests/kvm/x86/userspace_msr_exit_test.c
+++ b/tools/testing/selftests/kvm/x86/userspace_msr_exit_test.c
@@ -66,6 +66,19 @@ struct kvm_msr_filter filter_gs = {
 	},
 };
 
+struct kvm_msr_filter filter_tsc_deadline = {
+	.flags = KVM_MSR_FILTER_DEFAULT_ALLOW,
+	.ranges = {
+		{
+			.flags = KVM_MSR_FILTER_WRITE,
+			.nmsrs = 1,
+			/* KVM handles writes to this MSR in its fastpath. */
+			.base = MSR_IA32_TSC_DEADLINE,
+			.bitmap = (u8 *)&deny_bits,
+		},
+	},
+};
+
 static u64 msr_non_existent_data;
 static int guest_exception_count;
 static u32 msr_reads, msr_writes;
@@ -352,6 +365,12 @@ static void guest_code_permission_bitmap(void)
 	GUEST_DONE();
 }
 
+static void guest_code_filter_fastpath(void)
+{
+	wrmsr(MSR_IA32_TSC_DEADLINE, 0);
+	GUEST_DONE();
+}
+
 static void __guest_gp_handler(struct ex_regs *regs,
 			       char *r_start, char *r_end,
 			       char *w_start, char *w_end)
@@ -446,6 +465,11 @@ static void process_wrmsr(struct kvm_vcpu *vcpu, u32 msr_index)
 	case MSR_NON_EXISTENT:
 		msr_non_existent_data = run->msr.data;
 		break;
+	case MSR_IA32_TSC_DEADLINE:
+		TEST_ASSERT(run->msr.reason == KVM_MSR_EXIT_REASON_FILTER,
+			    "Unexpected reason (%d), expected KVM_MSR_EXIT_REASON_FILTER",
+			    run->msr.reason);
+		break;
 	default:
 		TEST_ASSERT(false, "Unexpected MSR: 0x%04x", run->msr.index);
 	}
@@ -693,6 +717,28 @@ KVM_ONE_VCPU_TEST(user_msr, msr_permission_bitmap, guest_code_permission_bitmap)
 	run_guest_then_process_ucall_done(vcpu);
 }
 
+/*
+ * Verify that the MSR filter also applies to MSRs that KVM handles in its
+ * VM-Exit fastpath, i.e. that a denied write exits to userspace.
+ */
+KVM_ONE_VCPU_TEST(user_msr, msr_filter_fastpath, guest_code_filter_fastpath)
+{
+	struct kvm_vm *vm = vcpu->vm;
+	int rc;
+
+	rc = kvm_check_cap(KVM_CAP_X86_USER_SPACE_MSR);
+	TEST_ASSERT(rc, "KVM_CAP_X86_USER_SPACE_MSR is available");
+	vm_enable_cap(vm, KVM_CAP_X86_USER_SPACE_MSR, KVM_MSR_EXIT_REASON_FILTER);
+
+	rc = kvm_check_cap(KVM_CAP_X86_MSR_FILTER);
+	TEST_ASSERT(rc, "KVM_CAP_X86_MSR_FILTER is available");
+
+	vm_ioctl(vm, KVM_X86_SET_MSR_FILTER, &filter_tsc_deadline);
+
+	run_guest_then_process_wrmsr(vcpu, MSR_IA32_TSC_DEADLINE);
+	run_guest_then_process_ucall_done(vcpu);
+}
+
 #define test_user_exit_msr_ioctl(vm, cmd, arg, flag, valid_mask)	\
 ({									\
 	int r = __vm_ioctl(vm, cmd, arg);				\

-- 
2.55.0


