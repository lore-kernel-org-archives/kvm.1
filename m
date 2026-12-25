Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221403;
	b=EvdgfEayNFuSxpLhpvPWlDYpmA+Jkun2Zra6uNCj/hpl8kQE43Jgb90msUwRtJhUTwuI
	 48BDGFRQtaSY7T6kg+aTpUtk1tKenf1SUUQQn0IwZL25bdt+rlaWLNe/RIQwH4oRR/gal
	 OmVZ6X5IKKrmAM1KbL1h4v8MHO962tayP55ptMzyTCYjxEzN2qVAmveMYNnV+AzzkW78j
	 D6rdI5QRJir1wiXV6kdmD0cwjXBzXWnCqXlyKAF6+3v3ZlKPjlyUjlgU3DXgiZmHQI03F
	 bS/aeQ+sg365zLOvxFrDUd3Vbd9vnpUZfka93jmELMDk6UyOXe8Af8uh/6/m25aiviQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221403;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ycosHsovEGIqI3JmkWIYa1jGq0fT4BLTQfKse95Z4rs=;
	b=huM1ifiB+MjL4QvEqttufIeeOUo+ZTTJXaSixzOXy8ne0rtcgf8WwwOUFeugLXtRE1GR
	 0fcsyGe3ZGzr9OVZzxLt9MgTqA0CyIe80hW8LMcFC3MMh7TqY+KweklQwc9DK68bbHxqO
	 KOYPKZQrEQE6yj+O7mEZmVHWP08CLyapl+wqppmEBNFvAVNABOTpckkmb//Rv8H9hODtT
	 Bu+T58E04ImyjFeL/BOLzEtMVjaAI5GbB7weGvCQ5YSjSIEgk4Mp7b10ffIf0dcUG70rv
	 ASPa09lyWLSM1SPS4Z/DJLAgNuNALkavVCDhH12wThchlxuDtsXBZlunrqs44x1+Hsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="a78Z/v4X";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=k8HUWPE6;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF523606A321
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 17:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF523606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a78Z/v4X;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=k8HUWPE6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798221401;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ycosHsovEGIqI3JmkWIYa1jGq0fT4BLTQfKse95Z4rs=;
	b=a78Z/v4XlAr4hJ1M8L3gr6EhtxJPIiDTCsxukRqoFuWfQCFmXdekCOibVcB8pS4s14cXXb
	vvcgQwjDElzScpGVCwFR+1/gt8RrboxPPa/tE/HD1F+aXdL/XHgD+vipWcB4TIKqaervM6
	+R7NlSjUWgQdL5zpfqNvyy6lsyt0xmI=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-668-CxTPETXsPdmDbQtodr7xww-1; Fri, 25 Dec 2026 17:56:39 +0000
X-MC-Unique: CxTPETXsPdmDbQtodr7xww-1
X-Mimecast-MFC-AGG-ID: CxTPETXsPdmDbQtodr7xww_1798221398
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so27598915e9.1
        for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798221398; x=1798826198; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ycosHsovEGIqI3JmkWIYa1jGq0fT4BLTQfKse95Z4rs=;
        b=k8HUWPE6l0duQT735S+gpr8ZdyPH0j4ff7ZVH8MlJZ+IRHuuaRmQi9fLrEMGrFugWs
         jo1mupSpC6e4wB9/CdpDRAQ0IHVcCixr6cfwSUQTayu+9ohEGoXQ9rR8DsUiTv2V3N8E
         chzUY46KHhmAWyveLHMG70Qv0VDEgIwaCfV1/7xH5yuGQMFdbl2QOCzg6zc3NlxWD/0E
         pDq0QGlfv+rUCJdm6zrqQbvtviSUiZsNNvikJOpxTBvzK2utAAZyV9bgnI2FgeQxkcVM
         H+lLp3fXoDgIpkX6xAyXKusE0ZCljzxKcKRTIRYwkpXGMGgkjJlPHZi2qe89R6b+Y7wT
         hdcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221398; x=1798826198;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ycosHsovEGIqI3JmkWIYa1jGq0fT4BLTQfKse95Z4rs=;
        b=KigRS31nFEjRsUVmlTaxgi0HBm+dDnrVGtrMPOfga9cpY2gdgdDbpDU/WKrEWhc20J
         TNJQUD7vsA0PozpMLpKyp5lGA3agzZSy0aniv4XCHSZOCW18oUBXFMNjwK/e80qSZ1z0
         cgb8zDvwx4/1SS77JzGYrms8dmeL3h3rOvDflwbTPAJ3SbPZv1gAlI3EVNsJFImYtIok
         nGwmiWGruhAHvDXCjjVYkZkNFdxMYZZNSLEuuVdhXLFQGDt1qTh9ud4R98DARSLmgqNQ
         T/a1kU48MOurxkU8RNDHlbT9M0gOZ/O/wHcN8V5M4ZPQhsT6N/fh3P05iE3huhGnI+zG
         ozgw==
