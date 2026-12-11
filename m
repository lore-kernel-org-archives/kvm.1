Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011787;
	b=iywpLvxmDtr8RHnBfl2emCeHm53XqUNjyWtjHx09gP6ua/70KWaVdLeSzxbr9rA34mm5
	 Qxo58Ybqo3/IdOvrBrQjwCAWDP8FDCpVr1W57DJ0CRqAd5Gde/K9tWg9kBGDOylW1K2lv
	 q0UwrB6IgMcPOCeV7zCbhtR1X1XhiiOLPwUpQRMuHkvxE1Fq4JJd5hPlquJzzp7tmVL6B
	 y0/X/fy7j1dfVcYY0F3ow35LGdWcyhmX8ngmvucXMN78ItW+wm5p5cKqI8ispHY3VnR/N
	 /6D5bYL9lsccEtGg1E0GGhoevNFL5D/Elmv5T8reHkIyzADxiXVgoDReDvTDJ9P9zSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=;
	b=zQDKLwOR6O2rBhs76koTH9aU3yi0D4XYZdn4dUSh2c7OekzJ0OWVzHUen2zI8hAQO7VB
	 zyOcP0wYZ7CpJcqNZrIHofk+sBOZ/+DMf2hzZJ9HrRJVmf2AOUVOFvU3Q5I7QnhH6giap
	 xVzIGo530bPUIWmjIfJioNZf04ucaWa1FtV0cvwE+KPQg5er4qRmcaWRvVn/nW24IgTGA
	 tJVEq8E01sAaSo4hUEPIdbXrucMu/PTSZXTVNpax0SotVUQu1OK7G93pHFTwS084Ewt8O
	 KU7zV5rllHbWWOXYVrBtcdxESRs98F8Wn3xLkeVABnQZHMdcerq8NWiK9Ftk/6c5LmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Bjd/1y07";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mym2OzeT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67135606A334
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67135606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bjd/1y07;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mym2OzeT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBHXCpo3190426
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:56:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=; b=Bjd/1y07oG/o/yfR
	o0d8vnAkNrbgSR8EZtkigHtYqkweKBoPz+skqJG/zbZK8wbuy21XTN+MG8GGP017
	Ka0PgDFxo1Md1KC9juqpdG2DtAS4lQ5VgYCfOHHfSuFqE3eCPTtiwADUOxrKx7QB
	RH1kLK3bI45nLsu6df+Ud4q4n9cDLNVGvhsOzzNqU6T0wOIo87Ri7X9wni+GruhM
	owr9I/vqunwt8Ooohxc1zdI4xKkHW2LmjuEKLd69hPLcqWBTcY0olO5cdE5bi0CV
	/QVz+6rS2cosSwHqnn37gLhu3AwhfV8bvLZINu5wiLlk1Q9yy8TmjrT+4jQ/NEe1
	55596Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgnp4r2ss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:56:24 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so690988a12.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 09:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011784; x=1797616584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=;
        b=Mym2OzeT5+nsvogyud7OAkIcT1yJM6Mx1duy1hxfymDuTYrdb6vZZhMo4y6CXZD1fP
         qS/SHOPodNU2EGcd1DCa2a/5yhBApSYMIX3fozge/Hl/7aioYSfU1dz0G4InvmbleEak
         YuM/rtVqP07dZlRuDMLc4fu6v0AplzPA2Hnr1PZ0unEqeCWgafZy9XsTkFmTN/USpZ7X
         S/YgNKGIHofkKczNbKLxVsuhmvHA7aY9O/RjqU8S07EC2bx7dxYfnZ1fF79UtM4g89eV
         4khN++W4+obTIe94qz+SnziX+lYhgQwI2b1k5R/2Pkk7hQ1b+Lg9DSGXZscu3StrHUfk
         COXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011784; x=1797616584;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=;
        b=tFoQ4WLdttDgmbUdqsps/H0EtG1ZV2v7vyqF96IqEpzpAs277x5od00oLsiLqfu5JC
         PKoy6zK0kX6p1oSVhDIqSQFoLx+Q2ytsoxvpgQYFoMI8EVNLBKGgnHeGajUlndEdTIlm
         fts2AKbzSgiNaP3TZjDnSKvN+Hlbm/XbSnOplTvJVWh0DnMxqFCwLIfVVtHsw0EJGQXB
         prMpQ+m8TzvQuMouBd4IOmBJK4U/4EzMz5m36JQ99ykeEGB04Qsf4/bODbdfmIZz0pBT
         XpmekpWV4JiuRvDtSZX8Fa0eJcUFG0GlXiBcNXFtXYQVDWUvV5Ka8Xu1N2zapbPnPBfN
         nzLg==
