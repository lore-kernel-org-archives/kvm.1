Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743369;
	b=ff3xISxa8ebEQPDvSNGMQboEgehczfxBJCKJta94UXOgeNpxwaH1TlExSeH5CsqXfPi7
	 D72SU3Pt/22GBdVmG0uM3lvMlhNt2ONROKwhNCtcUOtS0VrKdTiDLMYs7KmAokdFw4vCw
	 icyZa4YgXQQR05X7dVPRBcjGwNR8SbXILzGVDVWjllmgNbcpVbNVOYRkF8SrDsFl0Ksqa
	 rDW79lkpZcX97SgkUjMIHtpg6JAewQ2OBDrnMlOjRkXR9hNy7NAe/1VmUlfHoUmdo9pRD
	 O03mNSt2QtWvnmXi0E0H+knUabI54YEv2qAxnlhnmJjfBMN8OAk0d/LJiGyA+v1KMxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
	b=C4V6zo53bqcsm0QvQVhzWExUAxYWVG1WiQZAqbeCg0Drefy/ARX67J/WhQ+y0AllT6ad
	 aJgX8aZsmY+qJZbeLCbNiIQfEw+7Elqdz0o51n7sKIKIxGopzp4/QE4AydovpjxeYFm8G
	 a331O0AE3g14YRP7Ukg3WhY+kr7I2HvdeebwYGH/5Mm3GHeaPch/jf0edPJPu1bCnn41m
	 NjtrCkKRuBeAK4hNVOSx8fqn9F4gXBj3XOz7VXH6u2iae9WVnTZJdzxl9BbI7oRSx+HRA
	 xALrF68Pg9iqluORLVPMuLQno77QNGXWCCLzMA/v1SwJtAJgMTcW0SXnhBXZNru5TWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DRYF7IQ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384A7606A692
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 15:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 384A7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRYF7IQ/
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71c180e6d00so832425eaf.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 07:22:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743368; cv=none;
        d=google.com; s=arc-20260327;
        b=CSuJRqEZ9HbmR6pMo5yM9wudK8MIjMua7Pd2zCVJd4XxcSFIcFjHsqo6D7Hc6Jnza5
         QYq6Ugxaia++rKfenTeLs7cCptYH0bvRt6v/4RhzL8w0Q0/aa1pWMq+IVvJ+J63GWRkf
         4C6RuwvXfyI/q8+HMVyjSl92WjMDjNV/rqJJ3cON+Qxmv6DeDSIvINIcc+j71jQhXLey
         RXdaH/zYs+oiulMHrOGKRTmTdsqhxPAET01ma5r6hFRoa7WkssjJQuFB1ajsCy5adk40
         6KCgCmGgpvMPSFr+Mk9jlou8CnsNIEUp0n+Pa0CJNHF5MUMQ5tGa67CKPXF9cfjfVjDZ
         RxBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
        fh=CPXVZboGCHRmUVdJHCCA6CO4PqVhGBez71v6jfUKGf4=;
        b=tBNT7Vf3eCkfzn8FEFtdiJOsC2ngrRq8MkytnadeKG0ucp8z+Dk+rCMfR8IjyeUEIH
         ubuSsAsJyD9yXiUfx4kgqiEmjpRUDVM8iDLKv0kfapaUyhGrXXedWJShDeMkGDmpSI5/
         g2upuQBtNJlh6kkjQaX9fktSRsJzCNE9tZj33j2cGvx6n4yulyCcjGzCqUbpOCfQerSp
         p1RMY8JHfM+ii/SrfPdK5bnWQPAS0wI0daNNxDIC51Hj1uN057juOUtfSPfESbpw9366
         PFeF7a+DEU2Zmhg1xvoAqlwNVSC68HUn7JtscKW3KiA1jJc2WLnpwCRd7w2Wwg6rBnG/
         bmwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743368; x=1797348168; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
        b=DRYF7IQ/nFsyoprKQ+X8IiOfnEDGOKG7oVsK99EjxwEkO/6rc0GWCKHILZd54/O05C
         7tPfVsyOBNl/tObkkHV2yoS510hjk/uMYk4AKmnkf8fErBYBeErTYoVShz7a26agALiC
         NZQORNfrY3/E9+/3isAvnLjryh6O6XbzNYPfkddzDNoUx3x7uObr3RY5aWClIUTPmV9A
         uBhJxMwr9t0OdGA8+PQNak7srikeRs0TNMk/H3BEEMDe7zhA60U27k7RhuBb7HvENfcf
         OJcYQ6rSr0aMXGkZLbRekzb5y06UQEr1q2miqmMUGm2B5lAZKrcEW29DhA1rjixj5n0B
         FgFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743368; x=1797348168;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
        b=dcTZYUjR28LFhXfG6IMpJpnSIeBl2EDB5bfDzi3I3zCL9zKtVib8ogcmZc8+WGwrHm
         FuEnNjVXnEppntz0lGPKSeA25tlZ+qXh15pqXQOj8KSX7kByB3b4y6jUtfDBUE+zFeD4
         mRd468djWy53loqV8OGjLTtJmWO4w2rg8PnCZbe1H5oFLEVJS/Ke7UrCcetL2K8ZWbu0
         NpWzgVVm0NWizVdUznq6ldhd3BIZQ4w13iziYHVmXscJpc6zceDuiTuNaYRpjlQnsLwA
         Ra9/DlSzBTuhMLJS+oUFLiRuz5uQKMf4MYNEMiv3yqiOaYIQrhCZe3thg0Z1/KTYvN5m
         OOHw==
