Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768771;
	b=pkK3UVRR3/dkcFfgiNdlf0Qk0M0WEN5qPuD9koJweGOBytHuw5bWrTZjjd25pZQDxmZ6
	 Vq5vI6m+A0bBZSR1Lo/4CUfk02Tu00COdB3vK4+gcuQz8xZXUTXN9Ggk5GECNBoj1eabh
	 NmGM6Fn8HQdinb0mErwjT8SCHLznmBKEmH2FUjZeHAE8mCW/rReq8Qh5TDI/J11pi+jIK
	 NUxObaIV0BBcnytEYsmdjqheF3vGElBbz9I0OvvNVw9IUHmbAsSmbIlJKib0CeuaXEVTc
	 fANY0hB+i4cSdKIkCia5ZVSlETaHxMN1hhFb8lwMBzHRuMtUs5LSphbUiAhxj7JeI1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NSqVwvPh7bJxDgENvjFcO9KEDd2gF/GHUyEKbB1yfwQ=;
	b=gt6aGMkMqkUvd3xSRdd74X5sK64aLcz0E0wGNz6PijlLiYQsAnlmCf5cb/CLA3jNi4CA
	 uQbBbxDlVVfePcqoSobRaTjcWlMh5y+lccwaEka3+u3LJpOc0ixLmiyRoz3SLgXpvVpV7
	 Kn6P2YoVodcPRoHYTn0VFah2UU1YNuVFGDIgcW51G2//9Ra55ZWhLRs4AH3brry3Aw/bX
	 Os5nuiK7AhtnOTmJuKJEu/8o/mn89KG1cmMdyzHgWQdJxtsIt+by0ySw8LLtZlMFGewW3
	 E5WjZHQgsSQIJGUvhFT/Invg6dpj8eNHV6EQ5jEGbFBpruKO1OooAAib4fEOAw4tj5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DdIyZV3O;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59631606A330
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 22:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59631606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DdIyZV3O
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so306809eec.1
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 14:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796768770; x=1797373570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSqVwvPh7bJxDgENvjFcO9KEDd2gF/GHUyEKbB1yfwQ=;
        b=DdIyZV3OEwPQ8tFROb5sfyagPN2VCCc11BMA+Yxnj3LMiStOiTs/RBlAGxj2rAvHgE
         OkHNRnmKFx/ceACzzhPlXGi/cZj4r7ZjwvTc30fxXU6beSRFRV2GzDnJZP6Svd/N8vW/
         P95I6kNF3wOttV/6MzSxNFc43LMvBHF8LSZt1t4unifhME6jyigvl95J0fs+HuWUMNbA
         ke3rUp/uLnmC70mxqZeab85W7DENGG9hU/b/WT6nICC7FZsj2dSmRQzHnd7LL7ybfPPS
         rAfVHdXO194MJhX0WSfGJi6ElacrWqUEv5nxRyh6C3VXjT/W+9rxZlhtYHSmDkbLUtiN
         5h0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768770; x=1797373570;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NSqVwvPh7bJxDgENvjFcO9KEDd2gF/GHUyEKbB1yfwQ=;
        b=aq8Bk0A4PW1fI22V1nDsTUsbTMsNXbAqEKVobfOh5gvu8s/NmBeOoCCN9kCS887fVD
         1DZ7/BjKj1XEUrWBJL/69BojWSvCZLg+1zPZpN6oBpG+WEEc2z1Ag8xsrtOfEAezkqC+
         Vot/9oQinYFsPghK0hBlu7aSELOJhHq1w45czcqJg40PRzhA2iSCb+Tcinq1dfP6Z3pV
         5OoLIEueXPfV4tpz9lEeyYTJND/scmF1QwPTH30bDt3o7puOHmVAxAcShcbMBUqGFFju
         tKVp/C5oerjpN5D34dO4WhCKSSm2O0KnnCozX3JwMcaA9oQR+R8+eRPsH6nxFLDD8zjB
         18rg==
X-Gm-Message-State: AB4q+uEVHZVgJiIAN738717W1BrbaR24PrqQBia1QQihUKx8vO/GpCTL
	tDWJKe5lc2tZF5nsKbzWI87wvZ6IrvpnE67t/hAH0x5gGVbmZy0Vaf5WtPr5MRhavXE=
X-Gm-Gg: AZFdTZd//AngWUGahUy+SshQQMAXs69jHJzlJR+7fun2uUMdPP9+ApHEtccFNJZQWl0
	9OHb0m/VDtXN+9C5HxZX+Kn7mrdfA7KX1lF3oAov6oikhtN99U07KAIdV14HUPNJt9e/lh6gq5F
	Nxjo6pYOQUmmZFu6ipXFaJXsNB6KfVH/dOZB9jdtxexfv8cPEiC/f+J0bLSv3cuu2rloEeTeysD
	odv/l93toQpARCoao3iCjsih1HCyI8DSN5brH6cu7I3dPf1abYUm8kXgqtZiVHx1CD2kyu5lxCI
	pAVoUNhrULVWw86xxDAnPmw8upoVLHimIp6DvC5FoQz4aPkSRD8q9n+JKPzcrcJZmiMmKHi7yGn
	N6a656RCYHDxZkonBSEfFei9Wrr9AZH5ta5AFzgKDlMfmk2EZCcWMJ+azuaBBjw9nmt7ftQlnyj
	af+ULx2TlghE+y6jZsRyOAkUqQqQXiuJ283X11m7h/Az8KyWEMpLBXLZEaFYCO5gqvI2racIPda
	RrICve/kZOgJPUu+C1KuAU+buTe9LGHzcqGkfpd+VBG1c+85EL61SnSnQypgZLauFa8R0uMz2hx
	sNwCifnloo/BNUYW/oFRt0cl0Gly1He1v9+b31Y47G0kaRTFG2/eJt4gOgs1Z/VrE5FEkYmhwwC
	sTbqDQl0isNXREMGQyo1GvZhfR5E4TaxZm29JeXF+8xpeuuJS
X-Received: by 2002:a05:7300:7315:b0:387:27c3:7fae with SMTP id 5a478bee46e88-389bc5c2742mr1012611eec.30.1796768770312;
        Tue, 08 Dec 2026 14:26:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm1122194eec.27.2026.12.08.14.26.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:26:09 -0800 (PST)
Message-ID: <3836909c-e1fa-4e30-a684-96d93acc4951@kernel.dk>
Date: Tue, 8 Dec 2026 15:26:09 -0700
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
Subject: Re: [PATCH 1/3] vhost-net: honor IOCB_NOWAIT for IOTLB message reads
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
 "Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
 <20261207-nowait-vhost-v1-1-229d49a6e670@kernel.dk>
 <sashiko-outbox-257514@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-257514@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does setting FMODE_NOWAIT unconditionally break non-blocking writes in
> vhost_net_chr_write_iter()?

Looks correct, poll side of that is an existing problem, not one
introduced by this patch. vhost_chr_poll() never flags EPOLLOUT,
so without FMODE_NOWAIT io_uring only attempts the write once poll says
it's writeable. As any poll user would... On a current kernel, any such
write of an iotlb message to vhost-net or vhost-sock would never
complete.

Will add a prep patch that  has vhost_chr_poll() always report EPOLLOUT,
as a write never waits for a condition. That fixes the above on its own,
and is a standalone fix.

Then pass the nonblocking status for writes and reads.

-- 
Jens Axboe
