Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775656;
	b=BB5hE1fjUNfxJkBzZCeeFNjqaIWQ/3pECMnAZ7Y1qyfU/HyEHSb/Ey9mZLYVEBGza4Gp
	 VNSPpnOUwRbx4yI25Hyz4ymLn/MlfbIdmMVtx3hXvYfFZth1MovDJYtovoNItRK+FzQav
	 ikKU7M3OCA8ZnedXQBjU1zPJAxGY3i50yjs+4A/zYN2ooEUJulBDeasggik7xMvJvpr6A
	 jcTLuQASPDYk7l3h0RxfbA0rYlFzszvHekMrC92tcqqQytYaC3Gvg9akwNUiaaOWD8MS8
	 P/YWJrqBmXvm18/e0EiJsLIZUnCxavYRfmbSPKm8ey89NJm4olY9wFoAjoNyliLjT0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775656;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Uq8BHQpAoEDflV9//P5H5P+hgfs1UYY1xhIJelWiO6s=;
	b=ATVE7xeZDh+hsr4A1POzRWdMQwKAjlThGfM0kW2w3IHu4y0i98Zx4gBSi2xiLq8dZtjI
	 s00hlHssFyFFubc7/myiUXhPqTqzg/bvbFYu4GJKD+0IVLvNJsQMq2qRCEm0wly5bNLDO
	 C6+V2UqhJR+XHitBKno8UTJ765ULXZ/d04HbiTPqvnhgthUOUQPlgArsfQJd8DVjiGaHL
	 NW7E0nztcfRLl8sQVBc3s9OlSdYTBAXc/CgXphIoxlko/yI+7XAfloov95vo0sgQXK0Wg
	 M18VFG0pdyzNZsOpPwVPJkqiSisCzfUfEg1ryeNeaqGonbAkVtsXxBNzt7Akj/5bjHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ki0M0lrp;
	arc=none smtp.remote-ip=95.215.58.209
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04C2606A32F
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ki0M0lrp
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=b2/CopvDwT4AvbRhgzy+N5RR3gpFFV55oS5OKxDDkWE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775653; v=1; x=1798380453;
 b=Ki0M0lrpJwzVmQI7qaxocW74vowBLQNJIzwBLtbCUnerBQA4hwUGej7vD1SNJfm+qUXpl+O8
 A4SzxDF1j3Z6xnWRPpKNrYtQHoPS/JrJgOjAC1km+LjkfAzBzZ/5qEyjGAJm4uWUnI0qW46o9Tv
 r7agIuixZNEei8EoBIgD6u9U=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9fb25240eee3fefc;
	Sun, 20 Dec 2026 14:07:33 +0000
X-Mizu-Trace-ID: 9fb25240eee3fefc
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
Subject: [PATCH 1/7] RISCV: KVM: run vcpu reset in sleepable process context
Date: Sun, 20 Dec 2026 15:07:19 +0100
Message-ID: <20261220140727.1258131-2-clement.leger@linux.dev>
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

kvm_riscv_reset_vcpu() ran the whole reset with preemption disabled to
avoid racing with kvm_sched_out()/kvm_sched_in(). Some reset steps can
sleep though: the PMU reset releases perf events, which takes a mutex,
and the SBI SSE reset will use locks as well.

Use vcpu_put()/vcpu_load() instead. They also unregister and register
the preempt notifier, so the reset can now sleep safely. No other
thread can run the vcpu while it is detached: KVM_RUN and the vcpu
ioctls hold vcpu->mutex, and KVM_CREATE_VCPU holds kvm->lock until the
vcpu is visible.

Also handle KVM_MP_STATE_INIT_RECEIVED outside of mp_state_lock in
kvm_arch_vcpu_ioctl_set_mpstate(). The reset may sleep now, and this
path does not read or write vcpu->arch.mp_state so it is safe to move
it outside of the locked section.

