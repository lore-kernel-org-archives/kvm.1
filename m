Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199385;
	b=m0P7cA3WCwDE6oJfKph7ZvEufBCVzJhIQXa9U/5g/V8dqnmu3ihBvw9He/z/AD/6Blq5
	 1ZX/GS+iWnkjl8HCoAA6R2bbOZgWKdaGPBscreelS9DjPD+3xwLO0SCNbOq6taKvIJlOM
	 wfaEm6dBiiOCaMOXqgk9/eYt+Hg9fAZZLthbr82J20IqtBPuuvrFVxu5cBx62ogv64EY/
	 jDYdoPCruxrAR6Cv7XbYvkRjtGsV2scFDnxp4v0FTI593RxfncsUwgbSrCzdypMxOHg1v
	 yvFYmKje+AOJWCeiUrQzwn2X6r6d5rqeOfzZMKzKbaQmTbY6D5nnKVhgNYv+GtwmoZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199385;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
	b=qkASSaE4luo5rjGT05nQtXFdQZXEsGA0rjVh64OXgKF0M5miFBUvimaINXc7W/322mXi
	 G+dVmO8u7oRzTOvmmHovqz0iqmQX13btyzAelAxP761vRkVtOsd29biml1cu5kyoF0m8y
	 /442AE62KeL8hju/2dIC4W5nNOXNweGqYfAPPzI/5fzygHm4VEct99yfIsuKg67IlBIFM
	 Ya6+w5jP1AJXMwbtmFp/zYbcHSjZ4BGPHjxlPJYox1a+87O/8GYRquOg+gtz46Fb80acc
	 3ORLUCTKguesqQlc+bHQNPKttNQkEsTHXyqySutgRlHmXcHpFxF4PYe9nih1VHHP3RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iv8LZGPw;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e1mbb+CE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57CE606A322
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 08:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D57CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iv8LZGPw;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e1mbb+CE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796199382;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
	b=iv8LZGPw0S2/aI2TQY/EIceBy86e32btC/GowfoHOKCMUZYA8HM4t7FC3xwIjCerZgHKyH
	1mz6x5KRqJMmyEOkEgN0AcEVidjozlJrTaNWM7mWlNkBJCGvHpVjSxt8wa7Uvi7cVLcKpg
	nIdRFI1ZRoQpD0MAazRYJvHt3Pz/jlU=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-416-GdbK1AjtPz6d569ZIuXHnA-1; Wed, 2 Dec 2026 08:16:21 +0000
