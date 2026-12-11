Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000457;
	b=18n3S4P+sBtd7CaXe7QUd4Li6+DKbmuv/cvO312HCkjSFAG63zOATzHPS5X6Gvglrfbu
	 +CVoD9IZGxx2XinSJTLa62BL0XADSMIWl7irkJkZ9ePC7hUQ1RyqgEsQOe0b9LWL6vqQO
	 E2BVf+Xvqr/7+gbyEp5ZZE0ktEODiFvtM/ZWKBanxgLexfjDRQUZTyZPOjLvoYNKNWLO0
	 YQPqb8t3bbX/coeqPBtNOlX/9mzJR5fdb3xAS/WNewNeZJ93c4LBMM3BviEltEXEqathC
	 xa5tvPrsEl2vuxyVkg/LeWs5ddQjegGE12PEZChzpsnpj28X8+y4RbLznD4k6aT5XXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000457;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jrQ0GYF+yZheauWTgf+rDOCKpg2Sl/AIYR3pKg9aurc=;
	b=arwab2T1qs0QN78Y+oqYSNDhRXT19XoaW956fv0Qp7wb8mW5eVFAFuGYjLi8RL7niFzR
	 k37gjIgTSjsaxibJHY4rTknraJpcr0Jr5fvknnZ5OLuz+gmYd8ZBVW+ojEVLSm0kplctV
	 uIw0R0tPUdKjZequuqAiGCo+HdcLlfu732E1MIR2G+4MWg5TEvW342hbRXgiv2xZmZI9H
	 +ivfmZWXn12CUWtDvaOfuqu+vyAtYHxdF9+I6b45AfTlKNSlRry41YvmfIGSRn+lU2kbo
	 vP9ktIN7RXILab5pXqcII4lRIvzAuvK4nbkTSccwLQ+9hEB1MWIpg9xCw+aR4wq/ZPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=U0YwQk+w;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cWjYuL6x;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754C1606A31A
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 14:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=U0YwQk+w;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cWjYuL6x
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 7669AEC045B
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 09:47:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 09:47:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797000455;
	 x=1797086855; bh=jrQ0GYF+yZheauWTgf+rDOCKpg2Sl/AIYR3pKg9aurc=; b=
	U0YwQk+w2QiA8ToMKYPKQXuCT2Ad2RPsnSstrgEPwuwLRE8W7E7Gk0IoaU/5L5lU
	1TFa+JaGBGyBY0vJbQAYGuuGfKvxHzNY4Rg4BEeeh2x8rMKOJCsD6+T6cN56p78I
	SYeCMz5XK7ZLLRlWMyLiv11K/CEYti+feIngWqI1Ym1y6RR9wzIVFU+bV4VPBmO+
	JFG1VoaRDMkoaZPIvRrKfAmdgqEOdhVIrpmb/PAZ0iDqT+R1Lut8nXxHYgV+P5Hu
	yT0xbNbt6qyg0rNBQKuuo6OAuZiKTz04f2HG5reEOQL1rQeWj/BI2BVLFoUiJff4
	TxYh4SUeIVMYT2lJy9PjZA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797000455; x=
	1797086855; bh=jrQ0GYF+yZheauWTgf+rDOCKpg2Sl/AIYR3pKg9aurc=; b=c
	WjYuL6xKACrNHYnnBLWCYMk5fc0D5e/NjJcAsYgr/MxFy8MY0yLzxTOfrmfHS8pv
	vv208WBmGy9ZWVDDPHCMoiDx8xKGgXndt9hBb+7IymY5TYB1Z5C9CCZQ9FVbjEl8
	ygtZ49lM0MTYBix/BT32QS4zXoQ9Ljz8WsWtR4mq/S0AX3Jtr1e8016hY3kNXu8a
	dFFGqaTKFPpIYx5bs2/QFMvt4gqhbj/ND2p2mrHsd1bm81nFXN7ur6giyR4b3wY0
	51/2DymGxeGHqToR/2s4GtyA36Enhl9nIpaYHV1UGy2Z9xy7CMl0zKn8H7SrZu16
	nZ932Die2ek4cKbi1ngUw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797000455; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:GZsMyXpxhMjLK5nFs8Hdxo9FxA90+KvqdhxwJ++kCN8zfy4
	H9NQEL5Ynrx2ARc8zZMd5texQVi9+09YV0+A1f7rZc0UKS1iEfagBaATpRsepK8j
	ENh2mrIG5K52v1AJbWSCspy5j49NMOGuUTDblI1/2yjE1NL80AmNRD9bZmmKRfym
	PMAeeQK6cKr/Zw6Gswu/MVd31ADHutsrQCpbxPq3B12mpbN+qguJDh3KIsabNCPX
	Wn4xDFeDyb3v2jgpqNPw5m3Xcmp50aaw5kICMzUTDa9Z77Q5u9Ln2o+3Qd8jPXnT
	zdi1qx5KR4EbwSpqS0lDqkPhAvMsFPKOQJ+qY8A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vdIAFdlqVuA+hpBzCcPMjX/7oNITEZgf3aL41C0V5SU=:93rv2XhOWJxb6xG6FhePVfz8k8ylJqEFhEty7J1TXjM=;
X-ME-Sender: <xms:Bw0ca_mV-RTqKpW5Vxh9ZkK3g5gzhGnA2fQbp2cliSp9sX-OgV_L1g>
    <xme:Bw0cax6M9-j9cpsg2joD4Pqa_umSMScJNw0uMipcXrQh5HUbZUGzWzWghKU0WSn7J
    GUpwQNmLl1tJbWQZrlpyilDYlrm2bYdeBsm6Gtl0nND3S9jhp_TOuA>