X-Forwarded-Encrypted: i=1; AL+hErFeKJyyX/R9IjO/lTDCZspZC3+tVB64tWX/DwFpZh1lPqt02/xxDzAPfur41zKhweyJyg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEv0Ku8TJVuVcruIV7rTEYOUHwrD5dQpSZHXR2QnWuUp1EugrW
	9RWSbeEz0WTVgsknBYrQyGXMMKrcIyYfVaNRYzD2fCgCY4nXPuLeQX/H7peqmvwNwJB7rTkkq0o
	U4q/Ku3VEiKur8SCF2bHyksaK0envkYB6iys64CQg207HNE2Sj1VuGQ==
X-Gm-Gg: AZFdTZdejNqg3nm119ELR2iKz5I2FWKXNNladCA5QhFSIz1M0QKWG4Rt1LIe03GOlWc
	VReMAdJ3VswvrmDvhy18lF14nNWOiV70BtV2mP5ESBmegsSlcPTfoMVGThf+99wzRKz/8xDKFWk
	8jD76j3C+Ho5BGS9voeU/v2E7hb/AEXH/dfJFxymnlwzDxfyljLXEy5C2+eQv4qpm/EzNrSaZ4u
	c4qKPzETfyvJKL4iPVvd95MW6DOEHaHpUJafWSvQfw1cGtS6+UcyTJf1WaMFGKKQBn6I+a/lw3t
	H/TMOsqij8apQO4pjMZXXNC2SCa+Pgu56ZtNGaXyZHjSfqfaZhtm0vsnJobvJeq8cmr3tNEsTFW
	OxIOcbBnjjqOg5pLvR3km44eHx7Y0deBVjN+fyaum/lnKNek6/Vq3
X-Received: by 2002:a05:600d:6504:20b0:4bd:d38b:41be with SMTP id 5b1f17b1804b1-4bdd38b46famr128194755e9.24.1798221398242;
        Fri, 25 Dec 2026 09:56:38 -0800 (PST)
X-Received: by 2002:a05:600d:6504:20b0:4bd:d38b:41be with SMTP id 5b1f17b1804b1-4bdd38b46famr128194585e9.24.1798221397696;
        Fri, 25 Dec 2026 09:56:37 -0800 (PST)
Received: from redhat.com ([2a06:c701:73c6:e00:1dd0:965:e0bb:2f43])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm26036531f8f.33.2026.12.25.09.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:56:37 -0800 (PST)
Date: Fri, 25 Dec 2026 12:56:34 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vringh: bound indirect descriptors walked per request
Message-ID: <20261225124910-mutt-send-email-mst@kernel.org>
References: <20261225170137.6331-1-bugs@stellman-greene.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225170137.6331-1-bugs@stellman-greene.com>

On Fri, Dec 25, 2026 at 12:01:37PM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> __vringh_iov() walks an indirect table up to the length its descriptor
> claims. With vdpa_sim_net,

only with vdpa_sim_net?

> a self-looping table claiming 300000 entries

what is special about 300000?