X-MC-Unique: GdbK1AjtPz6d569ZIuXHnA-1
X-Mimecast-MFC-AGG-ID: GdbK1AjtPz6d569ZIuXHnA_1796199380
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67dae919cb1so17596185d50.0
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 00:16:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796199380; cv=none;
        d=google.com; s=arc-20260327;
        b=F0vIkCUaNIYOmlaYXLIL+Wd/URWFX7tqyest56iVM6m0lw95G5sy6lF1C9OLbBj6uA
         hwGjupZbKIYuUqpZcmSJnOHdcko9izcrLiadK/IJQiEKs1QhBKFhL08yElFGQ7dsNJ8l
         T8sNGhH2ABj6RiGLf3Jd+6j00Q0T2A2KIoKhC1vFi478Od6Ud75GkXcrCsL37uldMhMj
         5cT9SRM2eRSqba8h+DowFwWm00vgnbXX2BSO+hAI2uchw253CrBPCq7sGoINDYg5vAZF
         xDvbJCI1HumnV4FeXycGfI0n1ugHQiTUYWHQOyKE1qVcGxV+Yx0REwSk7sEucXY5u7we
         zRWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        fh=Ayu0vGgSRE+titT7ipvCa40kvDBmtJPyTJqN+9gg3sk=;
        b=gdnCF4ZOI0uY1hKpZj7zIq51UUZ+acxIfKudaZoLiisa5mMMpSH5eO4R6AvCF9PQ/T
         U7qjwnIGoslinjhK5p99Ab0nx2ne20OjE08Ahd103NPfX3gcLTY3SBhXYCggOqcQkvll
         Bw4s6NKKIo0ibJ3p0MjXXCgP2z+VUqOK1Cn4k+EHWNX02WUtleRhC6U56yt3jGf8N524
         dLmDppgnMPYxBEz96mPJ4DpIin9r9nIyzGJUbeZ1a8MiI0QFdtAPQS1H4FdM+nf6a2vI
         6/xGUkrbdGTQUDgiwxYGv4pxN8ZWBJJOCff6BWVtYG7pO/DCG6L0kmkO7YyGLLLaQxfl
         LV2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796199380; x=1796804180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        b=e1mbb+CE7iL2cJibHpekL5p6JhFEyjO/yuzZs2R3spKbRBAUBXO888XMk+/rC9RRmw
         U0tK1k7h3o/qCRxlELQVQh+eOHXaK6qQ+jPhCWrv7a564T4+Rsbbi/L+DjWseqkTO910
         n6ehPzl7aRTBQfiJJQFM2dj98CEZFUJkWA0UryQi4qlxV8PsV5WLNNFTPcMkZNkEQar9
         kGJsblD6UD0ZJz6LsJepyXfbyWD4AijULefZCBq9KKdCtut77NqtoaVrQZNQqcuFkgVu
         HUrxLAHxfwwqGuIVqocqIFTsqRvHoL2R6LPvvfam6w9s7yEa4QFppuj81//dK5K6aKgu
         Tgzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199380; x=1796804180;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        b=Ku86MLp9zVVmRU8OBCEV6wXKp+gPPFffhlJVO2Drnfl6S+4G6xcBfnFUNCL3hkQk5T
         +rvArydpDH1Hvef4etCMBQ2c4XAjuAdIfM/B2DBEc9+05G2sMKJi1T629Mto1FAyw7Ju
         ZwCSgn5LCQcgSSMlqko2rWRvGxSz1YF3MR7u5iijDQhrNnEQhvN5NYFyEozACpsiCbyo
         OQObsKmraVtfKfE+7SlkUCllhzhxCIi9MFZsv6pNF0U6Dk/uVkcjCoBy0BasooECR0QO
         ZV1lHNsCghw5VwshNs6LGbrBRnwQpZ0LvRvzmJQrH3GYif1EVPNZdndGMMVmUMReyPac
         2l7w==
X-Forwarded-Encrypted: i=1; AL+hErHitaHU+FBed8HIOulDGc2hLU7pC2RyoWn8gNXFKS+qasb+H+gPyNnBNFt7GLIGq8zMYBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ba0NvtEuvMvRopPnAWMYw3hmku778I4ay1DfR5PuPJzSSUduD
	xxdt+yW6alt9eeEailWU/p5Bd610IQpwI1MMs6If/7iDRIdSl08NqtwvDGAdUNAxTXrwnhafgYo
	vwAsiuaMopbE4ea8Ah3QB8vBlM1Mw904LAltqA393C80pn/NUKOulR7xaCWqVVvf56U11bvdcOn
	Qbwk2AK5+uqiMtTUH3Qytbkc1by1CU
X-Gm-Gg: AZFdTZdE0jJ14orqYtLc5i9x+OQhkOpDh6vn369adQWpwjxezyhAfm5uvRTDY08tgNy
	sjhad06kpjEh88oCAMTsDG2HYt3wH2BUtBIEBbKBz5kvWAQCUT1Zbz+gj514GqRQjtfzHDsnVNn
	NlCN83PNDkx8d4vCxipaJqnnckX6rWWVU5yoE0Ptt5AWGoJxGLiVv+eb5SpLvnBUTRoSRE/Sx7X
	d4KbgfW2Pe9wWdyviISUPY1QCtLCJsJ75g/MYA8hNRN6fnsxIZakcC57i4=
