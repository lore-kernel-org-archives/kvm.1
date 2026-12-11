Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986778;
	b=ya9PptPFkDQhJ9VvYKm5IZBU0qIq/NDwrlX6oP32obINXKnnei+dGDocTGzYjCfe5vHC
	 yxuxSnve1oV8wGjAqID5/VIXj+0YOEIbNmA+PRHPb/NjvPYQtMubC0goD8MpumWMCV7qA
	 Jq4dClSA4NtkZDUdZTem334oyflPIlMcOJFPEgcs2q31cBRInSAVueL4puRzXMl+eGily
	 6ULlXHzc+5ApE5jrYxY3jT9ZqLSQXPAcMDLLTCs0uCVypMW5nYHtCtcEq5FY+ojMfbkt8
	 fWuWxqK/nUA3fDmyd975Jxjjm9OA+MkUzrEO8ToPZOPgC4HFM6zQ0/fTRCZ+jA1zJEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986778;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
	b=kxRpO0Kap6buPknuWWfbPor4CRvNeMnXHskS8SfgJAM47A7fRKSR/jbVp76FNbTDDpoj
	 CyjVPCcxHuiprtxBOg/NKitTQBXCcG90hEf0k9gwyqxV38cvIRjJpDQkWYXERjlCsNNg2
	 Lag3fAaSEYo09hB67aq2QPcfwGw99MSu91CNEGzWPUTzXqkx98hCCDUC3ovo5c+11kNcd
	 Dhvb+fdg+Vr6xvJ3yYKdB1cJ6jmIlwaYTYKj+wsubvUqCSxYiZI5IyfDXxPksiiObh4CV
	 BtIu5lYm9kcpFiQMWaQBl4Q9FbjeS14M3EV8xloYMsj241+ika6oe18i7YRksgfjd3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWOJJHBN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IxaZp6lz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EB2606A329
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EB2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWOJJHBN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IxaZp6lz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
	b=SWOJJHBNTml2mAYoYZlE1qrIEVWpM6oJ5dbzWoi3wiXVut5PH0UVJnsm+W+qN5hYrZb8oH
	5oxbrjY8GspDuHq3G0a7Aizx5LwRds/zvvPEENvAgYLx9ryLBoIUivTXVLe3ZGWpSzIbgy
	uDQTcubTITfQhc1aqtO6zvlOBgS+7TU=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-86-5SOfzai_NNaJ8V1HOyqjPQ-1; Fri, 11 Dec 2026 10:59:35 +0000
X-MC-Unique: 5SOfzai_NNaJ8V1HOyqjPQ-1
X-Mimecast-MFC-AGG-ID: 5SOfzai_NNaJ8V1HOyqjPQ_1796986774
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-499ca65ae87so310751f8f.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 02:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986774; x=1797591574; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
        b=IxaZp6lz5Q4EGiQ6XvptToIvb3Ie/fgsX+TTR0bOp9RzdCK1EJkNwbaxjjBWJi0dKQ
         fWKzsn9Zre8TdmWl2kzutqu2aZ3+s5vO8slJ1thdB7ge91VqVrSlah8/3ECahmiFUFVV
         e5B/7qSJdkTGmbcYEVdyKxdhLMCGtlNm73BcLKG29iUzfFM7x9VTqtM32laV4vrBOT6j
         vgvBoQuZThTgzh2NcgwQnAzPq91Glw9P9SBz3VSRySI7+unBnWymWnwYB84ENXjY+dAa
         ZA+2CmcXU21mEnU9oYKnnprfTSTJTWQ/L2kj0LHg4mwac+T/ZqiLo6Xc2PB/RM0nrHvh
         FF5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986774; x=1797591574;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
        b=vHHfcZess7G9byuebfbVb4EWd9pa/R0+8vv7N2lKLGd5Pjqyeb6fW6hZFen5Og8cXK
         DMxv9/5A+djOrXBjK4amp8lNPYKH+MmRCGBVUS2PJ1819S66WUWuNOOoutBfGhUEJXHI
         DrsBInaRyhey1+ZvUm5WpgOHDrmpGE0qsIxAIW/yTUqCuoxVnggPZCieQ3IkloijfMGa
         iPoBmxH4dIQJT1wV4ynuxsWWQBx5kEVhofrrDRFQN+Qp3I03JWdMoBOew1YYlTWVO/H8
         1TQEu5z+gGIscw25rRlOMQsql5Zmclt0J1r3GA8+JDuf3K2osPvSGvm18Gg2hjzQGO1l
         ANrQ==
X-Forwarded-Encrypted: i=1; AL+hErH0ZiKdainlQxbxAW4edAdahg9RU5vZKHb3GsXy/u3uIatMQut+9zpQ/bq1qejm7YFjDdg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ospj10nsXKfpuIWKD2FJIYlHs4RNsZnMNvvKDnH9tH/f8i08o
	Uw9qvzRWaNf9l28Riupt+kThBG0GtRINCxUD9v5JhJTTJF7LoOQ29g+2d1THBxmoO+FjXqLhcde
	L9NkzdPLjue7XXYqF3hoFtBV4kCMbFx0GjKyrDp/7gsoilFjkyqs+BCdPmEYd5Q==
