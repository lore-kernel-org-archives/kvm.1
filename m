Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.248.84.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248088;
	b=eid062jQFUI7bc3d37DwxEvvUNGwKLk/KT82MiyGKQLVSKlZlR7PpsTEGcweqFajlzwX
	 unrrS0JVyLR3GfFDBxVCHzjORbib21zAXltgAF7coy3fQoKelPFhzZoVaorcgQK9TE+QA
	 VDr3T7Jlk1u4l2HMneYW/yj5A3d6evlqvfXf9wrUavvNPZ2lLatyDLHaUqKqr4R5OR817
	 ptmQskbkhZWf8dF3Gx3YE/EjjkeZ/NN4Eu/1kWJheesd+pEroHUfV65ZXvGp1qwY5eol3
	 SBIerognRaYwn2XvteXKRaZ09/xDaHgwtTbE4wxwIS2xwQowGTtO3844RN6iC7hcQqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248088;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZdIswi+lZ5pJhk0FCbLkTCVJZi0WvRVRv1hfuFRJWTw=;
	b=pqq8X/XYQ0TVRwIrQ/snvLxaAVc+nvPd2ClyAFDvtH0EmoQNN6V6rY6+kLf2ql6hOLFI
	 71Hy00+menm6OKjV124rVQa5OlZZxigo2B1+u2Io6dde5DA1ucsfeBACoAC/tTWHQ3Rq+
	 tdkx3z05SY7hBW89xRKpeTU66XHMpZC7QzffntRuQMaHlrIWVpXAUQdqLAFgCOg2UfYAg
	 vQn4MSccSIqT6lAP0xqaKJZgSmLIrU8Bh2yRHp8cLA+edWIK4VtXFeam03QtvsT9Nko7G
	 Q8TapJt0fpjLXUPhtZWoGONPxDs+vrt+9ktq3fB+qCBs9cLHFILZ62oBYXPE9JkEzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tls.msk.ru;
	spf=pass smtp.mailfrom=tls.msk.ru;
	dkim=pass header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=LKhQqiT1;
	arc=none smtp.remote-ip=212.248.84.144