X-Received: by 2002:a05:690e:d5a:b0:67d:bcde:a161 with SMTP id 956f58d0204a3-67df4407a4fmr12279897d50.16.1796199380369;
        Wed, 02 Dec 2026 00:16:20 -0800 (PST)
X-Received: by 2002:a05:690e:d5a:b0:67d:bcde:a161 with SMTP id
 956f58d0204a3-67df4407a4fmr12279882d50.16.1796199379745; Wed, 02 Dec 2026
 00:16:19 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
In-Reply-To: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Wed, 2 Dec 2026 09:15:43 +0100
X-Gm-Features: Aa3M54odycDvkOWTZ7RJ_Fntoov0bkonKFVNZdjFCEsvn5GiqpDNAhiAUaA2-TM
Message-ID: <CAJaqyWd2ZaZAie1-=-CFc0_L2LTehKvgV=cMA3cq9KiJ9qxxsQ@mail.gmail.com>
Subject: Re: [PATCH] vhost: reject used ring batches larger than the ring
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Seohyeon Maeng <bioloidgp@gmail.com>, minki@morningstarsec.dev, YanXin Li <fadouse@pm.me>, 
	Jason Wang <jasowangio@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Linfeng Sun <linfeng.sun.dev@gmail.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:19=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> A compliant driver never has more than vq->num buffers in flight at
> once, so a batch accumulated before used->idx advances never exceeds
> vq->num.
>
> Reject used count > vq->num in
> vhost_add_used_n()/vhost_add_used_n_in_order().
>
> Cc: stable@vger.kernel.org
> Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
> Reported-by: minki@morningstarsec.dev
> Reported-by: YanXin Li <fadouse@pm.me>
> Fixes: e2b3b35eb989 ("vhost_net: batch used ring update in rx")
> Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
> Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring ent=
ries")
> Cc: Jason Wang <jasowangio@gmail.com>
> Cc: Eugenio P=C3=A9rez <eperezma@redhat.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>  drivers/vhost/vhost.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index d1831f4e09981..a00151932e4e5 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -3181,6 +3181,7 @@ static int vhost_add_used_n_in_order(struct vhost_v=
irtqueue *vq,
>  {
>         vring_used_elem_t __user *used;
>         u16 old, new =3D vq->last_used_idx;
> +       unsigned int total =3D 0;
>         int start, i;
>
>         if (!nheads)
> @@ -3189,6 +3190,12 @@ static int vhost_add_used_n_in_order(struct vhost_=
virtqueue *vq,
>         start =3D vq->last_used_idx & (vq->num - 1);
>
>         for (i =3D 0; i < count; i++) {
> +               total +=3D nheads[i];
> +               if (unlikely(total > vq->num)) {
> +                       vq_err(vq, "Added %u > %u used heads\n",
> +                              total, vq->num);
> +                       return -EINVAL;
> +               }

Putting the check here returns -EINVAL, but some buffers have
effectively been sent if the for loop ran any iterations. But the
caller cannot know how many buffers have been sent. Perhaps the check
should occur before the for loop, ensuring an all-or-nothing
operation?

The caller is already broken if it performs this operation so this is
a little nitpick, but recovery is easier that way.


>                 if (vhost_put_used(vq, &heads[i], start, 1)) {
>                         vq_err(vq, "Failed to write used");
>                         return -EFAULT;
> @@ -3245,6 +3252,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, s=
truct vring_used_elem *heads,
>         bool in_order =3D vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
>         int r;
>
> +       if (unlikely(count > vq->num)) {
> +               vq_err(vq, "Added %u > %u used entries\n", count, vq->num=
);
> +               return -EINVAL;
> +       }
> +
>         if (!in_order || !nheads)
>                 r =3D vhost_add_used_n_ooo(vq, heads, count);
>         else
> --
> MST
>
