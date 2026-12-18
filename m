Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797583951;
	b=QLmydswoDFLo6hyHrrrf5x7SWINH9X5GszUFs/vi5o8WYfE6NuGpCHE9GQUJU/lDjMcB
	 BUAIHkst0tU2qsXtH2IBngY6viYlwyAoBImAeJ36p0NMosh66cL1n3iIKK+7qBsjTB3Hl
	 apDnHnaRkGIMTLcRhcTPsHe8ODs2Iw3GLbrofLx45D21mdz55U6rowqmTIv2zNoXAc/os
	 n0P8LVJ94I8ehT0NTlnz5gkSqVoEgZWI9H0ynIk/bCLk/C5kMDy/CWNiuTAM6jWjz1kIl
	 Phj1eC6K8DmyHgOEuuJPhI+rCfqwqG0bo2yf8aBTD18X4Dt52JqKmmWg1WPS9KVhMeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583951;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
	b=kW3f2D8S1LSFzeUmp2JGm+Vwz/1QfrK7mkJt5eCj+Kb+MGOyX8mN72a7aqQUdHs+4cfi
	 gw2zly4710OzRRgJwGUjP9F4/KBmyE2N8llurItgjFmnF9wMj3K/mRIyPFdFNjQK2e4kb
	 BLjEhtYF+DfVbn9d8SVcJVjExocuUWoWQpqbqaZK53OQU6DomIghHqKQDX5OJd9YcvgRY
	 q81qPeeReIESook8mnZ4+xv+Nimf45k94EqsgxHCL24LE0MIDI1oEz/ZOk+FZM3CnE0Yu
	 uei/9smtzH5VZDNIzDsTY9W2yZXJRMb95rQCbbJsh/K42JFgz33XOP7MTkQFeFvUfoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z144YgYE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B7L8aSZk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEDE606A331
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAEDE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z144YgYE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B7L8aSZk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797583949;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
	b=Z144YgYER07cHhpP6upfWAv45AB7KGMTTZpkqoXtou7o5/Q+BRCDyxiXV0LRxbZ+qJPSPX
	7DnFLZgd1OXPtsEnXAn8srJ7ZTev54tSVJjvKfY7k/k5ZdAQOI8xVhO/tDok37W1U65E4n
	nZISb5G5ZTS0KPhKtXVP6Ha2CtmreXg=
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-450-p543G5kHNgOG4_IjE5nfkw-1; Fri, 18 Dec 2026 08:52:27 +0000
X-MC-Unique: p543G5kHNgOG4_IjE5nfkw-1
X-Mimecast-MFC-AGG-ID: p543G5kHNgOG4_IjE5nfkw_1797583947
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-680bc51760aso2857156d50.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 00:52:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797583947; cv=none;
        d=google.com; s=arc-20260327;
        b=LSaPKF7HQZLiyigMXccpQd7atGGJVE71F+Z3rm4MM5HpURtxn3osGGXQU/VZuUYfPo
         VI/0jU/vyGHRyPnjwM+yEgYEGKdyN418H8ZYGX65FSbRvj1k+MnloiPhkt7QF9Xn/26a
         AMyqxfZpeA5TbSBGZi4RDXYnrbJ/dR1OR0hzJYIxMlI3syhK94kipm+XlFBmHZrGj4TO
         MC5isc6DUYJxcrQOZHWA32ZbUqgZ6cvexKV/snWrPBbseAqpy2pwpOTy6WTeowFCnsXW
         EFdRvQMjR6utHuiT3y0VVFgAbUttIy7Jx6EWy8bj/OAFx6ipYnmL+nG6cyftUVLTenlY
         AMAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
        fh=n1yGOe3r/cZrVp6eIVmiAc/3eusZSUPhdobpBJfftLQ=;
        b=c04rXDTNDxel0PU0kPPMfz1BvC85dUdgr18n9udinjG7FAW7XBb9rWMh5IVJSnmJpd
         GPk8vwKVvyZTB8VoEt6y1pRlQKpiSyVN+dJeGHEU9LSi31x0xE+YuqRWNtwmVT91B6oD
         1Ibg//cZ/WqGCFUApaYeNIcqV/zCBlwFMTzqtHetF/UQC7xBbMR9r2DV/Fa+yqEBMpvU
         +hhU1cAS6TWQmqr7DVsuEahDQKi6ju4+uyGyByLBBD516etVqnpq+wTxZTiwJnc1yvwa
         M2/8zWIXjYRgHqN5+EaKbHznv6bOkMl7BocMjXghEkgi0Anc3oX2jyvXrApToI+D798o
         x+iQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797583947; x=1798188747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
        b=B7L8aSZk3Gy47dEltJktfdTaKHjtyBc2jeIy6li5EG+fpz3BEDI6ZLI/dhhCLQczwf
         KBB5elJY5DNF99n3BJXODkU0NEfPzFypfne2lFffuZfoCu6heB/SJfQSY3a7ZIv8BRiz
         /lsIRGxweRwlpqa05IjvY0aqaNExMHicN5daZ4bGgyCQ1dD9+P4AG7oGTCOdXX+fLfZH
         GKxs0f9crolv56FDd40rSoys/NO6LaKNN3TrMT1LC2IAFh6KW24g8iy04zYvEUKTkjwy
         HAUAwx5S4VmE4rLj46+NOvLfd4UffGBGKJ+0G16XeX0X6l1WRkEg2B6iJmjmCwThwvyw
         hQOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583947; x=1798188747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
        b=XbL1LFS2IiCgX2M4SEPoZHR4gnYi2iEAskKmoBMKXLH568QEDsc8jXAELiQc2A8Dia
         kCbzsuM8weLPLBPw/QFcElH6qgi38nnXsbWQALr6kUtqR13nGczfM1cvaorX490Z+1hd
         W8MVJHEBHj2RTNty0eJilyvhzXdKvQsCavXJiFrv4hezFJcyI1Y3z7KJT1279aS4xVDG
         HirqXkWNU73thuVUd38T5ch/2OPY/PH+gRqFdUMIlAiOgHSilebN0N/Csd05rGUwNLq6
         NwUapnupYIVO1OBmd3gVlMVu8eR+pY0ywfuR1pHfxRcn16IpOJDFEZZ4YLr+aUAg1uY9
         Oneg==
