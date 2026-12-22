Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975385;
	b=1ilSMfhXSepfMPx2YWFbmxuAkziVKGGXE1wpuo7Nbv1zL5T8ytzOYBiwatJ3ECdQxvgQ
	 1bCyQz6J3B97+aEV/yk+PrLiNVE/xBp3//e0GdysybrjDoy0oiLDz2pSMpTvmp9P+H+kF
	 KSnJvZ0DGrhcG2IdERbKDjX1HSerm7twWghtLo3sAFUsJS1O5qJbv6jLSnaDgtgjVEZf+
	 ch9YMBaw8z5DPcwxipi2xFb80bfJYfT2/Mnvpx+2fjunCmOcZXEy9lqEt5gDqqhIwkjAB
	 YgOg/O5CV3zFZV0kgkyEVa1tgyTQeqXkD5dCsJLxIABi0Pv4uWTlvk7JX1Y9G43MHJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wl4KVQRXS3o6Y4LwW4x90oKBMq8V38UvgdwR7X12dxA=;
	b=Yc7uPPZj4eazWiKTVyTjvLQKdm/MxyAxDVYFskVVmTxt+1Wkiu4/WELIuaQnEbrquxTO
	 VhbHn0ARePtAWWyIr+sGgOUZAkvsglcraB5vXcbI5kMFR8XpHwP4uPvEk82azexAYqwpV
	 Os1W6KPE0yNqoqQbl0kFLgIpN8PlMr2LpZZ3OmbJm4J1VXVl6zNAhn8JTwQ8LGnEMbKYk
	 F5mvaGfxGX1Sg1WKoxJuqtxoCZJyjNdIbJaijsDVZbr64UFYYRs20FTOE+lxQQNIarxg0
	 D6q5ETQFGvfy9pRXFFylSMr2AsbLyevbNiMCRYZlSTyj8QR4ZGj8zUQzfFAaokkuGtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=py7UXBTX;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48AC606A31A
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 21:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=py7UXBTX
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bba05c1250so1632286a91.2
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 13:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797975384; x=1798580184; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wl4KVQRXS3o6Y4LwW4x90oKBMq8V38UvgdwR7X12dxA=;
        b=py7UXBTXPeJARm56AUtH5QFs/muSmV52VO+LT7+/7PqksDWjExwL+7q4EzzMVcqama
         zwSOm8TxRTJipdfJSR02YidCP2L7Ved7Frix7AepdcZsdULX0gkkNgEnnsPj6h1uAm4S
         dCW46VwqZGq51/5y72bsWVQBntB2hdBVoo3reuBkk/IXV70waVI6tstDEajrfwORr3HG
         ++adMd4nyzCpIWWAlAMgzyMbk4yR2gXOwCNfVhlQpNSMs4+z4hWrlAr+904QK0BU0gPz
         YAnpJfYHmEmJuMRanRtwOsQF8aMRklR463D5lQrQmqW8xI8u9DXWGgM+8yCbt9ppgTco
         wVeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975384; x=1798580184;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wl4KVQRXS3o6Y4LwW4x90oKBMq8V38UvgdwR7X12dxA=;
        b=U6PajwzfDih5XYPsLA8k01Tesmram3vRDjn6KHPSJsVdREiyehjgB8VsbJI1edd38N
         PtPisEVFLYzl6DkXdD0rOhNL+Qfl111hkbuHeE2+v6aUXjXZbwo/t5KHV3ARFI8a6qKy
         nwPBoKDRvLcqW0ANg4NzeuemNUxPoK+8AFuNcJnhAmaT0FRKv5akgXpWFxaVLFqTRBc3
         sOEBRkWkjEYdj4NRUBbnOlR9ZvKfX5r7Yy5xklnv+nd+KhQTstxu7TbZRmi6R22tDLyb
         zW6PN87f7t771j1iZ98QHiXc7O/Xk3s9VCLpD1ooFpdvBbnWqhk3FwEuQV88pHFTUg76
         IrOA==
X-Forwarded-Encrypted: i=1; AL+hErHC+RMkUSCaT3QNOByIpy/n4OctNxunSMP+ejlXNhYADcOjb927z0nNNLbijiegYfoO9v4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfHVRKDqjcNO+7oFLCenWRRU7FUXsVezFZsUUBQBFtKmfRGVQf
	qpicNVjRORdCnpuK4ji0w2Cw9M07yJNq7pGj2vRGI5FwcDOyT96cDbS8tvGdXfprrXoL7yEUwvB
	kAxr2Cw==
X-Received: from pjbgg13.prod.google.com ([2002:a17:90b:a0d:b0:3bb:9f07:1f23])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3849:b0:3bb:9967:dda3
 with SMTP id 98e67ed59e1d1-3bbbb7dc7f8mr3524564a91.47.1797975383988; Tue, 22
 Dec 2026 13:36:23 -0800 (PST)
Date: Tue, 22 Dec 2026 13:36:23 -0800
In-Reply-To: <20261222151431.2706998-1-amirmohammad.eftekhar@cispa.de>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222151431.2706998-1-amirmohammad.eftekhar@cispa.de>
Message-ID: <ayrtVxVdEcRNoHWx@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: SEV: Don't trip the kvm->lock assertion if VM
 creation fails
From: Sean Christopherson <seanjc@google.com>
To: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Cc: pbonzini@redhat.com, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, amirmohammadeftekhar@gmail.com
Content-Type: text/plain; charset="us-ascii"

On Tue, Dec 22, 2026, Amirmohammad Eftekhar wrote:
> sev_guest() asserts that kvm->lock is held, with a waiver for VMs that are
> being torn down, i.e. whose users_count is zero.  That waiver doesn't
> cover a VM that is torn down because its creation failed.  If
> KVM_CREATE_VM fails after kvm_arch_init_vm(), kvm_create_vm() calls
> kvm_arch_destroy_vm() without kvm->lock and before it drops users_count,
> so sev_vm_destroy() triggers a false positive with CONFIG_PROVE_LOCKING=y:

Well that's just silly.  I can't think of any reason why the refcount needs to
be initialized prior to calling into arch code.  Handing out references at that
stage *can't* be safe, as the VM is still not ready.  KVM needs to initialize
the refcount before adding the VM to vm_list, but AFAICT that's it.  I.e.  

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 93bd8526ba8e..6c863274404a 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1238,8 +1238,6 @@ static struct kvm *kvm_create_vm(unsigned long type, const char *fdname)
 	if (r)
 		goto out_err_no_irq_routing;

-	refcount_set(&kvm->users_count, 1);
-
 	for (i = 0; i < kvm_arch_nr_memslot_as_ids(kvm); i++) {
 		for (j = 0; j < 2; j++) {
 			slots = &kvm->__memslots[i][j];
@@ -1289,6 +1287,8 @@ static struct kvm *kvm_create_vm(unsigned long type, const char *fdname)
 	if (r)
 		goto out_err_no_debugfs;

+	refcount_set(&kvm->users_count, 1);
+
 	mutex_lock(&kvm_lock);
 	list_add(&kvm->vm_list, &vm_list);
 	mutex_unlock(&kvm_lock);
@@ -1308,7 +1308,6 @@ static struct kvm *kvm_create_vm(unsigned long type, const char *fdname)
 out_err_no_disable:
 	kvm_arch_destroy_vm(kvm);
 out_err_no_arch_destroy_vm:
-	WARN_ON_ONCE(!refcount_dec_and_test(&kvm->users_count));
 	for (i = 0; i < KVM_NR_BUSES; i++)
 		kfree(kvm_get_bus_for_destruction(kvm, i));
 	kvm_free_irq_routing(kvm);
