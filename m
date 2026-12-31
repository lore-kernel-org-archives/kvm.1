Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798750626;
	b=gMuzqNlqTuo+MuHPx5W9+KC85eYvf/dZhyVJTS+jzaSmfNXbLAnqVWJUp6pPn7+xqfVE
	 tqrXf0EEtiL9LUdspqN/J77Cx0CP2q9u7VROQsOYwp1VaRs5FoE2OzlLZ+Yrf8FQhPNPA
	 rHpgQkrX5O+vcDycn6LSjhMd7aJAiAbPUTxYa4NgUGXFIeGlXMNC8YCaGNSoA87yRe/CE
	 iDBJm49pudCdEx2yjbIUWiFq7sge6Um2cJbYHeIF16/G23Tg0eatMoDGNi3TjKTTxVn4a
	 o87LaU7EPvQ8Yj2gwaiV7Cfe3JvczWGYwPSQmFiXE+nK19RQtMm4orSAtGJk5TPvllw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
	b=aAgFnq075TfM0aSqGF8Km7x5mlYdBFys0172FsccN9SyOR+0TAEry9jLjIE5V4KnNSeN
	 1AfMPBpKoEK0U0eQ4J+PSrFy1SvYdx73g+5kknX81OYGuh1FqyYf7PQmFzbB2+bCKKAJS
	 8KTACuW8jTTDSrQ8xTFwNg0PhxPzzGRYp3Lz8cIKbteX69z6JzOE10OO7tMMaEQYrBV6j
	 BC8426FVoefVB3eiXYCqSiYO0lYPNE8LsNyU5dDwj/MV16+ybdP95ydDol0FlslzWcaQO
	 iMqfj8FAQmlDPjvNOm9H7gLpJtwdV30GDh30nk7/HXzJJEjsFjauTdN6NpO1VZfG/dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAShTmqg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E775606A685
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 20:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E775606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAShTmqg
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7d0db49c8so71148027b3.0
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 12:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798750625; cv=none;
        d=google.com; s=arc-20260327;
        b=pYqjrXAysmh0tcCTijeKZ6TM7347/0r2mNxDF2aX5ClcfssC96SMFYf9ubyuKWqkD2
         WQHALsP23B5EiwiZnee+wdPRkcTssK10WsiAp4iz7ZlXaHBIuLmk3SIpMycKQACvPfqi
         p1UIsnupA7e0bfprRqkfWpZqmjayTkn7HDQ/Zm4KiWUnOWcoiVND5GHcZVu2zqqcrbXA
         nUhJdUv8UihlKaUfZp61L8CmL3Zus3YoWC6weGKepwBje8Y51uJbLCRXH5Gwd/wC/y02
         wah74eqJ/dudMrp1Xbw6emcMC6hT59flCLiHH3pWNGpgxIAt32D94E5Uc8TcfJxQF5D9
         r94Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
        fh=/wri4R/0U8hg/jjThLb/OkiSRgXx69Qk3HFHqOox+wA=;
        b=Nz8y+ODbxIidsRYnNAbsw5UIdy6RPb64MVQ8rJgqx2RoVNbgpzVgMBD4wpyboGJdVa
         aoZ54z5Ee5qSsjAls0RZIueN2qmCY6CEpSoJByxzq4U6ziAXUp56WjEttT4l8nE7/K3N
         U2J0fk0QQhlark7Xz7HLKhNyELsE++zqGbtg4AeKacwb3/63nhhB4Lwvss+hEC5Oyvf1
         U4VbKfJyxvNH02M9KSLVFOJ10bBV3Wfy7JhBgJxm8rUSUbtmbQa7Lr8J9ZkQmHjtd6HV
         FUKB/rEmIJ1lulJDPncOKqavDqqz+6K5ZISIQ8lisjiD5d/T3pca44RrjqWmwI1Th9Wn
         hP4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750625; x=1799355425; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
        b=WAShTmqg+MBET4dwRFTqUWkXLunUiat6V1n/gQ/ZlLJmLZJf2KUNnKFMO/fgNVER8p
         i6qnm5oGyC7NsRNt6kYpAANNiugGC+BbvHWEzRQFK15be2zWIBNJJ/T5vHaGq5Ugfl/f
         x7tRmxH2PAeGgAYax2i33wnk1iQ54xApK1atqxZQ7OUQotvLuuRsvm/i+kfbzEsGdDYP
         o/qox/Oi+Z167CJM05FmLFGYdmnNZv7G8V9LQKprZb6v1maRy5Ql/8IDqU1B2qrsX+HA
         le7g4jG+8i3cdl5r+UjcjO46i3lCabn+FxpkkxWCcxhSdJJREyFuQyyags690ii4Awhv
         sQcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750625; x=1799355425;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
        b=DMgzzl+zzLjZsxtsG5dKN+A4GTHzv0xLj4rjmSzcFxdtLzhJcJyW44XiCi3ypcDoMv
         C/hUDy8CP7vhp36nOxlD850t0o2mR84V5NCOV5RNG3IbRJXE8PVGgRZtKkbQ51nnlS3z
         aHYBDCTe5yNcdyKZiX7C40N7InDZXGi5RPgUP1sqhNqEruNxN/ebw7EAw5PAon7MapJ8
         epih3+rhCL22rAerPYeR5M1d0w5m9DPEUw/IPGnw1BlSk7MocPSeh4IUQcFmzaHkHJJw
         QCXRepoKHOj7HMhZ9wKCfUG7/wBtOyOWBO731aLKfwdxAy+UOha/DIGZD3P4p7O141r5
         LqEQ==
