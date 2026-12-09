Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818178;
	b=lwhH50wSbupyT7YRTzpZxx7AVBGkX5ogvnnx3IiPj2KuFvTLv+59mdmP6tDAFV9KuDNm
	 nEdD0e6qSAgFeVRXxiwHxulvnAhQYlYAOxEcugs9X9pckGobMQqwFiXCWKubUbtNrFL4d
	 Jo7qwdCYKJyDipZoACMtI7dTpzvnwoWg9f80zkRZIDVNolw+bQIQlQGl8WtYAzZE5GcH5
	 UIERz5hUJDlihpsaibMRog0D+YkO/q7nW849LS5urfeqZ8MuwDZ/leNAM+qysMBf5GK3S
	 v8ZssNWdGKfcd3sT+0IyM+TwdIE3+Q8COp44W8P5E1BPfEOVHjHVDERFDZThhQdyiYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818178;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=/GIR/Ydb3btO5AhAhmlg8Ks8y03ykQ4OYXKuVpH7ym8=;
	b=GQT9hZPHcNZ9p/PSp3i7smorloXMf96JVvr619k7+bOWCx2dNq8pD/UwQvejpZIQwTCN
	 lmG+jToPkKHM/j4EQztiEqviotP0AkzjvVyztaAxpf9MXO0KnLBVSGNq80y6XNds5CvlQ
	 eYGmjr3YJKy6njD8+Yk4rDMP0C2mUfdLXUU3V2BjqM4X+iiEKWfJEw5KFQaex/am/Jk7b
	 Dfsbqo88pQDy7vBGUgm10p79GnwBRDmn9ktd/bZlP0qEfxpxb7it+JmrOndCV/bGlIxZ7
	 PecdJwglFGExD0NuZUuzihQ5oA0PvKK2Jcl/tjB/dhcJyX855Z6P4R7CQTMfRtIG4eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hb0d7sH9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=arzrmgmQ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D72606A335
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 12:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D72606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hb0d7sH9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=arzrmgmQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796818176;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/GIR/Ydb3btO5AhAhmlg8Ks8y03ykQ4OYXKuVpH7ym8=;
	b=Hb0d7sH9x3tqNN9oXv7kTP73o+us1MCgUhNAAvB47wAueRSKLoJAgu3olfRIF7ob7J/Kl7
	mzzup8v7IqItlczlRzuYZV/iHTecpcYDfoaUEz4Sk4tASfuGQ9ogDk4/9R+Fttf4QiUL0G
	76BCg7tf/cdpvz4QdQXIbOzJ931YMmk=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-120-g4tS6XAVNr6t6Wtz7gZIrA-1; Wed, 9 Dec 2026 12:09:34 +0000
X-MC-Unique: g4tS6XAVNr6t6Wtz7gZIrA-1
X-Mimecast-MFC-AGG-ID: g4tS6XAVNr6t6Wtz7gZIrA_1796818173
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so504419f8f.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 04:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796818173; x=1797422973; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GIR/Ydb3btO5AhAhmlg8Ks8y03ykQ4OYXKuVpH7ym8=;
        b=arzrmgmQPfCJuyO8cM+sjPdMa3UAFpDdEdOsG+2BKVZPu94Kxl8mzygIdAluRKC/YI
         f696t0aRps/NnW0Haryu//S8iU/dHl35qNQ6pWHy9LPK3smADI1m77kUXyHnExuWHLHr
         nc1J/ISNmriUXcjKXA/2X0O892MIYScgjA/KP3EyvtCYQbA8KjHpaFjllZXhXCGHcbOu
         6RHrkJSdNSyvBszicTGEpAdyv+TUeFD7N0RLKdz/sIqVKD/eUbZIhIbvyP58i9aL+fHI
         Du9ttzwFfRPjR5T/c2Ta9G3CZMzqbqAbxYZD0qhwRRsMh/pDegD+rXEOx+o6eqXYzFUD
         fsjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818173; x=1797422973;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GIR/Ydb3btO5AhAhmlg8Ks8y03ykQ4OYXKuVpH7ym8=;
        b=VVgZnDcyDF9NPmGd+WDt5YHm7eaAcJpujdEBAZteG4eeys8m3s61a3L7Pn4u0Yf2K4
         sJOd2sZx6jjJWP6UEKQTyc7OPTp3p9CsqYxjJT0A4EjJ+pkS+rn2UJz1tEy0689MTAXS
         tDCR6aHG91D0ok97xGVAUR44HpSjy1UaaRpkcudq90PQr1U7nq7R/LB+FaNqxZnJvL3r
         h7cn8tjRZRvrOJKie6WhSM8kJAiN8be26dyKa7S6zd6ehb2QRu4CEqF/96u/L/KZ1pfV
         g22YduKUkV6+75PHEw8W6HBbKqaDGyooyVeReU2q1CLi5/VjoQVCR1ILk4S7Ep+sbOG1
         YO2g==
