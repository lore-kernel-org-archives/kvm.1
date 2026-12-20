Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775658;
	b=ZBMv9ygRdPbPSZ+s6YyDvQhVCHyhAlFlhbLUgqjOqwHLD6ESQcXJyl9HCvCFhMlelWCc
	 pditISzK2kuO6nlq7FXlwrE7qDuVJ5gFZryPj2m1vhJoqEREw/9NsCK+t5+Z6ro3vqe5M
	 X6yy9gt15086T4q1eNYXd57vcx7EjCCvw1lRANRa7msoLECciLtL35dwm+hcVbK4yDdPD
	 BpvAb+ELwSn/t7vzxtjBKLjIyNrQcLjgNY3C6BJjWsFoimg6DLBurkPnBttwLpC8R2DtO
	 L+MrsrGzaGOvIXIPzWRLke/XM5+q1i56Pj0URelGhsYmMTkcXG0E8xJA0vfPJ8m1T+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775658;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L2udjsGMOwSaaZZFzeVwhSstwUvFJpUxdgjSLWCu4X0=;
	b=ei2S8VfPlOALVrmHoRVY8KX4HEMddTLGapWRT28YLlp/oA7aFbXVGb5Z52jxtGcSrmQW
	 K0HLId6XmuNpt8TLj1DXfwnN/i2+CjCUP/D54AQtnW9Cemv+49HjvuX4N29yPUOEgK3uo
	 bWCJzu7qFSfm6lekXi4nDDVnuMph8v8y4jJP64pNyQ/H5nBX4Gr8iu7Tn+vlFNVkOSoy2
	 nN8wWdTseku/cuxGHV8IeotBqDs1agJTAnMvljfwZe4zN4lFzIUznE7VKtqa2vJSZpfbM
	 gLtH6GI3eN7lJZAlkiB/GWA0y+3KvSCqOMddTPxeGuMc3eS1vKmYvdicXoBrOkdqaOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OJTTL7wE;
	arc=none smtp.remote-ip=95.215.58.216
Received: from mta1.migadu.com (out-216.mta1.migadu.com [95.215.58.216])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02C2606A69D
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B02C2606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OJTTL7wE
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1L5qSYnoqSkLrHDJrIRvL5V3mDA8KdubAFNFK9JZJp4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775655; v=1; x=1798380455;
 b=OJTTL7wED84eECRplupE6UYz+qMQDh29LI4HqjyEErD6GaCdrCaJdDOQirqiXKkfsiQxTXzp
 w6NKBXd6NnTvVMmWmjDG3aZjFDUfFtNgsVD12pSRPepbSGWr15gNTbEF0EWbYkDhkr90mc0OC70
 VoaMnW1eXqluWZ333Hg113/0=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 650c3c4f8e237d6c;
	Sun, 20 Dec 2026 14:07:35 +0000
X-Mizu-Trace-ID: 650c3c4f8e237d6c
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: linux-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Anup Patel <anup@brainfault.org>
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH 4/7] RISCV: KVM: allow returning to guest without updating registers
Date: Sun, 20 Dec 2026 15:07:22 +0100
Message-ID: <20261220140727.1258131-5-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220140727.1258131-1-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a skip_regs_update flag to struct kvm_vcpu_sbi_return. It lets an
extension handler resume the guest without updating sepc, a0 or a1.
This is needed for SSE which divert the execution.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 arch/riscv/include/asm/kvm_vcpu_sbi.h |  1 +
 arch/riscv/kvm/vcpu_sbi.c             | 10 +++++++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_vcpu_sbi.h b/arch/riscv/include/asm/kvm_vcpu_sbi.h
index 74ea4b0d8e92..408a634f75f6 100644
--- a/arch/riscv/include/asm/kvm_vcpu_sbi.h
+++ b/arch/riscv/include/asm/kvm_vcpu_sbi.h
@@ -33,6 +33,7 @@ struct kvm_vcpu_sbi_return {
 	unsigned long err_val;
 	struct kvm_cpu_trap *utrap;
 	bool uexit;
+	bool skip_regs_update;
 };
 
 struct kvm_vcpu_sbi_extension {
diff --git a/arch/riscv/kvm/vcpu_sbi.c b/arch/riscv/kvm/vcpu_sbi.c
index 5c065fa701e2..f66eac404087 100644
--- a/arch/riscv/kvm/vcpu_sbi.c
+++ b/arch/riscv/kvm/vcpu_sbi.c
@@ -621,10 +621,14 @@ int kvm_riscv_vcpu_sbi_ecall(struct kvm_vcpu *vcpu, struct kvm_run *run)
 
 	/*
 	 * When the SBI extension returns a Linux error code, it exits the ioctl
-	 * loop and forwards the error to userspace.
+	 * loop and forwards the error to userspace. When it sets
+	 * skip_regs_update, the guest is resumed as-is instead: keep running
+	 * the vcpu but skip the sepc/a0/a1 update.
 	 */
-	if (ret < 0) {
+	if (ret < 0 || sbi_ret.skip_regs_update) {
 		next_sepc = false;
+		if (sbi_ret.skip_regs_update)
+			ret = 1;
 		goto ecall_done;
 	}
 
@@ -650,7 +654,7 @@ int kvm_riscv_vcpu_sbi_ecall(struct kvm_vcpu *vcpu, struct kvm_run *run)
 	if (next_sepc)
 		cp->sepc += 4;
 	/* a1 should only be updated when we continue the ioctl loop */
-	if (!ext_is_v01 && ret == 1)
+	if (!ext_is_v01 && ret == 1 && !sbi_ret.skip_regs_update)
 		cp->a1 = sbi_ret.out_val;
 
 	return ret;
-- 
2.55.0