X-Forwarded-Encrypted: i=1; AL+hErEvvlNgjlwfwQALIzzD3hMYpH+48ML0OOhNqdOAvsV0VTn391kaciptorUPKBAJY0Di42U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YDIvHSZ/RCs0KBE4ekgGP7vZ6c3OqRU8uiImWgNJbcLuzvzeh
	+8sBJj0FXRgDiF+IW88TEWO9OANPKXu1UoGh4gmOzH1rNk3MxjSxVATwuKNQIaOqU3bq1KyWldH
	IK4/MA3sLT3qlma21d07CGm+igyNHks2ey5hGhlKBqF6D8UJvQJ6/nIo=
X-Gm-Gg: AZFdTZeuFCmTghPM0PJg1yeyDVAZP9EOLsl1uQN9sp06fDFxCnjvNdmoiFoyeBHfa3N
	Yu+TIIZUdRrDo30ff+b9NUxX/hHbNgV2lZZDzCxrQL8PfBa5ziNst+mNebp8m9Rn0TJPmsBnGyH
	WJbs0j0soEmpP0qJqjb+4XNbWXZKIMgvGJpX/VjfpMECDJjVgBy+QAb0ine18BkWzv0HtZ2E9yx
	d55pTRDE6HRzI43MrwJQcIDeDS/LvmREwDhaa7BP4XvxEQmXyn8XlwztBsmgvcg1pmSLUrv3ReH
	pU9+oK3OMzvkHBs18azTWA95V+r9SC7mbgrDftj3h5oPbzDkZtFTC6mBfgLnfCnhl5s2w2FaFtj
	Q8GYsyjGgLdhxIPjRQMcCWHXlJvV0TlgIsb3St93Njcm76S0ZbvdiIxTCZG5WbCVFLCT0ATOq4Q
	==
X-Received: by 2002:a05:6a20:7348:b0:3e2:57b7:4d7e with SMTP id adf61e73a8af0-41f2ed7cdd5mr3415877637.10.1797011783618;
        Fri, 11 Dec 2026 09:56:23 -0800 (PST)
X-Received: by 2002:a05:6a20:7348:b0:3e2:57b7:4d7e with SMTP id adf61e73a8af0-41f2ed7cdd5mr3415843637.10.1797011783161;
        Fri, 11 Dec 2026 09:56:23 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c861c8sm1977782a12.18.2026.12.11.09.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:56:22 -0800 (PST)
Date: Fri, 11 Dec 2026 09:56:18 -0800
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
Subject: Re: [PATCH v10 15/18] iommufd/viommu: Allow PCI TSM backends to
 provide vIOMMU operations
Message-ID: <20261211095618.00004c54@oss.qualcomm.com>
In-Reply-To: <20261125081121.379481-16-aneesh.kumar@kernel.org>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
	<20261125081121.379481-16-aneesh.kumar@kernel.org>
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
X-Proofpoint-GUID: j8epRIeOxonOSOfv8rEHIFg4zpKWMN74
X-Authority-Analysis: v=2.4 cv=borZl0ai c=1 sm=1 tr=0 ts=6b1c3948 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=9jRdOu3wAAAA:8 a=QyXUC8HyAAAA:8 a=tA7aZXjiAAAA:8
 a=7CQSdrXTAAAA:8 a=1XWaLZrsAAAA:8 a=zd2uoN0lAAAA:8 a=n0ght_q2_fD7uda0F_AA:9
 a=CjuIK1q_8ugA:10 a=x9snwWr2DeNwDh03kgHS:22 a=ZE6KLimJVUuLrTuGpvhn:22
 a=kIIFJ0VLUOy1gFZzwZHL:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MSBTYWx0ZWRfXyUn1EvrIlql6
 1LrYTrBouoS5BxWs+yFPRLnToup76tnNxFvssEmxLxBsVm1lpG3aCRPq8W5WIwf9cRemIeaiECy
 4axz0TvKvlTQQGWXXhhxcQznt2no0p4=
