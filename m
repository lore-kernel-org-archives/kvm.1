Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234281;
	b=EGm9dBpmUaw00NwPkkbwDeOAKKw1IHlpAsXHVrLBdVHstnhfD7RyEDk4R9Ry2xmdqpK5
	 +8jletv5VDAmOqUqNFHACznxU9k0J7H+spIf2xtt7EWcjDUj1zDaVR2JBUV6UsegLIcSh
	 athrhVrEq7k2LgJFPrbLfTsoiA+TWDEIdxgvYBDWfenx0lIU7cLkFT0nOiF/U0iizaZjV
	 B7qCDJLsFiD7lfwiifPIH/J7gOJCVJl+fnpbzHQw4XCDiC8nSC6W4ujAoH26kq4XtUi7B
	 wOsMsxbOheQc279mkmSzYN/PYR34ltvIItwmmBODZVYo9IqKW9x52fFUtndH45o1Z4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234281;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
	b=3xlBRylzypnpmgbYfZIVPIMHKCwrZC0rqfES2Sh7RIQTDGm861Gz4z05e+TgGEZHKVKG
	 8RLeUrVn5S9U26B6U2SwM8lalr8jzBz4fs86fCy6XZ0wC2aHOo0c9P3i9jofzFvBnsROp
	 EpnRMFdZDa1J4qbmQdDAspWSfddo0jizViWIH4C8K5+7QEbkgr1hxCpd+5MtfPyaA9h0V
	 zEXb21SRnoAR8tu3XO734qHxVMZ2NQMm10xf+CnvmpzB4A3YHWW2kcZUoZsr4IQMBrSUb
	 H+55iIgzwlx95LkBy0nG80YsmdJXPX6zwqlALlGBWZfSsHLn99BfJq2LcK8UV5BcgSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ghff0ngY;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DSn0Rort;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2369606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 07:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2369606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ghff0ngY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DSn0Rort
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797234279;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
	b=Ghff0ngYBSfFXp34HDxs3Z3MdEA2CPLPI8Be/kkgSQLxo030wJpI+Mfu4TSWccv05q2wKv
	q0+ultM746oJRjrdfRRxPN6MspcBtUgIIHK1d3CYIFYAKyRsQKMhGjSI0+fvKrl/EIJ683
	vYNwVZwCKfTW/Ckls9fyYk9N/+0SJzQ=
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-330-8kTFSvrdP5qeRHCKn6_4Pg-1; Mon, 14 Dec 2026 07:44:36 +0000
X-MC-Unique: 8kTFSvrdP5qeRHCKn6_4Pg-1
X-Mimecast-MFC-AGG-ID: 8kTFSvrdP5qeRHCKn6_4Pg_1797234276
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b3b7d66416so39985007b3.3
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 23:44:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234276; cv=none;
        d=google.com; s=arc-20260327;
        b=J7aqAUhbUBi/rxVXCeTBx2IHmSX9xhCWzzOj3HbZBD0c8+xNp2gkTN/xWIF5fLiQ6U
         NXW8AxBUd/Hv7D7TKk5LKhMC3cRZFARnSfO8nTwMmr3SBtyhric2+Nbx8yepzE9Dbiue
         03a21KDahgf3yIUe8TPLGglFjDiN+ivtIbxRfvE2GKsXL+dh0+QkpbyitEB4pP5gQPkd
         KxP66D+qRzbyyk1E1DiIH8K2fVj1Zsx2j9bz2dCPSrlHtz9y8rPdj5ltTAokmBX9y/i2
         Ohi7l/RQ2b25VibQtrvyxzz0K/sUArBmr148GG8DjubAz5Rjz2IQ5fJ3ZPsD63OC+Rgn
         vFew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
        fh=uy8kqNEgtLuUZYmZG5QZrzOVxDwv5tF6nWpQswAMmJw=;
        b=lpntt9eb4opKN6lsAl8d+lIanVK4HpZpRS68BOymZyzJZ07dngcXBMSMGi6r8Jsmpm
         J9xfAEnfrQhYXh5oqLxgoibLRZ1lTSFZ/yXDoOMDi25Msgyg8DdU5lvw3WPYSZ+qpMxN
         l/jlljFWhWyQoPsvSVD7YAsmBSSbgSC6OBy1/OQqLluwqrxFT7EW6SNAqm7bUSIFh4Bh
         Vgh9ptwu5OxQoWmztJSLpv0FrE4onRdDJroGwJMB2LvoxR9Qbfqrl5NJNzzxGBCFvC1m
         2ntyD7B+OOciaMWtUaQe/xUk4pJmgkkLoIsmV4pnwVeY737mIGlPnTgV8mK4xkt7ST/X
         NNFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797234276; x=1797839076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
        b=DSn0Rortk2Of/ceDdNDFvyJ3GvCjcMXVnPRuGxwkVPdzVfVpvXYKCxqPNlCKQDJmiL
         /+HTUC2s5AttpWEoweeYKrbrU/uP0nzy8ZDtpaneEfNaXJW9eyL6Z68HUO5M8xLH4y3s
         BlfNrFOn3EnP7xZmaJtNsed3TktKL1U3CwrA9hlT7iPUd7yqSoti2eiR00B8F+3DMqef
         nL5N0rnt0gtSpllmvmKQQiP2entoOIOp54dYUJ58rvQX6oEcYpSFo4llhxnCJCx84PXj
         Dfgr5u4QCMZ4oXfZwvAzfPE+WLrNqRtfFd0gtJzE3dIUu24yTGq5Cd3DkTIh1tV56yLf
         +kdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234276; x=1797839076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
        b=HFS2PO1Lz/lMfLUBa9I5aRBd1prWhJ3gLnmABnV5/zvBHAMbyY5vgeoLOh9RTRv8hE
         ZbPPnF+Isz1OzFXHMmy0uLLEE7QBuUW51XQmI7ync4iwgk7WYn5p/ZT7ekLlDhJWKOu+
         U30n4JKjQ3rL9l867jdwzALtoNgkhclCTYbCc1f8DTUihzdXY/Ux0BrrejVRYiTdgc/j
         vRRsCkqjDEbITonx+cmBO01/4NvHjsiGtPDDkoTnX+ZSLGNFqvNLSDLoXkj8bP2wbcX/
         vKIga97kmU4sAXZmW2+4o+xw2xJqtRiGWJTUtaH9DsF028bugIp1/UaWoo0Cgv8J5wJc
         kwDA==
