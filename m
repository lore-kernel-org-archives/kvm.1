Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716612;
	b=GnccUJ0Qjy7AP3gXvBAuJpoZMH02mzOjtrd68fX5bx/SYR4jVHhZWBSPKcgCicvMXQym
	 ccXZvvSPJz/AwENuc7SQeb8grZya4YS8XpgHRUvXZMlxrC8SCAYJLkVpiJ1Xtft1t/76M
	 gUahkGAzq4YNDRA/jPXsRpQ7riFhQUlGEZDEx0LD93+hfikMtxod0ThsaCLbjpdguKx7H
	 ooF6z2LsdcuEccgGPPjyll0uF5jT2sbwTPz7gcUSQ7JfiRil5Ay0FF0reRIX4EM6+zILO
	 tFYY3WJpC2f626jL9hUTf+L6Ynd5IWZFx6n42BqLs/h2QDfGon/MAhPFG3P5/FvFDXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716612;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Md1qzbcP5/eS5s8Tb/D1aeARt1LHbwqJzWnSbb7/+QI=;
	b=nSH75vfnS3Mw83nmwtCenFJ3VSoK+lQxqLaXBGOLXLErKMQYzUBGiuOSb3fYNUb7V4Nk
	 4TR5+qPU/N1H+kcnx1T4ItmfyaLRS+WOoiENL3TiEMvnf3nxsyd+BvAlF+YhiFfvhghEY
	 tf7jFjSYso1La3D5KTqa3UAnIOgcPN1+FM6/AdUlPNmot0XbJVYvlFvp63lnTJhoxtUCK
	 ah1E4DGl9BY/W2c41UWqi3hMjXk8wTfP6UaSeJnpkabZUGnSqjw2Ht1SMTbcFiizcFOpJ
	 +/kPKzfUtCl+rflUynjO0s6uHWy3L+a7scld6PSIK4yRy2lARgantUYKGUrWE3/GdwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="KO/3RE4s";
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5312606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 07:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5312606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=KO/3RE4s
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Md1qzbcP5/eS5s8Tb/D1aeARt1LHbwqJzWnSbb7/+QI=;
	b=KO/3RE4s3BynoZEbKKV2yxu0XCorSzumLAiBUWlxWtQ2FcYXdbCNfdhis9W+YtoOmpL/YZLJJ
	NC6JRjnl1qJ27GLXalMh4bX4RXimVyf3hvtDTN4hIcovpslCdga6yZK6YcPKLlzgb2otAGqOOZE
	pvy3ToMy3/sb3aKyIsOsv3g=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jkB8b1l71zKm86;
	Tue,  8 Dec 2026 15:55:11 +0800 (CST)
Received: from whupemk100014.china.huawei.com (unknown [7.152.184.20])
	by mail.maildlp.com (Postfix) with ESMTPS id EE8C44057A;
	Tue,  8 Dec 2026 15:56:39 +0800 (CST)
Received: from [10.67.121.110] (10.67.121.110) by
 whupemk100014.china.huawei.com (7.152.184.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 15:56:38 +0800
Subject: Re: [PATCH] vfio/hisilicon: Fix migration file leak on stop_copy
 failure
To: Haoxiang Li <haoxiang_li2024@163.com>, <jgg@ziepe.ca>,
	<yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
	<alex@shazbot.org>
CC: <kvm@vger.kernel.org>
References: <20261207033742.3974208-1-haoxiang_li2024@163.com>
From: liulongfang <liulongfang@huawei.com>
Message-ID: <2b26b764-6d5c-b5e4-96b1-9f21324e9365@huawei.com>
Date: Tue, 8 Dec 2026 15:56:38 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:60.0) Gecko/20100101
 Thunderbird/60.8.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261207033742.3974208-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset="gbk"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100014.china.huawei.com (7.152.184.20)

On 2026/12/7 11:37, Haoxiang Li Wrote:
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

Reviewed-by: Longfang Liu <liulongfang@huawei.com>

Thanks.
Longfang.


>  	return open ? migf : NULL;
>  }
> 