X-Proofpoint-ORIG-GUID: j8epRIeOxonOSOfv8rEHIFg4zpKWMN74
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MSBTYWx0ZWRfX75Eu5gY5KIug
 KLMjNr3BH4i1M5eIXjCLmR51Y89QwNZnRYzgHVWqQWUAwanT4bOhcM6FJsrYrtMNiejAwjFSyCw
 zM3R/NFAcW28GOBsd+JfAOomd2LekkVUSHccV3YmwEuYUO1SLbwTu7T/naQ7ajHDJm6euBtezS5
 TA95Tongpa+o2Rk2n58JaIKchu2AVty6JEa7acTTtHuBAvgr836LAUAbAtlMfgg6FA2Qhq3MSKU
 k3i/adZ4ruQSNfRR9owSlS2A0m9EpNonqQwLS4XdjnLV7fLndVi/jeVdzeQs4FpKbLPM0j+uPJo
 xDSJKf7KR6x+LKNXNkBVEMkbZ67p1hqNrBKawwR4v7oHd6U1RYxKeNtoLqvY5r4F4Tzdg+AexR/
 pgTq8HMcnRZQjF1QWs5hOjsMO9jPqXWR10XwrJx/+FX9zrBsZDo2uAlgzvCVJ9PP/496rtNqzJH
 0beMq7US5Xm0wdqHZOg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110071

On Wed, 25 Nov 2026 13:41:18 +0530
"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org> wrote:

> Allow VIOMMU_ALLOC to use the TSM lookup helpers and query its vIOMMU
> operations before falling back to the physical IOMMU driver.
> 
> Add the PCI TSM viommu_get_ops callback and tsm_viommu_get_ops() helper
> to query operations for a requested vIOMMU type.
> 
> Add a TSM backing tag and store iommu_dev and tsm_dev in a union.
> 
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Kevin Tian <kevin.tian@intel.com>
> Cc: Joerg Roedel <joro@8bytes.org>
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Alexey Kardashevskiy <aik@amd.com>
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: Xu Yilun <yilun.xu@linux.intel.com>
> Cc: iommu@lists.linux.dev
> Cc: linux-pci@vger.kernel.org
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>  drivers/iommu/iommufd/viommu.c | 60 +++++++++++++++++++++++++---------
>  drivers/virt/coco/tsm-core.c   | 11 +++++++
>  include/linux/iommufd.h        |  8 ++++-
>  include/linux/pci-tsm.h        | 11 +++++++
>  include/linux/tsm.h            | 11 +++++++
>  5 files changed, 84 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
> index dab499d24c45..909ef86f39a9 100644
> --- a/drivers/iommu/iommufd/viommu.c
> +++ b/drivers/iommu/iommufd/viommu.c
> @@ -15,6 +15,10 @@ void iommufd_viommu_destroy(struct iommufd_object *obj)
>  
>  	if (viommu->ops && viommu->ops->destroy)
>  		viommu->ops->destroy(viommu);
> +
> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_TSM)
> +		tsm_put_device(viommu->tsm_dev);
> +
>  	refcount_dec(&viommu->hwpt->common.obj.users);
>  	if (viommu->kvm_file)
>  		fput(viommu->kvm_file);
> @@ -32,7 +36,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>  	struct iommufd_hwpt_paging *hwpt_paging;
>  	struct iommufd_viommu *viommu;
>  	struct iommufd_device *idev;
> -	struct iommu_device *iommu_dev;
> +	struct iommu_device *iommu_dev = NULL;
>  	const struct iommufd_viommu_ops *ops;
>  	size_t viommu_size;
>  	int rc;
> @@ -44,20 +48,38 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>  	if (IS_ERR(idev))
>  		return PTR_ERR(idev);
>  
> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
> -	if (!iommu_dev) {
> -		rc = -EOPNOTSUPP;
> +	struct tsm_dev *tsm_dev __free(tsm_put_device) = tsm_get_device(idev->dev);
> +	if (IS_ERR(tsm_dev)) {
> +		rc = PTR_ERR(tsm_dev);
>  		goto out_put_idev;
>  	}
> -	if (!iommu_dev->ops->get_viommu_ops) {
> -		rc = -EOPNOTSUPP;
> +
> +	if (tsm_dev)
> +		ops = tsm_viommu_get_ops(tsm_dev, idev->dev, cmd->type);
> +	else
> +		ops = NULL;
> +
> +	if (IS_ERR(ops)) {

I haven't checked if this changes in later patches but if not, shift
this in to the if (tsm_ev) branch, and the else becomes the if (!ops)
path below.  Simpler code flow I think.

> +		rc = PTR_ERR(ops);
>  		goto out_put_idev;
>  	}
> -	ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +
>  	if (!ops) {
> -		rc = -EOPNOTSUPP;
> -		goto out_put_idev;
> +		tsm_put_device(no_free_ptr(tsm_dev));
> +
> +		iommu_dev = iommufd_device_get_iommu_dev(idev);
> +		if (!iommu_dev || !iommu_dev->ops->get_viommu_ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
> +
> +		ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +		if (!ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
>  	}
> +