X-Forwarded-Encrypted: i=1; AL+hErHL8XyAn5ft1AP5bibCoi5x3suk0OLYcLuXRey3ePdWjWFAhLhmdBweRpBlZ606gS2rn5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2G4MODP0hQiX3/s5zQHXGBj0lhRJwp28QVJCFMcs+SSrw4vxM
	jungGGh4zc2oJeHkJGupwhb6Roe8cAsMI4+9slnGVSphhzfPOxgWr2VAb3UijCaRNHF0GXUYQJE
	pL/R38yszYLzjRG0xl7fEk5nuDrAVG5VOQfUoG8KQjDjg/2koPcfd4g==
X-Gm-Gg: AZFdTZepyKyWNCdCHO0YUVwZYTVjP/GLxnKMM350wuPZ5Y8atIFZzyTbumMTL2Hcl6b
	efFZLptXYjLgBhBkBT53/FtcDEU7Kh8uLEsHxB/OxGDgs2FYjWls9DvLcgJTbkbGAu4IedH19ic
	FVzLh5YfUUT0jBiC/Ch6SxjsmnbtfPM7rcULdhmPklXJ0quD1OGlKQKECHqykjCjYvUFE5ZkFwh
	XZsZqG84XY2q+TuvY3m2831IvXJx8SYcBpTQXYeC0KgH4GoKskO+AoxZRQaRS45fO8HFe4f7lxJ
	kjuWY8fcezHapNuE/LHqBJXssfbI6ZtXMv0r3m+locVkQ/8ys3XdzvcUtqNVNwX6H+swPnYA7yR
	MtyeF+N76nxV5ibFEEewD95ZkvN+0liRPR+GBp57jv5JkKktlXJ9S4psxHCjhmQkqbpeqQF2bLc
	Bd0dcpPZDbtYZ3unY=
X-Received: by 2002:a5d:5f51:0:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4e048b6f2eemr4844722f8f.11.1796818173267;
        Wed, 09 Dec 2026 04:09:33 -0800 (PST)
X-Received: by 2002:a5d:5f51:0:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4e048b6f2eemr4844661f8f.11.1796818172807;
        Wed, 09 Dec 2026 04:09:32 -0800 (PST)
Received: from vkuznets-thinkpadx1carbongen12.rmtcz.csb (g3.ign.cz. [91.219.240.17])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm6288792f8f.16.2026.12.09.04.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:09:32 -0800 (PST)
From: Vitaly Kuznetsov <vkuznets@redhat.com>
To: Yuhan Ren <kh05ifr4nd98@gmail.com>
Cc: "H. Peter Anvin" <hpa@zytor.com>, Sean Christopherson
 <seanjc@google.com>, kvm@vger.kernel.org, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org
Subject: Re: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted()
 failure
In-Reply-To: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
References: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
Date: Wed, 09 Dec 2026 13:09:29 +0100
Message-ID: <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Yuhan Ren <kh05ifr4nd98@gmail.com> writes:

> In kvmclock_init_mem() (reached when num_possible_cpus() > 64), if
> set_memory_decrypted() fails on the allocated hvclock_mem pages in a
> confidential guest, the error path calls __free_pages(p, order).
>
> When set_memory_decrypted() fails partway through or after modifying
> page attributes (for example, when TDX MapGPA fails in
> enc_status_change_finish() after the direct map has already been
> marked shared, or when SEV-SNP page state conversion fails), the
> pages may be left in an indeterminate, unvalidated, or shared state.
> Returning them to the buddy allocator risks exposing subsequent private
> allocations to the host or causing page-validation faults.
>
> Leak the pages instead of calling __free_pages(), matching other
> set_memory_decrypted() callers such as alloc_quote_buf() in tdx-guest.
>
> Fixes: 6a1cac56f41f ("x86/kvm: Use __bss_decrypted attribute in shared variables")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
> ---
> Changes in v2:
> - Resend via git send-email so the Fixes: tag is not line-wrapped.
>
> Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
> error"). Verified by code inspection; not live-reproduced on a >64 vCPU
> confidential guest.
>
> Found during AI-assisted code review; root cause and fix were manually
> verified.
>
>  arch/x86/kernel/kvmclock.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
> index cb3d0ca1fa22..8e68128076a8 100644
> --- a/arch/x86/kernel/kvmclock.c
> +++ b/arch/x86/kernel/kvmclock.c
> @@ -251,7 +251,11 @@ static void __init kvmclock_init_mem(void)
>  		r = set_memory_decrypted((unsigned long) hvclock_mem,
>  					 1UL << order);
>  		if (r) {
> -			__free_pages(p, order);
> +			/*
> +			 * A failed decryption transition can leave the pages
> +			 * in an indeterminate or shared state. Leak them
> +			 * instead of returning them to the buddy allocator.
> +			 */
>  			hvclock_mem = NULL;
>  			pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
>  			return;

In principle

Reviewed-by: Vitaly Kuznetsov <vkuznets@redhat.com>

This, however, seems to be a common pattern, see e.g.

commit 27834971f616c5e154423c578fa95e0444444ce1
Author: Li RongQing <lirongqing@baidu.com>
Date:   Wed Jun 19 19:18:01 2024 +0800

    virt: tdx-guest: Just leak decrypted memory on unrecoverable errors
 
I'm wondering if we could use coccinelle or something to find them all
and prevent new ones.

Another idea here is to do the same thing alloc_dma_pages() does: try
encrypting pages back and then only leak them if encryption
fails. (Maybe we can have an API which does this combo?)

-- 
Vitaly
