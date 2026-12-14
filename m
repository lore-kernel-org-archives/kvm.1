Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242465;
	b=xQOzYFWlsoX83oMi6sufyWQkLDXSb2jJ/nQmEKV+a/Tt7jEn9Qm8usPQNwNKbMkdWqFB
	 YC/3OJxn6UcZF6i9O2KaETtku0I9sV0h7Izr5uBT4m385YEzfjjfCgz3FaIFptyxrwi6A
	 gS4tiDGuNcBn9j4I326OLiCUn1Z2l1rC88ijToD/2Xgt+Zuz3kUtsMDGb4PfNUw7UMmcq
	 WIs0o1hR40w99qZpkGPQyPqG5CWkQ6GS3G0Kp+nYe0du8dP9dSxGMBMt6y5PnllUy4zuk
	 1q3S0vBmA0gNRiX3RNovR2gvqHGz3eI77MgxgYq004Z5YkLHX4Fe0lq9mdOLbOJ3b2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242465;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=3leof/a+DCE76ov8D5g3qj9Cd5S9iLO+hl3m/sFmhww=;
	b=X2/C1Qu0NuVdrMrQ+Zq78C8amePhVMtVRgW/FEF3Xm4XMK89iuHdci+IttgtYVRie/d/
	 RldO8gR2c/vsAWAceNyEJ6uVpExasvsd+KnZhAUJvqT/EnbFKirts7a40LVeksNOOf3Y7
	 TzXNdNdV0g2Eh2vcNqcAwGI+ErVPpclF+EBUHNh4amUVZi5/sOlOT+G/cxtXsxI5GUq4c
	 5O4JdPXrgbPnWRFTe/6QSs+sFLf8qVQwrFE1rz/gbUT/egcm0G6txTS3Btf24rerbV/bD
	 MS7bxKTnsbMsM74s3yC3wOsR5Gyy3ZYihF0mNK+gubpCnu5xyVTpQzILi6mLkQTR0+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=udpa2oWG;
	arc=none smtp.remote-ip=91.218.175.40
Received: from mta0.migadu.com (out-40.mta0.migadu.com [91.218.175.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A78606A339
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 10:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A78606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=udpa2oWG
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BarGHwLxxxqkLTdhvXu4xteJFzwGQ3044ABFlK8tkIU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797242462; v=1; x=1797847262;
 b=udpa2oWGAK5ZNpOVb1e+qwiBvmWrj++D/EWOuMpkUjfaBby+u6ioJfTyqHUD3wBGwMaKzbLk
 rcxzwT4RD6uGCf6elfJXraa+ZHnx/GTT/4kE+b3UYRSxH/9yskUmQB7EHQFB/oCKumicYpspXDt
 /IK2lVnwqT9lADjaelxNdV3s=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2e6497fd6eb38b4e;
	Mon, 14 Dec 2026 10:00:49 +0000
X-Mizu-Trace-ID: 2e6497fd6eb38b4e
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso9382e87.1
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 02:00:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFI36KK6FBTCn1FhZ736rNAuat656OWvUSHFgiVaxpbIIoYYECLqvyDkuO01Dbv/cpvv1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG15BcZjKbsYOla07zWn4qbqv324vUQwPwumnER84IgzxNpdDfF
	azmx1laDGh3rukS4nwk3XnNQYTl6udpRB2M35iin97dfnKhDuk3In3987FtgEQyBF3Gi5tPv8a5
	GjZeyJQddtSwb0WGG64fiKVj4B08cw/nrNkUHfOth
X-Received: by 2002:a05:6512:31ce:b0:5c3:8561:de42 with SMTP id
 2adb3069b0e04-5c513379733mr117429e87.26.1797242448777; Mon, 14 Dec 2026
 02:00:48 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-15-fuad.tabba@linux.dev> <sashiko-outbox-268238@kernel.org>
In-Reply-To: <sashiko-outbox-268238@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 10:00:12 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzaONr1WNAYWA7cuZ+vL0+shu0LS26UJzLfKHz=Ay5cXQ@mail.gmail.com>
X-Gm-Features: Aa3M54rG8wn6-ZQmTNXVm_AfIVl7wFbYXgy4moPdeYtTJr9qHQx6309S9jMOwf0
Message-ID: <CA+EHjTzaONr1WNAYWA7cuZ+vL0+shu0LS26UJzLfKHz=Ay5cXQ@mail.gmail.com>
Subject: Re: [PATCH v4 14/18] KVM: arm64: selftests: Add pkvm_isolation
 host-access test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:54, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: selftests: double munmap of DATA_MEMSLOT in
>   host_munmap()
[...]
> [Severity: Low]
> Does this cause a double munmap() of DATA_MEMSLOT during teardown?
>
> vm_create_with_data() registers DATA_MEMSLOT with
> vm_userspace_mem_region_add(), so kvm_vm_free() -> __vm_mem_region_delete()
> calls kvm_munmap(region->mmap_start, region->mmap_size) after host_munmap()
> has already unmapped it.
>
> If an intervening allocation (such as in pkvm_host_locked_vm()) reuses that
> address range before kvm_vm_free(), the second munmap() silently unmaps
> that live mapping.
>
> Also, when vm->page_size exceeds MIN_PAGE_SIZE, DATA_SIZE is smaller than
> region->mmap_size (DATA_PAGES * vm->page_size), so host_munmap() only
> partially unmaps the backing region.

The second munmap() is on an unmapped range and returns 0. The test
doesn't map anything between the two, and DATA_SIZE covers the pages
that the guest wrote.

/fuad
