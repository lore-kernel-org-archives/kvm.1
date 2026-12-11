Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010414;
	b=o971PH7f2g47OhWZBjpEyb2/PmFojscZKKF8X/IOS6ePHWzBnpDnn6PpTwbBeX2HIAeg
	 iGw8DBfhBZDeaKY9uZU/oLNMs4XrPzkEF5vmXh083G1GjCmykapxboeibkIV1h/qOn8G/
	 N3o3Wr/yQu7uwsWPnwwXCtRzxzeuoJYlT2qlHxCdkLQz5MduWF5pa3HmUG1DlYO1B3eDu
	 LjyfZK4OTb02qfE3ILcgNjNDVvu2xHcdumqESshwe55IF8IShkUEc17Yz+GKs/wBEpGRH
	 DAPc3K7l8O+tOQ8LsJx9ZV/AxB4V5daCqt1p56UYWmLPEyNSo4Y61wvfSDzRAbnHjeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
	b=dtCdZ50CdxJuCWuJMvgvyGhESiWMmS+H2UQY5rGsWwCLS9FM4MpouxTlhJMMA4GcSPcD
	 P12h7WSvWH8Ata/sFB5lNMm4DUarY19q49QhayEbG68Ai7xkcgo6cw4FwyDJOMz9lcIOF
	 2qBfWejVQ+vU4kpRctwQXf6Ysl3pCgdvOrdL0I24vhPbAa2YkjSUd0eZQccgGJ1daSpSb
	 MqqUVPGx3R1U0/YoP030aJKkXNor2Lkuw0xvEikBPpsyHDsz/Kl6OxoLxhmt35nC0RMfk
	 vhwmNaagBx+kis1n76QQarp5h3FHs45QMucpS2ZGhkcH9BSmu8NB36WP4IWQ5sAOWNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqMriXwI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZpOC3gz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB875606A31D
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB875606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqMriXwI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZpOC3gz
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBHXBBq3190418
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:33:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=; b=fqMriXwILKsn5XBH
	yL06duT2MKdBPpkSsRXaj1oEqm7rb9sFFNuNWbe1VUS1U9th02s5Z0tOwIDu43M8
	XXpi4EGXwgJs7P4toobz6i0oODpZGA30fM2xbOQePf3zx7CvqdijvB2th3cGHdbn
	S2rrEQys7WQlbeOW8VhoiJJyArG0x8SS4ip3WfstvpC5MxNz6iEdH64B9C76uw7t
	mjX8KWnYcZikOrzHZ8GQ8U3BdbftUsNff6aTEP0QalfK33XvrciXCV6iT3smAUEV
	IC+becVLrzPY98cIPMiFmH3GdBaB8FpeIQCtKKWo/UUp3rVVHLGIdv/K0tsiL2t7
	RHO8Iw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgnp4r031-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:33:32 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f0e191so713895c88.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797010412; x=1797615212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
        b=BZpOC3gzqlLOO3lg9ke3IJWrWD4EDShWgPzetVfmidjoL2dNr9roERbN/5/P2oeuCQ
         B0l+/r4wyXkSbBieENOH+fb4Th4UVfCM/KAOo6hb5vRoYxc0w7E77+P1SyCnNTb62nCl
         +x4D8y11uoLiuVwnfMUeWqyXoE3QIeYvdos2yWHxN5CIipzDkZGwaP/qFbgyEoSoCCPO
         dZ36yNuCPgE+A9Ey11TeP3q3mNqWgE/vMldDc+nzC9l2TheDf2oQ96B6+7PGfRrh45qs
         m5OolBS1HDDWTOl4/PF93t/BIBWod3+gTGoAGbseOEHrhp7BljarYBGIbPOSfBG1iybF
         0o/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010412; x=1797615212;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
        b=M4YtyZl8VC5mbWkNHvnd2bW0X+fgeHAH9PYbJgc81veEFCrCK28Gz8hMHV76gbxYsB
         I1ZnI0jo9e0zvAf5APMDGZKV4xtiR8yO6vPgbeOdp+PxfN3bsMlTw2c2FJfKa0tMWkdd
         i+gDHHURljVP/xHIPQHOKYtc4SisoTALxlQ6CQk0Ra0ix6CcCeGTDWj1/t8IP49FJhg5
         1Td3XxIJb3t4Cuv38hiI6kRCLYnzOXJC3Un/51yeofLjo8i3BRA6m6pDkcfQE8U8hPsp
         pyuKx0fn6cA6PDuz+szs05EAHoNnX5M5MPnGsESuAB4WuX379OthW2+3ZvZh1HKEpax3
         I4uw==