X-Forwarded-Encrypted: i=1; AL+hErFVo+LLRij32qZJD9HSBPgYNrk/eUK1WCMuNl2EpZ2PVlP2zlAs+pLemwwg7as68/u8Rto=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+viwcDd1psh0jsHlRIKx+2H5fAKf2rA8D7uHeTgjKPu0xwMza
	XOtgm2FpTvmjcxiC7ixcpfb+RVobjdo1UPn6vVslPxqnCqzFPSv/eKrOZRrSseHFjItaSVmPkAA
	xXtlq5/lWOOmAtdWEALqfvXbAKhJP81k=
X-Gm-Gg: AZFdTZeyacer/MPbg6UfQpl1iFHfbd7S8vXipO3zSof2L1uKaYkvu1TQ88VRaR6CJVm
	XbaI2za6V2KLJgHUhOJuDVJin4KcrNMlSF1cWdlg+xDziF14+AX3OyO/t62Dc7yg++IX3k+rZ9q
	S9W3ObX6dXiwZxc48Ye5GC5C/7S+Cru7SPk5EzNTMNNYLxiR7EGifq6gnZijdX67OuQzpPpKP0o
	p5GS9YF6RvMsEptApjxucCsOEfkZ9TkMt4GlKfX/aac8DyEucX0ZMPC949vYO0VWdKKgYgJuRaK
	sTX1PUVAluZUcayTFzjVNmGvXnO1FjaF1KPM/NilmLRSzlybJXYNV5Zj7ym3coE84c6snaa/32o
	/X0Vwy2lfxWNiUYr2/sB7GOMnYByZMo4M6YXkqQ==
X-Received: by 2002:a05:6820:f029:b0:71a:e7ba:8aef with SMTP id
 006d021491bc7-71bf1ad5ce7mr11294966eaf.13.1796743368096; Tue, 08 Dec 2026
 07:22:48 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 07:22:47 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
Date: Tue, 8 Dec 2026 07:22:47 -0800
X-Gm-Features: Aa3M54oapcuLFP1hkycHgcZ9NrxKlGAQDNoqvyr6slKLtvCLDS7p2r__wDO3OWY
Message-ID: <CAOFUVe4kXDaM7AMXxDjJ7D-iurMm2yz2W3YHaiHJ8nfNgHQWnw@mail.gmail.com>
Subject: [PATCH] x86/kvmclock: Leak pages on set_memory_decrypted() failure
To: Paolo Bonzini <pbonzini@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>, Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In kvmclock_init_mem() (reached when num_possible_cpus() > 64), if
set_memory_decrypted() fails on the allocated hvclock_mem pages in a
confidential guest, the error path calls __free_pages(p, order).

When set_memory_decrypted() fails partway through or after modifying
page attributes (for example, when TDX MapGPA fails in
enc_status_change_finish() after the direct map has already been
marked shared, or when SEV-SNP page state conversion fails), the
pages may be left in an indeterminate, unvalidated, or shared state.
Returning them to the buddy allocator risks exposing subsequent private
allocations to the host or causing page-validation faults.

Leak the pages instead of calling __free_pages(), matching other
set_memory_decrypted() callers such as alloc_quote_buf() in tdx-guest.

Fixes: 6a1cac56f41f ("x86/kvm: Use __bss_decrypted attribute in shared
variables")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
error"). Verified by code inspection; not live-reproduced on a >64 vCPU
confidential guest.

Found during AI-assisted code review; root cause and fix were manually
verified.

 arch/x86/kernel/kvmclock.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
index cb3d0ca1fa22..8e68128076a8 100644
--- a/arch/x86/kernel/kvmclock.c
+++ b/arch/x86/kernel/kvmclock.c
@@ -251,7 +251,11 @@ static void __init kvmclock_init_mem(void)
 		r = set_memory_decrypted((unsigned long) hvclock_mem,
 					 1UL << order);
 		if (r) {
-			__free_pages(p, order);
+			/*
+			 * A failed decryption transition can leave the pages
+			 * in an indeterminate or shared state. Leak them
+			 * instead of returning them to the buddy allocator.
+			 */
 			hvclock_mem = NULL;
 			pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
 			return;
-- 
2.56.1