X-Forwarded-Encrypted: i=1; AL+hErEfuFVz3pOkHrejaAHOgn8HnAlJzu9ZWJbvSgrLp+Epo+o7g0jU/5LlzePzNoClmP7QesY=@vger.kernel.org
X-Gm-Message-State: AB4q+uENbuwkxa8Rj8V5BSK/RRD/HBLEUHUCqfNceWi/trRpx0TC4yg4
	dpRu7E+mMZ16vGMMnM6TdBiL+DxdZ+HHV4APZ6bfKXCMvNrYyPl6KmtPuWiG/4iXzeKidERTie3
	RSPY5DHyc+MIL00GjR8tcNVjcoK6sdIUjMIVFLo0eYewPGjDNsEZiGdXXfzCPjs5WmkpQ7VHSWW
	6lMsvIoDbKbxAcOc3+8+45NeKB+vL1
X-Gm-Gg: AZFdTZfzgX/etIJEdOoxkHSPXSgOIPKQ8sxq3E510xfXfHVVdV79k5WEm9wHVZ/KzXd
	tF3epPhJJR8YThSYM8xmlcADzJ0ysGaHzuwlIRwml/LU/6QBEDDyAVyeATa7C+gwnazSLiafgTV
	ERTbo4rqq60OSUUXBfX7Jrbeg5yNNiRx1NgbTZlx85V+RHVfyFizVscnNCHJ/4dVo2SFQmEudWk
	scsHkIxE7MNCO4nHzilOIJtBaiU+d/conLP5XAaztMFh3Tzht9CUBVvseg=
X-Received: by 2002:a05:690c:3481:b0:8b5:5e99:b04f with SMTP id 00721157ae682-8b7775d3634mr22172677b3.37.1797234276273;
        Sun, 13 Dec 2026 23:44:36 -0800 (PST)