Received: from isrv.corpit.ru (isrv.corpit.ru [212.248.84.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1981A606A322
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 21:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1981A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tls.msk.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tls.msk.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=LKhQqiT1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
	t=1796248076; bh=0vMdSrmT7D5DLFrnNtoqHarLqShSFPI4tOOsywOoakI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LKhQqiT1jqHPq/vz2UcVQ0iCNXNqnjm59muZOZoeSsx982vwRE4hRU3TXQ9O+Fkro
	 gpwUTeloyu5XlCL4QBD3ckOz+hm6O4hAwhV/rMkaPKC8sG4HIKfJCk/OvkxKcihFnH
	 TT/FzE9gO4o7+AlHOQQaVA5BDjEoc98sGVAwCKVVO2t3jJTcdNVm+aZ+42x6Q8KcMx
	 SEC6Mdol3Qc8QvMLW40gbciPGFHAmEP/QjiUVuzXvaMpnEMgtrLieZD28CGNBnozmV
	 Lr3DLLuewHkQYoruA/gqlNwknl0Jv+osIFbcbkhdqXL/R01ICnarleNQUqJxCL8o/T
	 9YCCjeTDqMvxQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
	by isrv.corpit.ru (Postfix) with ESMTP id 0E7921EC26E;
	Thu, 03 Dec 2026 00:47:56 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
	by tsrv.corpit.ru (Postfix) with ESMTP id D484D46E686;
	Thu, 03 Dec 2026 00:47:55 +0300 (MSK)
Message-ID: <dacba9ce-4692-4393-9414-ae8f5f8b204e@tls.msk.ru>
Date: Thu, 3 Dec 2026 00:47:55 +0300
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/21] xen queue
To: David Woodhouse <dwmw2@infradead.org>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, Paul Durrant <paul@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Hui Peng <benquike@gmail.com>, Mark Syms <mark.syms@citrix.com>,
 Feifan Qian <bea1e@proton.me>, David Woodhouse <dwmw@amazon.co.uk>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261130143619.219423-1-dwmw2@infradead.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261130143619.219423-1-dwmw2@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/30/26 17:35, David Woodhouse wrote:

> KVM/Xen fixes for 11.2
> 
> Round up a bunch of open tickets in time for the 11.2 release. As noted in
> https://lore.kernel.org/all/20261124232247.23169-1-dwmw2@infradead.org/ I
> used AI for almost all of this. I was hoping the policy change would go in
> first, but I'm offering these for inclusion in time for 11.2 anyway.
> 
> Most notably, this fixes:
> 
>   • CVE-2026-61403: xen_xenstore get_req() copies a full header length
>     regardless of how much was already consumed, so a guest feeding the
>     header in two parts overshoots req_offset and the next length
>     calculation underflows: a guest-controlled linear heap overwrite.
>   • CVE-2026-123069: the per-vCPU Xen timers survive ACPI ejection of
>     their vCPU, with the freed CPUState as the callback opaque.
>   • CVE-2026-123070: PHYSDEVOP_eoi and irq_status_query index the PIRQ
>     tables with no bounds check (OOB read).
>   • CVE-2026-123071: the xen-console output trim underflows when the
>     frontend sets a small enough 'limit' — up to ~2 KiB of
>     guest-controlled bytes written *before* the buffer.
>   • CVE-2026-123072: xen-9p-backend re-reads the guest's ring indices
>     after validating the request, so the iovecs can reach up to 1 MiB
>     past the end of the ring mapping (OOB read, disclosable via Twrite).
>   • CVE-2026-123074: grant copy segments weren't validated against the
>     page size. I don't believe this one is guest-reachable in-tree
>     (xen-block already bounds its segments), so this is hardening to
>     match Xen's GNTST_bad_copy_arg.
> 
> ----------------------------------------------------------------
> David Woodhouse (21):
>        hw/xen: Fix partial request header handling in emulated XenStore
>        i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
>        i386/xen: Free Xen vCPU timers when a vCPU is destroyed
>        hw/xen: Publish backend features before setting state to InitWait
>        hw/i386/kvm/xen_gnttab: Fix error handling in xen_be_gnttab_map_refs()
>        hw/xen: Validate grant copy segments against the page size
>        hw/i386/kvm/xen_evtchn: Validate PIRQ numbers in physdev operations
>        hw/i386/kvm/xen_evtchn: Fix off-by-one in do_remove_pci_vector()
>        i386/xen: Don't inject event on invalid port in qmp_xen_event_inject()
>        hw/i386/kvm/xen_evtchn: Reuse existing backend port in find_be_port()
>        hw/i386/kvm/xen: Don't leak gnttab handle on reset
>        hw/i386/kvm/xen_xenstore: Apply offset before truncation in xs_append_strings()
>        hw/char/xen_console: Fix buffer trim when size exceeds twice the limit
>        hw/9pfs/xen-9p-backend: Use validated snapshot for request iovecs
>        hw/9pfs/xen-9p-backend: Validate the request header size field
>        hw/9pfs/xen-9p-backend: Validate frontend-supplied connect parameters
>        hw/9pfs/xen-9p-backend: Close event channel handle on disconnect
>        hw/net/xen_nic: Bound the TX and RX rings' producer index
>        hw/xen: Bound the rep count of PIO and MMIO ioreqs
>        hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op
>        hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ
Ok.  From this list of 21 patches, which ones should *not* be picked up for
the active qemu stable series?

I'm not sure about the following:

  i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
  hw/xen: Publish backend features before setting state to InitWait
  hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op
  hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ

should anything from these 4 be picked up?

The rest seems to be something which should be in current stable series.

Thanks,

/mjt