> grows the iovec array past KMALLOC_MAX_SIZE and
> ___kmalloc_large_node() warns:
> 
> [   36.609438] ------------[ cut here ]------------
> [   36.609443] WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140, CPU#7: vDPA sim worker/398
> [   36.609470] Modules linked in:
> [   36.609475] CPU: 7 UID: 0 PID: 398 Comm: vDPA sim worker Not tainted 7.4.0 #1 PREEMPT(full)
> [   36.609478] Hardware name: linux,dummy-virt (DT)
> [   36.609479] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
> [   36.609482] pc : ___kmalloc_large_node+0x120/0x140
> [   36.609485] lr : __kmalloc_node_track_caller_noprof+0x348/0x458
> [   36.609490] sp : ffff8000828a77a0
> [   36.609491] x29: ffff8000828a77a0 x28: ffffbc93850aa110 x27: 0000000000000000
> [   36.609495] x26: 0000000000800000 x25: 0000000000000000 x24: 00000000ffffffff
> [   36.609498] x23: 0000000000400000 x22: 0000000000800000 x21: 0000000000000001
> [   36.609501] x20: 0000000000000820 x19: ffff0000e9800000 x18: ffff0000e5f80990
> [   36.609504] x17: ffffbc93850aeebc x16: ffffbc93850aadf4 x15: 0000ffbbee4e0400
> [   36.609507] x14: 0000000000000000 x13: 0000000000000000 x12: ffff8000828a76e8
> [   36.609509] x11: 1ffff00010514f3d x10: 0000000000080000 x9 : ffff0000e5f809e0
> [   36.609512] x8 : 1fffe0001cbf0139 x7 : 0000000010000800 x6 : 0000000000000000
> [   36.609515] x5 : 0000000000000000 x4 : ffff0000ca37a200 x3 : ffffbc93850aadf4
> [   36.609518] x2 : 00000000ffffffff x1 : 0000000000000001 x0 : ffffbc93895e2000
> [   36.609521] Call trace:
> [   36.609524]  ___kmalloc_large_node+0x120/0x140 (P)
> [   36.609537]  __kmalloc_node_track_caller_noprof+0x348/0x458
> [   36.609540]  krealloc_node_align_noprof+0x19c/0x360
> [   36.609544]  __vringh_iov+0x854/0xb84
> [   36.609559]  vringh_getdesc_iotlb+0x394/0x778
> [   36.609562]  vdpasim_net_work+0x36c/0xd94
> [   36.609572]  vdpasim_work_fn+0x78/0x170
> [   36.609575]  kthread_worker_fn+0x21c/0x438
> [   36.609587]  kthread+0x36c/0x41c
> [   36.609590]  ret_from_fork+0x10/0x20
> [   36.609596] ---[ end trace 0000000000000000 ]---
> 
> Reject tables over 65536 entries in move_to_indirect(), and stop a
> request after 65536 indirect entries in total. Both cases return
> -E2BIG.

why 65536?

> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Sonnet 5.6; I reviewed
> both of them.
> 
> Fixes: dbd29e075228 ("vringh: Fix loop descriptors check in the indirect cases")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>


This is barely readable.
Can you pls write a commit log that actually explains what is going on?


> ---
> v1: https://lore.kernel.org/r/20261211142521.94281-1-bugs@stellman-greene.com
> v2: add the size check in move_to_indirect(), check for a loop before
> the total, and correct Fixes, as Sashiko's review raised.
> 
> Tested on mainline a3e4404bbb72 in arm64 QEMU with KASAN and vdpa_sim_net:
> the 300000-entry loop warned before and was rejected with no warning after.
> 
> A reproducer is available on request.
> 
>  drivers/vhost/vringh.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/vhost/vringh.c b/drivers/vhost/vringh.c
> index 5094715dd8bc..aaf9d48a9582 100644
> --- a/drivers/vhost/vringh.c
> +++ b/drivers/vhost/vringh.c
> @@ -202,6 +202,10 @@ static int move_to_indirect(const struct vringh *vrh,
>  		vringh_bad("Invalid indirect len %u", desc->len);
>  		return -EINVAL;
>  	}
> +	if (unlikely(len > (USHRT_MAX + 1) * sizeof(*desc))) {
> +		vringh_bad("Indirect buffer length too big: %u", len);
> +		return -E2BIG;
> +	}
>  
>  	/* We will check this when we follow it! */
>  	if (desc->flags & cpu_to_vringh16(vrh, VRING_DESC_F_NEXT))
> @@ -303,6 +307,7 @@ __vringh_iov(struct vringh *vrh, u16 i,
>  			 void *dst, const void *src, size_t len))
>  {
>  	int err, count = 0, indirect_count = 0, up_next, desc_max;
> +	unsigned int indirect_total = 0;
>  	struct vring_desc desc, *descs;
>  	struct vringh_range range = { -1ULL, 0 }, slowrange;
>  	bool slow = false;
> @@ -344,6 +349,11 @@ __vringh_iov(struct vringh *vrh, u16 i,
>  			err = -ELOOP;
>  			goto fail;
>  		}
> +		if (up_next != -1 && unlikely(++indirect_total > USHRT_MAX + 1)) {
> +			vringh_bad("Too many indirect descriptors in %p", descs);
> +			err = -E2BIG;
> +			goto fail;
> +		}
>  
>  		if (unlikely(desc.flags &
>  			     cpu_to_vringh16(vrh, VRING_DESC_F_INDIRECT))) {
> -- 
> 2.53.0
> 