X-Gm-Message-State: AB4q+uE/0ydwB83/vB1feu8oyUg0DGb0TGR0nJgfE85xao1CBx7blyTU
	mwoxu10abNMKwpMXU3Rtj7pjK8rddBRnWTW1SC9kgNA01Hf2zG8kymbWhPbBnUcPJlFXdeQXU/z
	G+/Nl6wCM/ZRgBocoNVl5V0CDkG2zXm8=
X-Gm-Gg: AZFdTZeab5ec3ogvN7HDF/R/0XkajmOgFk/b2utGG3k0V4vmB5iXIziflXv/GpShn24
	XZ/ZtTRxmbNLtlzkCLaV6hlmT0mInZ3EpGfh351IHX5CBXDynePOUyNQ0zlxAK+f0RGivPjfj0+
	kxhcAIvxh8785tN6TKkiYbqzpyNkZS1CGWP6VdhTpW7/RM3gIkQWQcChJUG/XfWX20/F+mzWAJk
	vRApr2lvYvIuqWNFNIxyH0Bcn/FzxsoT1H3Ja930yhhiPlNtnG/n9qPl/Qe2rCrbmbefXZ9WiFf
	wTqryyK3h9464CwOofGO4mzbu+JsRgCmhSEUs6l2+ZMBoHcHAukvDCwbViTBXwjhieakaAuyUrk
	KLu7E7Fo8+mx6t4MFRODv1b+TYgTVKiaCg1WtoY7JelgRILkvTEjVkPNOzZxA4LW6mpEE580D6L
	DJqyvsimL/upgRr/kH+/E5PSXn1frLTGsStdBEhYpvnT4mr1nMAX7GfpO/HVLNGw/bvFPRdYKQo
	qudT4aiiTzQNr8sovtm2lSZ+JRSdiHhMBg=
X-Received: by 2002:a05:690e:1489:b0:681:e6d2:be0b with SMTP id
 956f58d0204a3-6820eb89680mr7899089d50.116.1798750625036; Thu, 31 Dec 2026
 12:57:05 -0800 (PST)
Received: from 797543243927 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 14:57:04 -0600
From: EJ Campbell <ej.campbell@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 14:57:04 -0600
X-Gm-Features: Aa3M54pR29dd_9ARI8rU1lwmTeqJYVFOsQYUSRIwNibQu89OQeI6cEvaetyPeHc
Message-ID: <CABXAF11EZz-DpuSU1Va5ZcSMVAWO+VT1MkeQsabvPV+5qEnWkg@mail.gmail.com>
Subject: [PATCH 1/2] KVM: x86: Keep a pending PV kick across an async
 page-ready completion
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, x86@kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Jim Mattson <jmattson@google.com>, Shuah Khan <shuah@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Don't call kvm_set_mp_state() from kvm_arch_async_page_present() if the
vCPU is already runnable. The call also clears pv_unhalted, which drops a
PV kick (KVM_HC_KICK_CPU) that the vCPU has not used yet.