X-Forwarded-Encrypted: i=1; AL+hErHm4deLORnJ/sJ3YNPRaWcOP+46Sj4d5yaKt72EyuP05iA++S+lEyTAFQI+llZNNpw0278=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YeVMQ+EW3iyodG7SeafwcnaCnmuWySlwVPMt+hhmwrfQY27Ed
	IUH6ZR2aOyn6mciU9/b6pjX8aOwtlymJzV2ExVaGmL7ahsRh45AMJoKcwnF7wqeeMtn6LEr70aI
	qTolsYXhiIe8AWWGwz2Nwxf0dRLkhVKg85dhRaL2gZymJWa0Sjhi3zek=
X-Gm-Gg: AZFdTZfdQPMw6WhiYND7CnRwK8xEVnPEsUJuFNyj7RSArJQgJtiOhHMnFBAXxmwRVT2
	FHQADhCa7Nwxe4xtDlk+bBVfQt4uhd/166ctnP051Z2FxaqbhS7exhXDdaAgXVke6p+y4MIYfIr
	vE7vCEoLq5VIfKyEQWBSWI4PTjm0WOaeF9Y7J3TLWXTUFnAA/I3p9IMxZXKumVO50q5F3II78ib
	Z7xYdD2VfI64+eDV+YzOdb5cK68xlJpSCB1XYduoHgP+13CxQwlekU8U7Us9+ruC5rGgi0UMik1
	acA4+thqOOiWM8akyLCNe17SaP1+VLm37S3IaIAR4mAh7V75+CTbAeZdpnWSB9sq0muSSG/m/IB
	xd2flTVsX+4nvR/ZqgioLYnmY2YQvOhlGPhCC2EBMntoVwenIY+/o7Nga0NTcXelgQGu2paM6Xg
	==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1b614e010e1mr2737197c88.27.1797010412092;
        Fri, 11 Dec 2026 09:33:32 -0800 (PST)
X-Received: by 2002:a05:701b:42c4:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1b614e010e1mr2737164c88.27.1797010411565;
        Fri, 11 Dec 2026 09:33:31 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm6839356c88.14.2026.12.11.09.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:33:31 -0800 (PST)
Date: Fri, 11 Dec 2026 09:33:27 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
        Alexey
 Kardashevskiy <aik@amd.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Catalin
 Marinas <catalin.marinas@arm.com>,
        Jacob Pan
 <jacob.pan@linux.microsoft.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Joerg
 Roedel <joro@8bytes.org>,
        Jonathan Cameron <jic23@kernel.org>,
        Jonathan
 Hunter <jonathanh@nvidia.com>,
        Kevin Tian <kevin.tian@intel.com>, Krishna
 Reddy <vdumpa@nvidia.com>,
        Lukas Wunner <lukas@wunner.de>, Nicolin Chen
 <nicolinc@nvidia.com>,
        Robin Murphy <robin.murphy@arm.com>,
        Samuel Ortiz
 <sameo@rivosinc.com>,
        Shameer Kolothum
 <shameerali.kolothum.thodi@huawei.com>,
        Steven Price
 <steven.price@arm.com>,
        Suravee Suthikulpanit
 <suravee.suthikulpanit@amd.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Thierry Reding <thierry.reding@kernel.org>,
        Vasant Hegde
 <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
        Xu Yilun
 <yilun.xu@linux.intel.com>,
        Ashish Kalra <ashish.kalra@amd.com>,
        Herbert Xu
 <herbert@gondor.apana.org.au>,
        Jonathan Cameron
 <jonathan.cameron@huawei.com>,
        Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
        patches@lists.linux.dev