X-Received: by 2002:a05:690c:3481:b0:8b5:5e99:b04f with SMTP id
 00721157ae682-8b7775d3634mr22172507b3.37.1797234275750; Sun, 13 Dec 2026
 23:44:35 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DM5PR20MB213465BE22E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
In-Reply-To: <DM5PR20MB213465BE22E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Mon, 14 Dec 2026 08:43:59 +0100
X-Gm-Features: Aa3M54oDeSWORePw8dCcKo8IOMYaT6nKEWYXRSG51dca1_sQ581GeDPqhkdV-Is
Message-ID: <CAJaqyWePjhbO7ASSyjXWEGbdKWCfO+cKzbbSvaDVR=KYcv3OGA@mail.gmail.com>
Subject: Re: [PATCH] vhost-vdpa: check DRIVER_OK before mutating vq state
To: lite luna <NicoleBarnes6102@outlook.com>
Cc: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com" <jasowangio@gmail.com>, 
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 5:41=E2=80=AFAM lite luna <NicoleBarnes6102@outlook=
.com> wrote:
>
> From: luna lite <nicolebarnes6102@outlook.com>
>
> vhost_vdpa_vring_ioctl() calls vhost_vring_ioctl() before checking
> whether VIRTIO_CONFIG_S_DRIVER_OK is set and v->suspended is false for
> VHOST_SET_VRING_ADDR and VHOST_SET_VRING_BASE.
>
> For VHOST_SET_VRING_ADDR, vhost_vring_ioctl() overwrites vq->desc,
> vq->avail, vq->used, vq->log_used, and vq->log_addr. It also resets
> the IOTLB metadata cache. For VHOST_SET_VRING_BASE, vhost_vring_ioctl()
> updates vq->last_avail_idx, vq->next_avail_head, and vq->avail_idx,
> along with vq->last_used_idx on packed rings. Returning -EINVAL
> afterward leaves vhost_virtqueue out of sync with the vDPA device.
>
> Check VIRTIO_CONFIG_S_DRIVER_OK and !v->suspended before calling
> vhost_vring_ioctl() so both ioctls fail with -EINVAL without changing
> vhost_virtqueue state. Remove the duplicate post-call checks.
>
> Assisted by Antigravity and Gemini for analysis and QEMU KASAN testing.
>
> Fixes: a09483c4065f ("vdpa: Block vq property changes in DRIVER_OK")
> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>

Good catch!

Reviewed-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> ---
> Tested on RISC-V QEMU with KASAN and lockdep enabled using vdpasim_net
> for split rings and VDUSE for packed rings.
>
>  drivers/vhost/vdpa.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40c..968a9d0f8 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -748,6 +748,12 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa=
 *v, unsigned int cmd,
>                 if (copy_to_user(argp, &s, sizeof(s)))
>                         return -EFAULT;
>                 return 0;
> +       case VHOST_SET_VRING_ADDR:
> +       case VHOST_SET_VRING_BASE:
> +               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
&
> +                   !v->suspended)
> +                       return -EINVAL;
> +               break;
>         case VHOST_GET_VRING_BASE:
>                 r =3D ops->get_vq_state(v->vdpa, idx, &vq_state);
>                 if (r)
> @@ -810,9 +816,6 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa =
*v, unsigned int cmd,
>
>         switch (cmd) {
>         case VHOST_SET_VRING_ADDR:
> -               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
& !v->suspended)
> -                       return -EINVAL;
> -
>                 if (ops->set_vq_address(vdpa, idx,
>                                         (u64)(uintptr_t)vq->desc,
>                                         (u64)(uintptr_t)vq->avail,
> @@ -821,9 +824,6 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa =
*v, unsigned int cmd,
>                 break;
>
>         case VHOST_SET_VRING_BASE:
> -               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
& !v->suspended)
> -                       return -EINVAL;
> -
>                 if (vhost_has_feature(vq, VIRTIO_F_RING_PACKED)) {
>                         vq_state.packed.last_avail_idx =3D vq->last_avail=
_idx & 0x7fff;
>                         vq_state.packed.last_avail_counter =3D !!(vq->las=
t_avail_idx & 0x8000);
>
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
>