A PV spinlock waiter checks the lock and then executes HLT. If the lock
holder kicks it in between, pv_unhalted remembers the kick and the HLT
does not block.

If KVM handles the completion of an async page fault after the kick but
before the HLT, it clears pv_unhalted and the HLT blocks. With interrupts
disabled, the waiter can't be woken by a maskable interrupt, and a CPU
that waits for it to handle an IPI can spin forever.

This also affects guests that have not enabled async page faults. KVM
blocks their vCPU through apf.halted while the page is missing, with
mp_state still RUNNABLE, and handles the completion in the same function.

During KVM_RUN, the vCPU is always runnable at this point, so the call
only clears pv_unhalted. Keep it for a write to MSR_KVM_ASYNC_PF_ACK from
userspace, which can find a vCPU that isn't runnable.

This happened on an oversubscribed host, with guests restored from a
snapshot through userfaultfd. They take many async page faults right after
the restore, and 26 of 900 guests with two vCPUs hung. This is the trace of
a guest that hung:

  vcpu0 kvm_hypercall       nr 0x5 a0 0x0 a1 0x1      (KVM_HC_KICK_CPU)
  vcpu0 kvm_apic_accept_irq apicid 1 vec 0 (Res3|edge)
  vcpu1 kvm_async_pf_ready  token 0xe9001 gva 0x4e4cd20
  vcpu1 kvm_exit            reason HLT
  (no kvm_vcpu_wakeup for vcpu1)

The next patch adds a selftest, which fails without this change.

A kick now stays pending until the next HLT, as it did before the commit
below. Until then, KVM retries an access to a missing page instead of
blocking the vCPU.

Fixes: e9cb61055fee ("KVM: x86: Clear pv_unhalted on all transitions
to KVM_MP_STATE_RUNNABLE")
Cc: stable@vger.kernel.org
Signed-off-by: EJ Campbell <ej.campbell@gmail.com>
---
Claude found the cause, and wrote and tested this patch. I reviewed all of
it.

I tested the series on bare metal, on an Intel Xeon Platinum 8259CL running
the kernel it applies to, with and without the patch:
- The selftest in 2/2 fails 10/10 without the patch and passes 10/10 with
  it.
- I restored 900 guests with two vCPUs, 100 at a time, while all 96 CPUs
  were busy. Without the patch, 26 of them hung. With it, none did.
- The 114 other KVM selftests I ran give the same results with and without
  the patch: 90 pass and 24 are skipped.
- KVM-unit-tests also gives the same results: 64 pass and 24 are skipped.

With NUMA balancing on, mmu_stress_test took longer than the 2 minutes I
gave it, with and without the patch, and it held up the tests after it. I
ran those tests again with NUMA balancing off, and all of them passed. The
numbers above include that.

I also tested an earlier version of the series on an AMD EPYC 9R45 with
Ubuntu's 7.0.0-1021-aws kernel. The new selftest fails 10/10 without the
patch and passes 10/10 with it. The 114 other KVM selftests and
KVM-unit-tests give the same results with and without the patch.

 arch/x86/kvm/x86.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 8633f92d4d64..10ba5be5bd5c 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -10675,7 +10675,13 @@ void kvm_arch_async_page_present(struct kvm_vcpu *vcpu,
 	}

 	vcpu->arch.apf.halted = false;
-	kvm_set_mp_state(vcpu, KVM_MP_STATE_RUNNABLE);
+
+	/*
+	 * Don't touch an already runnable vCPU: kvm_set_mp_state() would clear
+	 * pv_unhalted and drop a PV kick meant for the vCPU's next HLT.
+	 */
+	if (vcpu->arch.mp_state != KVM_MP_STATE_RUNNABLE)
+		kvm_set_mp_state(vcpu, KVM_MP_STATE_RUNNABLE);
 }

 void kvm_arch_async_page_present_queued(struct kvm_vcpu *vcpu)

base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.43.0
