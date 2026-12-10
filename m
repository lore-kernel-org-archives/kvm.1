Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941956;
	b=4KWfKPI/xemgRtIBtlj6XR97qNCV7btNURJMBgTskQEn012fjOFCkv6vzHk3pSwY9Eu9
	 h/a0DHgkwn4IL8IHFrpEfa5FBLeKQi9uJQ9LU/M/3PupEc9wg9VruAjFaQ8tML6V7jGUN
	 F8exZo3X4y0jkCfvoV1YdUClIHPoW+9Eo4Yziv/4UTBzChcebL+znDk40YoOq+u8Ht79K
	 rFU0MjMoccb4DU6/z5qBIU3uNgmDXsj/haovQLCKYdfmSMZO3w5zXzuabMPydW7DHJkLl
	 PpDE9lddV4gX5favfklYyM/d65rz0z+BczPHN7VeX+Q6Np3wosMG0GRbGi1aZi+ljhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941956;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a0rANxrKmzSMj+f2jfCA91bWLypHDpqPyUKreGj+MAs=;
	b=L5rx9rV4nIslZt8ysO+oKJbovI3ov4gKM6/cY+8BHwbJ+aPnAT1ne1Lqu1SVVJNEoHdk
	 VmabmFpD1/qXaZn0+H4QMmr/z0vF5bG4aGxnEXc6d2SJcsBVaEww3We2O8+QNF4Mzv6X7
	 rOZ1nTrcbdd9ZplYJu0hZxxTWa1t3uad5xylyzL2c8a6NmNgt0nlhmbiJQmIAqK9NaeEE
	 Y5HdmgSvSQTFm2ql9N0Utb6MwCYOoAcggh9veAiNZnaFUa7sJiIQadILnzSe23nDiOOGl
	 TB0lumMTm0UIXiFWkebvwof3VOCNYqnOm+kGbJpLxwqaDLnC/noKbTg9w3VKj2QgRWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=jIsEIVi5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sUDvPdJ2;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33278606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 22:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33278606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=jIsEIVi5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sUDvPdJ2
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 36CF81400247
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 17:32:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Thu, 10 Dec 2026 17:32:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796941953;
	 x=1797028353; bh=a0rANxrKmzSMj+f2jfCA91bWLypHDpqPyUKreGj+MAs=; b=
	jIsEIVi5Kj5G1jXX+WFXFkOAlWXWuuwgOcmzQdrXetJOdmOIVB9W+CSRSI7YEAoH
	9XMS5W0Gq0nnp1IPeIYp/+5d8xtq5TXfcaZifbqL2uScrFZMcC8mzuyZdSIAgcKO
	H3OOjVhdppfI4G9lItdKhFAZ6ZODsa2kyd5JidbPPXGCBuuELWphBfDzFnFP4hmK
	ED2dHHX1yz4JfMeYrhzfgYyDFjvIuYto8uGxZTg1qb2Fv54xIMqt9M7ht07Txz+h
	jhsF5f3wHyvJWUZ1MwARUyVm1ud4bK03v6YoATDGNwME1AHKG8xGGsu4z+hzb+Gz
	me3w2OKABW0WsBiWs2yVdw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796941953; x=
	1797028353; bh=a0rANxrKmzSMj+f2jfCA91bWLypHDpqPyUKreGj+MAs=; b=s
	UDvPdJ22zIZA3wZqb4GrS4V9XewuuPwAGl90v478VppdTLro8+B3R94cj6AV1txF
	PkkNznon9Eh2uZ/AVzI9muqg8wV+S70jJThhk3P5mmMjanoftT023tK+Aa22+MgN
	bpdmqbHBGsrn1jNeauFCPl9agg1FoJ/u4G7dsVxBVa0Cu3yl1sEDnW3VT9SNTG7E
	UvVXeWDUb2+zhB7J9MZ6b3BQ8GZ1JxTQEF7WAx+QYTob2CKO9Awe05eZoJlCIEn+
	ff6LzmYALXxXEDqjJf835lTmB459uRYccXex49wTZfZVZfho3phdeaIZNaKI0+64
	UhOCzBQcs0YRSOwlmT25g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796941953; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Dl4kOREm5gwSrh6zhcVuV3rXR0xRSXHNDfQ87yZP4e341hm
	WgTzH83G/KfUW64yXnlyNQ5jd672bJP3Vx7IYZbobnbKwKhiaUA9sTQBId+Ut8dO
	FT/TO/OKt3Ois0f1zh0w0dllRQrqcVncSE+kvBCIjbxYjjQZfnqYHvG2PucMo4j9
	9H0gZ3OymlqL6ncZ1r7gjMeLmQqAUWQz6W26rqwsVmewxldvB4Mx5ZF+hmpqon9+
	8G/rVAqRX51+DeH9CNd1ykkYB0AYvdUuQ9uKtcELZ5HLbLdZrYQLeFvZWaLTp7Jg
	z2+OBiE/ZmzCZSLfAOVbQfwm00hIfMjxOsqJgkw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/baAVR2xq4G4iE6ZqFW4ZYI7XJW/GfXYE7579pBJkL4=:N58ktvPVATMovosBX39AYzMnPSVvCXcVxqFChWLXrXo=;