With CONFIG_DEBUG_ATOMIC_SLEEP=y, the kernel before this patch reports
the following when the reset runs and a PMU counter is initialized:

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:316
  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 125, name: kvm-vcpu-1
  preempt_count: 1, expected: 0
  CPU: 0 UID: 0 PID: 125 Comm: kvm-vcpu-1 Not tainted 7.4.0-rc6-00011-g1dc6c6dd0568 #124 PREEMPT(lazy)
  Hardware name: riscv-virtio,qemu (DT)
  Call Trace:
  [<ffffffff8007fa52>] __might_resched+0x11e/0x12a
  [<ffffffff8007fa8e>] __might_sleep+0x30/0x66
  [<ffffffff80c75e26>] mutex_lock+0x20/0x5c
  [<ffffffff8021d014>] perf_event_ctx_lock_nested.isra.0+0x60/0xca
  [<ffffffff8021dad8>] perf_event_disable+0x12/0x70
  [<ffffffff80040a5a>] kvm_riscv_vcpu_pmu_deinit.part.0+0x6c/0x132
  [<ffffffff80041bc6>] kvm_riscv_vcpu_pmu_reset+0x16/0x40
  [<ffffffff8003cd46>] kvm_riscv_reset_vcpu+0x11e/0x18c
  [<ffffffff8003d272>] kvm_arch_vcpu_ioctl_run+0x38a/0x6b0
  [<ffffffff8002a8f0>] kvm_vcpu_ioctl+0x288/0x846

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 arch/riscv/kvm/vcpu.c | 27 +++++++++++----------------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index 570b6864e94c..ac3c5afbefe7 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -95,15 +95,9 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *vcpu, bool kvm_sbi_reset)
 	unsigned long flags;
 	bool loaded;
 
-	/**
-	 * The preemption should be disabled here because it races with
-	 * kvm_sched_out/kvm_sched_in(called from preempt notifiers) which
-	 * also calls vcpu_load/put.
-	 */
-	get_cpu();
-	loaded = (vcpu->cpu != -1);
+	loaded = (kvm_get_running_vcpu() == vcpu);
 	if (loaded)
-		kvm_arch_vcpu_put(vcpu);
+		vcpu_put(vcpu);
 
 	vcpu->arch.last_exit_cpu = -1;
 
@@ -132,8 +126,7 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *vcpu, bool kvm_sbi_reset)
 
 	/* Reset the guest CSRs for hotplug usecase */
 	if (loaded)
-		kvm_arch_vcpu_load(vcpu, smp_processor_id());
-	put_cpu();
+		vcpu_load(vcpu);
 }
 
 int kvm_arch_vcpu_precreate(struct kvm *kvm, unsigned int id)
@@ -547,6 +540,14 @@ int kvm_arch_vcpu_ioctl_set_mpstate(struct kvm_vcpu *vcpu,
 {
 	int ret = 0;
 
+	if (mp_state->mp_state == KVM_MP_STATE_INIT_RECEIVED) {
+		if (!vcpu->kvm->arch.mp_state_reset)
+			return -EINVAL;
+
+		kvm_riscv_reset_vcpu(vcpu, false);
+		return 0;
+	}
+
 	spin_lock(&vcpu->arch.mp_state_lock);
 
 	switch (mp_state->mp_state) {
@@ -556,12 +557,6 @@ int kvm_arch_vcpu_ioctl_set_mpstate(struct kvm_vcpu *vcpu,
 	case KVM_MP_STATE_STOPPED:
 		__kvm_riscv_vcpu_power_off(vcpu);
 		break;
-	case KVM_MP_STATE_INIT_RECEIVED:
-		if (vcpu->kvm->arch.mp_state_reset)
-			kvm_riscv_reset_vcpu(vcpu, false);
-		else
-			ret = -EINVAL;
-		break;
 	default:
 		ret = -EINVAL;
 	}
-- 
2.55.0

