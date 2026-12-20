Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775659;
	b=xqiq3OWkisbdEqulVgI5sy3vE8VWmaXl8jT5PXV+eQXr0ZtNVC8mdwVvnlYV4G4qCFqv
	 xyfiQrpBcxZwKlgef9QTF2GejFx+5AFbEmGVk8dtNFZ0eIs8OlsqF9tGCrEzEAvvLxwqy
	 Gz84ldfamJdKrKVfvR9FQepSgAd653Y//flRASU1n0HSarQax8KL8fFcQqTv5JTCJkHuv
	 60qH6ltMmPCOs3qjM65xVYxPJlL/93TJwoDQ4sHOp7Hx+Bfr9lF/BlsCzJxL9dTDVg52D
	 2X2jVQyFzXlz0X569xFzDEPMiW6sgdEyYmgaERccDzSj1dwmh3nzNsq8qjsGl/g6KiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775659;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PxWadKExyvJ7VMOohXNR2pVxbw8XwUYzIC1uay1l/9M=;
	b=a4Ehc2Z1QsDfgn64zBPxwYjgGVKIFRWfiG/+Wm13+/a4g01ByRpurI53btMD/zIEaNoQ
	 JBQaUq+/692aRxWW7/YpetTDXvtgiN61kayQ5n1Jl/TZo5GW7syTjm8CL0DkIFREaul+r
	 LQDIWaJSOIqD2/LV4wMRnMsq4uQ5GYBoF7aDRADQzHGUk4fw1nqLm9z0z2KIz2wGTw1X/
	 fj92VD9UGzxutxLr2x4K03wuvOHk4QqHAyNzvVMthy7BeopBYgkz/0m+P1PG71QhMqo1K
	 gmnQe8n8q7vNzisAiS0N2UhJYAOGjXi4dcmm2Bw90ROGB1Cz56+NdQFmWQ3E/bPW4vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Gkr/sEXE";
	arc=none smtp.remote-ip=91.218.175.224
Received: from mta0.migadu.com (out-224.mta0.migadu.com [91.218.175.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC62606A6BB
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC62606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gkr/sEXE
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x/Akjipo7MTe2PSCO6F+LE5NWV5wdqF35wZ1FwcJN2E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775656; v=1; x=1798380456;
 b=Gkr/sEXEYFBR90zeaCCdcm9RxP2WB4OaV1QWD2ay+OaiA1YU4J8ccI3rONO7BPfHXwmgJuXE
 XbrgLxyI9pugkpxv0IM63N01ayl1C/K26B1UTHFTHM4DLa2Vljaf/lPlusptIDm4e4/ZPaKrYtF
 CSI+ez7+Vkrrd7XV90K73PFs=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e73040cc652dcf2a;
	Sun, 20 Dec 2026 14:07:36 +0000
X-Mizu-Trace-ID: e73040cc652dcf2a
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
Subject: [PATCH 5/7] RISCV: KVM: add kvm_riscv_vcpu_running() helper
Date: Sun, 20 Dec 2026 15:07:23 +0100
Message-ID: <20261220140727.1258131-6-clement.leger@linux.dev>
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

The check "kvm_riscv_vcpu_stopped(vcpu) || vcpu->arch.pause" is used
in several places. Factor it into a small helper and use it in
kvm_riscv_check_vcpu_requests(), where it appears twice. This will
be used as well in the upcoming SSE support so factorize it now.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 arch/riscv/kvm/vcpu.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index ac3c5afbefe7..fc51adf5105e 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -24,6 +24,11 @@
 #define CREATE_TRACE_POINTS
 #include "trace.h"
 
+static inline bool kvm_riscv_vcpu_running(struct kvm_vcpu *vcpu)
+{
+	return !kvm_riscv_vcpu_stopped(vcpu) && !vcpu->arch.pause;
+}
+
 static DEFINE_PER_CPU(struct kvm_vcpu *, kvm_former_vcpu);
 
 void kvm_riscv_clear_former_vcpu(void)
@@ -708,12 +713,11 @@ static int kvm_riscv_check_vcpu_requests(struct kvm_vcpu *vcpu)
 	if (kvm_request_pending(vcpu)) {
 		if (kvm_check_request(KVM_REQ_SLEEP, vcpu)) {
 			kvm_vcpu_srcu_read_unlock(vcpu);
-			rcuwait_wait_event(wait,
-				(!kvm_riscv_vcpu_stopped(vcpu)) && (!vcpu->arch.pause),
-				TASK_INTERRUPTIBLE);
+			rcuwait_wait_event(wait, kvm_riscv_vcpu_running(vcpu),
+					   TASK_INTERRUPTIBLE);
 			kvm_vcpu_srcu_read_lock(vcpu);
 
-			if (kvm_riscv_vcpu_stopped(vcpu) || vcpu->arch.pause) {
+			if (!kvm_riscv_vcpu_running(vcpu)) {
 				/*
 				 * Awaken to handle a signal, request to
 				 * sleep again later.
-- 
2.55.0