X-Gm-Gg: AZFdTZfr08TrNck8/y4lWY9iRLgeR3CU8IJm++kXpXLVfI3PgnjFbBI4jTOK3NK1RKs
	rLuVUmZCrs8Y/vaD3QhIDJDh6uhIIUR9I35l3we8YZqW0hrVzyh1KHseQlOUh/vGBkmZLdgtBb5
	+gsXwhj1eKF7Sa3NmWdYBlFT5GdpWLeL5D/on91NhMvBD8Wf6gJny1MT2rRchmH55ifBA+dS0uS
	HJE4sDEDD4W/Q53TyeAkYdH7GdTV1lSvqHHkPP/hsggj8pOvMDRD6DvhjoCwHu5KN5QEIwfHMEw
	egudiuvTDsQwmO8Ypsyh45bpNVeCxV8ac9QW0C3CPCAkOyCWsEUFi3e2RWzRQdydqxsEakQKPu+
	T3kGG+uDDEQV56P7uWltGU24osZ75H2eZayU+jlOikbH6hve8BP1XmQ==
X-Received: by 2002:a05:600c:4ba3:b0:4bc:eb1:5575 with SMTP id 5b1f17b1804b1-4bc2c0786admr16910205e9.16.1796986774363;
        Fri, 11 Dec 2026 02:59:34 -0800 (PST)
X-Received: by 2002:a05:600c:4ba3:b0:4bc:eb1:5575 with SMTP id 5b1f17b1804b1-4bc2c0786admr16909945e9.16.1796986773872;
        Fri, 11 Dec 2026 02:59:33 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b336bsm4863386f8f.13.2026.12.11.02.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:59:32 -0800 (PST)
Date: Fri, 11 Dec 2026 11:59:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Krzysztof =?utf-8?Q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 guest_cid
Message-ID: <axvXbpa4TFiraWd4@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
 <axFG8LeimFx1Zrk9@sgarzare-redhat>
 <179630003262.439139.12879743486189024236@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179630003262.439139.12879743486189024236@gmail.com>

On Thu, Dec 03, 2026 at 12:13:52PM +0000, Krzysztof Woś wrote:
>On Thu, Dec 03, 2026 at 11:43:29AM +0100, Stefano Garzarella wrote:
>> 1 commit for all of those fixes?
>>
>> BTW it seems your LLMs are founding the same issue in the last weeks,
>> so, please, before posting a patch, can you check if there are patches
>> fixing the same issue?
>>
>> Please test those patches already posted, and comment on them if you
>> think they are not complete.
>
>Hi Stefano,
>
>My sincere apologies for the duplicate submission and for bundling
>multiple changes into a single commit. This is one of my first kernel
>submissions: I checked torvalds/linux HEAD (d06ce6f1eb5e) without
>checking net-next and lore.kernel.org/netdev first, and I should also
>have split distinct changes into separate commits. Going forward I will
>always check net-next and lore/Patchwork before posting.
>
>Please drop/ignore this patch in Patchwork in favor of Nguyen Dinh Phi's
>merged net-next commit c68d8b4cb2e7 ("vhost/vsock: annotate lockless
>accesses to guest_cid") and Bilal Hashim's v2 thread
>(179614298864.2872.3567081270371906851@126.com).
>
>Looking through Bilal's v2 and Michael's hlist_nulls follow-up there,
>two small notes in case they help that discussion:
>
>1. On Michael's question whether synchronize_rcu() runs on every VM
>   boot: on initial VM boot vsock->guest_cid is 0 (kzalloc'd in
>   vhost_vsock_dev_open()), so synchronize_rcu() is skipped and only
>   triggers if user space calls VHOST_VSOCK_SET_GUEST_CID again to
>   reassign an already-configured fd. Still, holding global
>   vhost_vsock_mutex across synchronize_rcu() blocks unrelated VMs'
>   vhost_vsock_dev_release() and SET_GUEST_CID calls during that grace
>   period, and leaving vsock->guest_cid non-zero across synchronize_rcu()
>   lets vhost_vsock_handle_tx_kick() keep accepting TX packets with the
>   unlinked CID until guest_cid is updated.
>
>2. On Michael's hlist_nulls sketch: get_nulls_value(node) != bucket
>   catches cross-bucket moves at end-of-chain, without needing
>   synchronize_rcu(), if other == vsock returns early. One subtlety is
>   same-bucket CID reassignment (e.g. CID 3 -> 259, both hashing to the
>   same 8-bit bucket): if two instances in the same bucket are
>   repeatedly re-added at head via hlist_nulls_add_head_rcu() without a
>   grace period, a concurrent RCU reader positioned on them can bounce
>   between the two nodes without reaching the nulls marker. Also,
>   hlist_nulls_add_head_rcu() updates n->next via WRITE_ONCE() before
>   publishing head->first, so rehashing an existing live node (unlike a
>   freshly allocated SLAB_TYPESAFE_BY_RCU node) needs smp_wmb() between
>   updating guest_cid and overwriting n->next.
>
>Thanks, and sorry again for the noise,

No problem, but please post those notes in the related threads.

Thanks,
Stefano