X-Forwarded-Encrypted: i=1; AL+hErE0Rea/oer+RsQ87mXOcQ4zNmr1D2agibywsEHbRDONVHijB/LUVIkJE3QKI+kuXMdBhgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWPpzwMJomj2kdao6URaWthk5hR22wTggZfWttmW8yxsK3AdlT
	3TlJd3tXB5gV8KSjrLKONdnghjfiIuzpde5w7t1iJpGp/v3jjojesJ1gem9qqY8UHS14zv4a/Kv
	URFGzahHWId+cQZ5J0g1RjuWcT9oCulUYm+gwJlY/Ei2sHvjKdml6IPg9DDt2iWmPQGtIdZPKQI
	/EKtmD3799pL2HFXyDZtH8iaVY4wU0
X-Gm-Gg: AZFdTZeYCwWIH5TL/c7qlUg6NEplU0bSsz1NEIOTVA1ziKqLO83SCR0oNHeE9Py5/k2
	bBx7F8dW9SN23TYdZoqcnGFgodXV67zq4p3NK/bWcdNK5W06IHZAZPjFt4LCIuALQJVC5o5UrHh
	XCoYX8jJyUArxZ4NYO/Qa5w/kMceoPVxto7OVZkE/9xXjYNa6hUEwP0ZmmR72EgV8UOhLbWRFh6
	Ya2SK4bIMnyMAhncFRDWCP4/1+MAnd2mvI3VLKshkAZ5oPyv1pZ2dRPd/2MkIAZ6eeVgA==
X-Received: by 2002:a05:690e:1301:b0:67d:c638:4a0e with SMTP id 956f58d0204a3-680bd377798mr2300387d50.2.1797583946629;
        Fri, 18 Dec 2026 00:52:26 -0800 (PST)
X-Received: by 2002:a05:690e:1301:b0:67d:c638:4a0e with SMTP id
 956f58d0204a3-680bd377798mr2300374d50.2.1797583946221; Fri, 18 Dec 2026
 00:52:26 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211142519.94248-1-bugs@stellman-greene.com>
In-Reply-To: <20261211142519.94248-1-bugs@stellman-greene.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 18 Dec 2026 09:51:49 +0100
X-Gm-Features: Aa3M54pZGOzXxi7pZyUlFtaS9Udc7Aoc8N1U7i49EpqQKc4AKwqK-VflVQaVYlQ
Message-ID: <CAJaqyWfSGLeL-8Ny=zk4SQeWdugjWSAt+jnCF0QTtLeLKQkghA@mail.gmail.com>
Subject: Re: [PATCH] vhost: log all IOTLB segments of used-ring writes
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:25=E2=80=AFPM Andrew Stellman
<bugs@stellman-greene.com> wrote:
>
> From: Andrew Stellman <astellman@stellman-greene.com>
>
> With a device IOTLB, log_used() stores the segment count from
> translate_desc() in ret and then reuses ret for each log_write_hva()
> result. The first successful call sets ret to 0 and ends the loop, so
> when dirty logging is on and a used-ring write spans more than one
> device-IOTLB mapping, only the first segment is marked in the dirty log.
>
> Keep the segment count in a separate variable.
>
> The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
> Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.
>
> Fixes: cc5e71075947 ("vhost: log dirty page correctly")

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on mainline b3b75d4f18c4 (after 7.4-rc6) in arm64 QEMU with
> KASAN: with dirty logging on and a used-ring write split across two
> IOTLB mappings, the second page was written but its dirty bit stayed
> clear before the change and was set after it.
>
> A reproducer is available on request.
>

Can it be added to the vhost tests?

>  drivers/vhost/vhost.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index 241a2e2a6e24..2fa4e8a46a41 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *=
vq, u64 hva, u64 len)
>  static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len=
)
>  {
>         struct iovec *iov =3D vq->log_iov;
> -       int i, ret;
> +       int i, n, ret;
>
>         if (!vq->iotlb)
>                 return log_write(vq->log_base, vq->log_addr + used_offset=
, len);
>
> -       ret =3D translate_desc(vq, (uintptr_t)vq->used + used_offset,
> -                            len, iov, 64, VHOST_ACCESS_WO);
> -       if (ret < 0)
> -               return ret;
> +       n =3D translate_desc(vq, (uintptr_t)vq->used + used_offset,
> +                          len, iov, 64, VHOST_ACCESS_WO);
> +       if (n < 0)
> +               return n;
>
> -       for (i =3D 0; i < ret; i++) {
> +       for (i =3D 0; i < n; i++) {
>                 ret =3D log_write_hva(vq, (uintptr_t)iov[i].iov_base,
>                                     iov[i].iov_len);
>                 if (ret)
> --
> 2.53.0
>
>