X-ME-Received: <xmr:Bw0ca71aflwi39ohE9tMdYME_539ShsXKSC-ii2MxX6YIlE-Iyl1A5KF-hTuRQ>
X-ME-Proxy-Cause: dmFkZTE6N0ReLX8JcETYrOfFb+A/lDok1c9tasupwaxz+5xcD/z1ZfEtDL1fj220+Mh6h4
    iHK8lINr64UbiYYm4DOusvj4+Y6YALKiJt7TBH4uw5Gd06vvLIK7OC2XDNom35lEvDLOkQ
    Ur+CipWFfayx92+wpIiEZgocAsqCmYnlyllf5BKO2Q43/fg+WBEqGNgYEBkEDOy6ExA9c2
    uOWksURXFm07ACpNpggt0XGfV6n6Kw43FtxyIzHm/qFIm+Frqv9QriXRGlBS5ptnEBaIVu
    wGiDKdO3CdLTEw3f2l2eGzq9UycvskCRvNIbHQduiOqf5zulE2JQK1osP+YNQ0v2PrmXfJ
    J+49/5XGAJET2HbWhtwT0Him3bV9GkOQgFsIwrX7bwM08GcdDwhJv0ASk5oY80j8L7Cg7P
    +36OTUZp7wM2P6+p7Cwgr+u2bgkTY59tGYX6XMYFXaPgLkK1fufaxfAGOqlRE1mI0f7Ouc
    FFNX0cbEGzm7tQTiE0p4G5qlcZrW1FSoRxsv+YY+0isYhwHGYXZhobg39iZhU7hzAydAl5
    XNuX32fMfo3FviGglFQUGCv35gtV+CP0OtAEztzzNOyI/V0yijKqjDlaFFkEOwtzaHZvAo
    Iij8Gu9HpIga6MEcAdpxFlzh1aheVWKYb9J2eNTeHHGYGK5tATqd4sLGKA1w
X-ME-Proxy: <xmx:Bw0ca0GOd-hz2TxHVlaCU4PQ1MwlcCO3TAdUyRnd1OerFeJjIK1rUw>
    <xmx:Bw0cayiG4A47O33lIt5M5TXhH61Bi2gb_JkhrEbEk7_aiZWgN_-RVw>
    <xmx:Bw0ca_AMuUsgrvNSt_MhsWKVwKW2x-MRWUF5-EwVktSQFXiq3ZpKjg>
    <xmx:Bw0ca8RybQ8FKkX2YuCkpApX9uCTZISBFvlwEg5lBFbNHU8bBW9thg>
    <xmx:Bw0ca07z-tYctxK9guRa2V0n6B_VNRi_TVQqn9AZQJeOakqfoiOqSxqh>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 09:47:34 -0500 (EST)
Date: Fri, 11 Dec 2026 07:47:30 -0700
From: Alex Williamson <alex@shazbot.org>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>,
 Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian
 <kevin.tian@intel.com>, Leon Romanovsky <leon@kernel.org>,
 kvm@vger.kernel.org (open list:VFIO PCI DEVICE SPECIFIC DRIVERS),
 alex@shazbot.org
Subject: Re: [PATCH] vfio/mlx5: fix page list indexing in mlx5vf_add_pages()
 error path
Message-ID: <20261211074730.48c55b4b@shazbot.org>
In-Reply-To: <20261211135255.61351-2-fourier.thomas@gmail.com>
References: <20261211135255.61351-2-fourier.thomas@gmail.com>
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

On Fri, 11 Dec 2026 14:52:54 +0100
Thomas Fourier <fourier.thomas@gmail.com> wrote:

> mlx5vf_add_pages() takes a 'struct page ***page_list', but its error
> path frees the already allocated pages with '*page_list[i]', which is
> parsed as '*(page_list[i])'. For i >= 1 this indexes past the caller's
> single 'struct page **' variable (buf->page_list or recv_buf->page_list)
> and dereferences whatever follows it in the structure.
> 
> When alloc_pages_bulk() partially fills the array and a later call
> returns 0 (e.g. memcg limit hit with GFP_KERNEL_ACCOUNT), this leads to
> an invalid pointer dereference and __free_page() on a bogus page, while
> the really allocated pages are leaked.
> 
> Use '(*page_list)[i]' instead.
> 
> Fixes: 089803c40193 ("vfio/mlx5: Enable the DMA link API")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> ---
>  drivers/vfio/pci/mlx5/cmd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/vfio/pci/mlx5/cmd.c b/drivers/vfio/pci/mlx5/cmd.c
> index 04180035a7fe..8e8514f2660f 100644
> --- a/drivers/vfio/pci/mlx5/cmd.c
> +++ b/drivers/vfio/pci/mlx5/cmd.c
> @@ -518,7 +518,7 @@ static int mlx5vf_add_pages(struct page ***page_list, unsigned int npages)
>  
>  err:
>  	for (i = 0; i < done; i++)
> -		__free_page(*page_list[i]);
> +		__free_page((*page_list)[i]);
>  
>  	kvfree(*page_list);
>  	*page_list = NULL;

Someone beat you to it:

https://github.com/awilliam/linux-vfio/commit/f8ffcc01c29e525dbf89bff8b4120466a08f5ce6

Thanks,
Alex