X-ME-Sender: <xms:gSgba6vw_qUZJIlFvJQvS5V2VJqBxJK7pEmyWxrL2lmBrSY7YaU9Tw>
    <xme:gSgba-gV029fMeDP6vrI4nGek_ma8FhPVqo0lBSMgusWVimTWut9UkF9R1hGee6MY
    BQnCYl8G9p2SCWMpd6OV1vc95vrzMlTASFx4ggEEvtSH2DUJ7arqS8>
X-ME-Received: <xmr:gSgba7-B-zffPbZEwq6F5BzvNiVB0YD0mxmUsrY1arWu7i0-EeJ2FIScne12GQ>
X-ME-Proxy-Cause: dmFkZTExZQHRhYTweO6bC18hG1HvkHZ6txsdqhkbJs1mXQIQiypB4S6twbpB1KKrc6H/Us
    kXwBYqmaqwDvxvWR5ljTcBiiM5lnizLT5/V79XAj84JlP8hRxhKfxCGgzJkwKl4twHpq5U
    +zo9KdywlLd2BU4I2bALSZPHZOuBNG+B8oqTmvO4tv4PbI8cxk8SltnCERjIKMh/EhK5iJ
    Gr2XeEjKL+dK2rahhV++K5KRqZh1paPGL/AmgVglGttII/0dRfqgrzRQLFDKCQk/KblgJx
    8ow360SK1nYpBpJgkXnZ5r5LdUFYwAabMcXKtubpXXUx/6kHp1aslyj9a0ZVtDJXSne7q3
    iMTmP04Pe0zowlTP71/sNPfJwABspHv6RSK51amBV6pBFmpd5OsTP+2Hr2xnrbiEwhmA+D
    gU35M5Df9b81Ymfrnu5kf9D0I13IYu57lmjLJJwd6OhkSCXFniIGgEhSbbbDUvgBy/+XC0
    FpcNMO0FMqO/fTdnQePpDhHJkTY1C7J/itJTBRdHgdn62YdyWQ4u4IQNXbLbgjLzvYanUA
    cJa+oPtIbt6+pxdZNbYs8NTGqRnpuUiAW/aSOdwnaqgso1FkJki+7d0UtUq0UJ9eNPkUav
    exXT1vtQzxiIBEms45xttO/QNrpFbiSj15tjM7R+1CfF7/igXUAleoBArzkA
X-ME-Proxy: <xmx:gSgbaxv2pH-LlWob3tb-g2tR9u-nKWqyU0BYNCJClfjwwbaFU8FMUA>
    <xmx:gSgba_qZewF0A30vtQ563CwM1F6uHjlXoa7cJyH4Bn9ohO5tWwRUZw>
    <xmx:gSgba1opJ00BlP7oMprIEBNusds_b_Q67re8_8sLM4AfgCNQwGZHPw>
    <xmx:gSgba-bHjrb3naqAciR5E4JTiG0roKSn7YXYSymb7G55Cpapsu03TQ>
    <xmx:gSgbazAc_C5Fmb56ARPvBhG2gIXeghqbjCfaNJWcwIZay-SPRDXUXaEi>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 17:32:32 -0500 (EST)
Date: Thu, 10 Dec 2026 15:32:23 -0700
From: Alex Williamson <alex@shazbot.org>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: liulongfang@huawei.com, jgg@ziepe.ca, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, kvm@vger.kernel.org,
 alex@shazbot.org
Subject: Re: [PATCH] vfio/hisilicon: Fix migration file leak on stop_copy
 failure
Message-ID: <20261210153223.120afc1a@shazbot.org>
In-Reply-To: <20261207033742.3974208-1-haoxiang_li2024@163.com>
References: <20261207033742.3974208-1-haoxiang_li2024@163.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon,  7 Dec 2026 11:37:42 +0800
Haoxiang Li <haoxiang_li2024@163.com> wrote:

> When open is true in hisi_acc_vf_stop_copy(), a newly opened migration
> file is leaked if vf_qm_state_save() fails. Fix this by calling fput()
> on the error path.
> 
> Fixes: d9a871e4a143 ("hisi_acc_vfio_pci: Introduce support for PRE_COPY state transitions")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
>  drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> index c82c59246a3f..a2e5a59b4cdf 100644
> --- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> +++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> @@ -973,8 +973,11 @@ hisi_acc_vf_stop_copy(struct hisi_acc_vf_core_device *hisi_acc_vdev, bool open)
>  	}
>  
>  	ret = vf_qm_state_save(hisi_acc_vdev, migf);
> -	if (ret)
> +	if (ret) {
> +		if (open)
> +			fput(migf->filp);
>  		return ERR_PTR(ret);
> +	}
>  
>  	return open ? migf : NULL;
>  }

Applied to vfio next branch for v7.5.  Thanks,

Alex