Subject: Re: [PATCH v10 10/18] PCI/TSM: Add helpers to prevent disconnect
 while in use
Message-ID: <20261211093327.0000346f@oss.qualcomm.com>
In-Reply-To: <20261125081121.379481-11-aneesh.kumar@kernel.org>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
	<20261125081121.379481-11-aneesh.kumar@kernel.org>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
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
X-Proofpoint-GUID: hbwNRxHnWwOQomeOWYyzH37wShXMbbwH
X-Authority-Analysis: v=2.4 cv=borZl0ai c=1 sm=1 tr=0 ts=6b1c33ec cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=FjBJzdB_s8kSv88HrT0A:9 a=CjuIK1q_8ugA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX0Z6yn55xOOkc
 GcVKw9nVJ4z37sWIuaz9mj7HFz6znUSjJKAb5oyFG6/GS4StWUGuJtIq8agWN3m/iMYvTj6NMNR
 GnvEDJCJp2Nkw9esJuPQPIaeLZP+sUg=
X-Proofpoint-ORIG-GUID: hbwNRxHnWwOQomeOWYyzH37wShXMbbwH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfXw/DtrrgDRtRc
 4bTfVu+/eghQW9vQD8g+jjcebVR2mPuN5A543YnPanxyZvJ41j+GXyQJh9K9Ug3BFIYlm0Pw3sF
 I6qoUTMhiD/nND5S7fFJWJE4ldPGweiSW9zROUmZ7n/apAfARkrigb4AyYBMzIua8vqlfWp2GJd
 oE6oWa6//4PbmNHnWJu7ET6INLq4i1UX8JpW/DrCi2aN0uu5yZhtOAagg7FO3VSJyqlbIvgn6gU
 2UxNft/zkNCb7NxdrPcIluwtZJ6FTnEZgcxEHExp0btK1Qb2/NAd3mfRUvpBRelcn7wpBpLxyui
 R6+WkVbxe9vNFV/NpvqZb6KFs3mCGuD+Kj6uLnIxunyKEhtQYlbiuxOEbGJatg/PyrEWSZPZJYh
 wzyVU+l3f7fPha2KCjHYh2029hs51YIRGbVP113m7PHb2cIIdcFY+lkoGyN6mm3f9msQzg3IcRf
 iiS+W6fSCk/cTlACH/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110069


> diff --git a/drivers/pci/tsm.c b/drivers/pci/tsm.c
> index 1423c64dc9c8..73f16a9a78ef 100644
> --- a/drivers/pci/tsm.c
> +++ b/drivers/pci/tsm.c
> @@ -292,6 +292,51 @@ static int remove_fn(struct pci_dev *pdev, void *data)
>  	return 0;
>  }
>  
> +/**
> + * pci_tsm_context_get() - Prevent disconnect of a device's PF0 TSM connection
> + * @pdev: PCI function whose PF0 TSM connection must remain active
> + * @tsm_dev: TSM that must manage the device's connection
> + *
> + * Verify that @pdev is connected to @tsm_dev and increment the DSM user count.
> + * Each successful call requires a matching pci_tsm_context_put() for @pdev.
> + * The caller must prevent removal of @pdev until that put, for example by
> + * keeping the VFIO device open.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	guard(rwsem_read)(&pci_tsm_rwsem);
> +	if (!pdev->tsm || !is_link_tsm(pdev->tsm->tsm_dev))
> +		return -EOPNOTSUPP;
> +
> +	/* The device must be connected to the TSM requested by the caller. */
> +	if (pdev->tsm->tsm_dev != tsm_dev)
> +		return -EXDEV;
> +
> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	guard(mutex)(&pf0->lock);
> +	pf0->dsm_context_users++;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_get);
> +
> +void pci_tsm_context_put(struct pci_dev *pdev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	down_read(&pci_tsm_rwsem);

Trivial: Perhaps use guards in here.  Limited gain but at least
consistent with the get().

> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	mutex_lock(&pf0->lock);
> +	if (!WARN_ON(!pf0->dsm_context_users))
> +		pf0->dsm_context_users--;
> +	mutex_unlock(&pf0->lock);
> +	up_read(&pci_tsm_rwsem);
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_put);
