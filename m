Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076348;
	b=3xzxm8kTpS8XviOGT9l+7Y/qwvUk3Bk7JBEReUEoQ4KTQ3IcF2WSsTFlPR8KlTqG16I+
	 ROYNAvVdSwnd/qgiDyZHcg7XkFrEg+dXk6Fz+NAIlUxxrayqR+R6Zsk1QbTFe8c6uk/RC
	 FN7CPHShTlpc+9KsvKmPCVxZTcoGEt3TMrh/nRdbKYJREFLXoVMDFm9PyD0g9XbEb6Gs6
	 lj415vBg9Su4Qp1xbkpeVmGdyFQBpgBwcPL+F/QjPAEmxV3rXqGcEvkY7tP8ktn2N6Jcx
	 OC7eSFrbnnrqwnxsw5HpJWTW4xQpZwkVJtMrF9aCa3SCra5l4yJBvIwT9EHijwm3L2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0lLnH/cXG9CRA04L7ei+GqWbT8IuRPv+QmWbK4q1KqI=;
	b=LAmLT4KjADup2k6Xa7RJo3GHFGu/l2KHLBilzkCwlIeT3rHOG7qpgu2h+3kGCRGJX5SH
	 83n9u/uERaKO3pRLeGn3i+9um1IDN474ctTogCnkBpn8B8FFu2GpUcvh4ly0vR1yYdEWT
	 8JwSnE+N7AW/OJDiBIQw4hIx6WMwy+u5m7LUsViNdj4yWwUokMxnPGoLYH4YCj7pkVs6p
	 ZJ8zi30+KtUNZh5QwVCRHNEliDKwTrw/0/p+JEG2Jz72ExHIuch2bP/ACJzTuSjABZY2r
	 hVfaqHpYo6wwnDlhql5SMfKjWNEqhSAt8Pjpq8B8BLUSuSCVdBT5AIjmSqMfiLL767w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnUS5UtQ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98622606A329
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 22:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98622606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnUS5UtQ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so9326074f8f.0
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076346; x=1796681146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0lLnH/cXG9CRA04L7ei+GqWbT8IuRPv+QmWbK4q1KqI=;
        b=EnUS5UtQuLbEoFX1nVWpiiTIqsgJz9SRlvf8Z80Njy1coLAj/IjppjLCQ+3rRtryhZ
         QbgmFT+9qwznsgSXG3VI+puACYwuunuJODhGW9Xk/1knp4y0W09teLyXqwxyg4wqg/s9
         uYQo8fM1tyGIdbVUGRVxIXDasEU87yAoIF/2VEiTgybs16vF7mKp7RXUqN/wbBL+AZIh
         vdv2C76DcCVR3x6j1wUumPsnVZB+e3vEMz7hfXyAxmiPSuniMMwASOnuk+voXxnBkvpl
         MwvE3vmN6/ReaEt8EvW4vIgzATasT2AtYLwdai9AxmfEzO1fmgpOlTXh837/BGXRGgDZ
         CnzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076346; x=1796681146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0lLnH/cXG9CRA04L7ei+GqWbT8IuRPv+QmWbK4q1KqI=;
        b=VJXLYUZ6W2OLAbQhW01QYnX47TYVD80hjOnSgOqcLOrUuaq4h6gevbVdIJL/D+YP1x
         cUFzA0Jvl7GPMsw+2rD30gWrrBXlb/+gUQk2MPO+VPwFUr5vEsHhwasQFFTtbZHyngF6
         njCL1EmvfxoOWYmZIwXcFvDlDXj1sSA9JjLCwvrfIjZDbP7JJapdJjes80trh24btUv+
         zusgmmS5mqh9Mi5St+f0E5i7u9QgZUoHslLvJxezrMFS2P7pvnV3L0zPOyS4pU8F1cBm
         B9DVjfUQP9NmSVrH5zvO3F7QKRZ52Da/QHRw7cTrmN5OclRr5JEqw80+Tlj7FRTy+r8S
         81lw==
X-Gm-Message-State: APuU4Z8wdLfAePt7uqovjXRiG1ODH4k4uiv5qYXmq/gF9sP9iRsyimKE
	1jMxOQhghFObVOx9wPQLtDLU6jgibPrtKpikglKizCplkUVN9GbKa4E2kHJ7TVcv
X-Gm-Gg: AZFdTZd+L95LFG84rxcGajU/llmWxPfFV4YWXVJAQjD4xTl8r90Ie4AElCBGbInKwGD
	/QO2wgxxgzApu+7BjE4ds4HdUlIYvnjjj1F8JC1xDh4lVDNVs0fg4tRaT40K7j34lNgYB5LoFBe
	sXkiDJVaB75PIL54TRH30c6ofBAqa29aGxpOPZQnOw8jEBHloEpZ2QvM20P61rDBiS5RE3X+xg6
	bZontVkxjSOnxetDoqMqkxBYewpsxek+hJOvn8BHulrL0ZyIeKy0xZ6crnH/ANEQVBFYp6yeTHK
	sAchJTUHmzDUKtLir6EqPfRK9NqnRP72LzWBwTNZfBnfD8anpiHWWQg9fWjYYXS1LKUKz7Jy5Fa
	CqCm/TQ9047buysmnTVgRrp2rmmuS0kJsfMTdmUWKn1Tv1T2zw2T/RLPJ/N/Av1zTiUmC1+tBLJ
	78amNQKhBbvMYqdOFI1M2rFDWrBPqO01whO6KRVUNCiyhSJWZ3xtJL5X+MyvihRb2ISyA6L/hhT
	w4anBaF4fi1DxKVAW2wTsFpBRTVL6Ks/yrSW3ehdYVg9v24OaMaX5TAOrLleJuN4u8r7QzJembH
	gQ1MhOf1tz0+kAkss/ygCZ9yl9AQd4ZA9ZNwB/Z2aw==
X-Received: by 2002:a05:6000:4b1c:b0:48e:5550:c64c with SMTP id ffacd0b85a97d-4abb0c5d67bmr69792642f8f.14.1796076346001;
        Mon, 30 Nov 2026 14:05:46 -0800 (PST)
Received: from IsoOmenaM3 ([91.136.216.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm66304502f8f.4.2026.11.30.14.05.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 14:05:45 -0800 (PST)
From: Mika Tammi <mikatammi@gmail.com>
To: Will Deacon <will@kernel.org>,
	Julien Thierry <julien.thierry.kdev@gmail.com>
Cc: kvm@vger.kernel.org,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Mika Tammi <mikatammi@gmail.com>
Subject: [PATCH kvmtool v2 2/2] Remove kvm_create_vcpu_thread()
Date: Mon, 30 Nov 2026 23:05:43 +0100
Message-ID: <20261130220543.70217-2-mikatammi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130220543.70217-1-mikatammi@gmail.com>
References: <20261130220543.70217-1-mikatammi@gmail.com>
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

The VCPU threads now set their own affinity, so
kvm_create_vcpu_thread() only wraps pthread_create(). Remove it, and
have kvm_cmd_run_work() call pthread_create() itself, as it did before
commit 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU
threads"). pthread_create() doesn't set errno, so a failure is reported
with die() again, instead of die_perror().

Suggested-by: Alexandru Elisei <alexandru.elisei@arm.com>
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
New in v2. With both patches, lkvm builds for the same targets as with
patch 1 alone, and boots guests the same way: on x86_64 and arm64 with
and without --vcpu-affinity, with glibc and musl, and on the QEMU rv32
and rv64 KVM hosts with --vcpu-affinity 0.

 builtin-run.c      |  4 ++--
 include/kvm/util.h |  4 ----
 util/util.c        | 12 ------------
 3 files changed, 2 insertions(+), 18 deletions(-)

diff --git a/builtin-run.c b/builtin-run.c
index ac779a4..264bf8f 100644
--- a/builtin-run.c
+++ b/builtin-run.c
@@ -876,8 +876,8 @@ static int kvm_cmd_run_work(struct kvm *kvm)
 	int i;
 
 	for (i = 0; i < kvm->nrcpus; i++) {
-		if (kvm_create_vcpu_thread(kvm, &kvm->cpus[i]->thread, kvm_cpu_thread, kvm->cpus[i]))
-			die_perror("unable to create KVM VCPU thread");
+		if (pthread_create(&kvm->cpus[i]->thread, NULL, kvm_cpu_thread, kvm->cpus[i]) != 0)
+			die("unable to create KVM VCPU thread");
 	}
 
 	/* Only VCPU #0 is going to exit by itself when shutting down */
diff --git a/include/kvm/util.h b/include/kvm/util.h
index dc09720..b767b77 100644
--- a/include/kvm/util.h
+++ b/include/kvm/util.h
@@ -19,7 +19,6 @@
 #include <signal.h>
 #include <errno.h>
 #include <limits.h>
-#include <pthread.h>
 #include <sys/param.h>
 #include <sys/types.h>
 #include <linux/types.h>
@@ -151,9 +150,6 @@ void *mmap_hugetlbfs(struct kvm *kvm, const char *htlbfs_path, u64 size);
 void *mmap_anon_or_hugetlbfs(struct kvm *kvm, const char *hugetlbfs_path, u64 size);
 void *mmap_guest_memfd(struct kvm *kvm, u64 size);
 
-int kvm_create_vcpu_thread(struct kvm *kvm, pthread_t *thread,
-			   void *(*start_routine)(void *), void *arg);
-
 unsigned long host_page_size(void);
 
 #ifndef PAGE_SIZE
diff --git a/util/util.c b/util/util.c
index 59855d6..9baef5d 100644
--- a/util/util.c
+++ b/util/util.c
@@ -207,18 +207,6 @@ void *mmap_guest_memfd(struct kvm *kvm, u64 size)
 	return addr;
 }
 
-int kvm_create_vcpu_thread(struct kvm *kvm, pthread_t *thread,
-			   void *(*start_routine)(void *), void *arg)
-{
-	int ret;
-
-	ret = pthread_create(thread, NULL, start_routine, arg);
-	if (ret)
-		errno = ret;
-
-	return -ret;
-}
-
 unsigned long host_page_size(void)
 {
 	static long page_size;
-- 
2.54.0 (Apple Git-157)

