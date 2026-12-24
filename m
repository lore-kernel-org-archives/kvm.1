Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112928;
	b=Czsdc9JLkvSXjSHz35iHiq/b9MFmYLKoYux4Xp0vWfLDa5jaxG9xbYBs0G2iqhmzY52J
	 kZR0MQZObbs+P8IP5a0caeim3XZEvH/l93lfeN7D7knb/FLBeckZoXARW4ZylJxdFCWY3
	 xJ0yg2wfnTtbl5tG+t04F6Y7hpRw9g29Wwy3jWLva64qPdiJY57JXEfdWVQ8+lTnMTAlI
	 k/ySWfgqyZzrcU+vS+MTHaXJA34vusPQ2y1bhFO8eba02NFYXHBr0UKxNeBRgwFmui4fQ
	 NkXS7klkuxEcmn2TIm5diBdOPxM7pBy1ji25SAf57P6XKQsjy/QT9I4AikBlRG2gIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=;
	b=dNA9RUeL0iVvtWA3/ZDK5OXuRjBxfO65qhnY2U4P7YL+fjVA9F6d+pOE46otCncgo/FF
	 hWAMOEKFyKTJDXSzgvUaXeBE1eQTIcTv0wfvsJUxv/qU2pBnzbSUTb92thkHjlv7/xpcw
	 JQqvz6wP77p/nrjkSXMUK/sm9ubdzrqJAmBiiee3aYcWybp81TsHKiYpcRhb9N4g8yREW
	 gWJmY5vlnZChl99lPoCZ0cf2dxUc+J1jPSOKg6wrkkZqYmHFkHeWvQ/M8UdraVHOASY6I
	 B1HO/hLa0N6om9G80ssvo9WQxPRPwpX9R+o0+hE8IekpaZtActdeRb6kkzk4NsymjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=juTLNxDk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7e+G3J9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C47606A320
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C47606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=juTLNxDk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7e+G3J9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93K1s3846908
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=; b=juTLNxDk7BoD6L0j
	180dumI+ae297X8nvjZydtwFEHklcIVMepkjnSmHowQdxyWC8Fh9YSDnwCoVkrnl
	sUIWDwEARXzFPtqss1K0gGVd7lnFLWV5cuWO3iYIiPR5QS9PfdF/YvwxHyuhOTym
	4eE/aMqMpDsLY5iRsOp6X8BcW3H1OrxQ4LVxvnEkN2RGRT8lMo3voVjJX4NwJghL
	3fm26LlXh6otIAhRIQ1gO22Urirl+7qBPaPhBn0rnEufIW6l0pFLnX+RkQ/wArW8
	lyU8eAtn70v4C/PJEwCqsO1VYLbJq8uTVmzJitP1vg7+eVPOzMvxt0dGnuo9xg52
	c5IlDA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0v9sg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa7b42477so4579857eec.1
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 03:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112926; x=1798717726; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=;
        b=W7e+G3J9E7Pr6S8zu89PKLhE7O3Nbhsc/XkFrtr4yhH8zW4Vzl1CuizqPP+nqFJ2E0
         C0LP1ZypKMjVh+qBSJJODTK8wmtGyuFvpUti0hbfD8LCpa0mpJDhXdgGPTPHf8MgUXCQ
         kFLFTfS9GLflwVoFUhvlLN1fAwxaBN5JTDUKXFGf6SnGpKWmtZv5AR62D02Zd7iW5yZk
         mRuA32rb+YWU8hjtkr4ZuZzrGMdD79ecFceghQ5tGuWi96CqfIZNFqPOchJf2Xr2oiLt
         pYBNFCkJ4ZOOHZfQESqcfeJeFQx+3HIen28R9+A755T8SJDtLUpKoWL508Jl8SvRizFw
         P0yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112926; x=1798717726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=;
        b=nyNlZQu0ugG0dvrYzWfBR6KIW+CowFO79FsEn/SmdMTZQC585cBX9teKUETcF/pYfX
         fCJXiIzbkhd+yhw5l8XGBXs3NhPEmH/iwhOfiYN4AoemOMq0mQOEmcpHtr3vb3ue2mxn
         Ssh8QiZffOS7QxLHlhj0mqrmI58w1J5HIYmpoQuUpqfloVdG86a2XKibND5jwm0OlqoR
         CmxYZykvUOVy5bI8E+eltdfKQk/BnBfwM/oiCTG/EwVoARuboVNArUSYLv0odtIXqz4c
         Z+hEd43oLlhOWqT49g/rpWNXXTswhy4gN/KM+LJ/3DVz4yD878R8MAQIl+eMw79fO+o+
         MOMA==
X-Forwarded-Encrypted: i=1; AL+hErFwcYnzuSU9mGhoLC+6xlKzqY4g/vIdgdgF+RAPhmifzqDVowlDDq2rZqJJwPtB5GhnmXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKYB9I0DVh9fRm8VCQdGVD31B+Ed9XMcHcShrkg4o5Exy3BPR+
	moB6XEEx1wRz+blfV+RULxCHXk+NWvNllCMp3CoC8RF8VPpJFKPm6nMSD9RMvxbzXfQb6ZUWMZn
	fHoNeCmw8QvK2bYST4KTdqLWvQ/2XZJGd9ttwiout3myfclzGHN8JHfA=
X-Gm-Gg: AZFdTZc95C12lBuSXVJZy+gDCd25P/+iqRQrfmcCPzs9+yk5daXB+D0IK2dNciqkliq
	w3U5SyNz9XP6cY56TNJLRQHx2tvN+62fi7Kez7Eiy6Nmvjrd9vij8BY85kUDpPyaJZo/zPn+zhN
	cwkF+FCsR/pVQuV+HiqTQbqjsP874doyR04x5vQllFmDJ0jYiyqzCa5AJXV5LkE04rLyKI64WG9
	TCOgSAFsgZ82ljZ6oD+4JwJmt53V3yhkfiJeMTQXau4dbHuzJVek2yMmSq3N0HHsY/Yt4s3YVap
	UV3Wadin/XXCGIOYKxOklpltlVqJd78bbA5kjNBB5jWSpPTznS2f9/ogYRmBHDUZoCUaxBt2yhU
	t1Yj/BzaqnI/KVoVGSbj8nEzbKSydgO6iuY9pEkBnbXGelO2npQpqEiNjKfe60wetWkESZZzjjF
	+yxhsuU+i8orgygR6kcYU=
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id 5a478bee46e88-38b27905224mr11311675eec.18.1798112925960;
        Thu, 24 Dec 2026 03:48:45 -0800 (PST)
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id 5a478bee46e88-38b27905224mr11311616eec.18.1798112925422;
        Thu, 24 Dec 2026 03:48:45 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:45 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:39 +0530
Subject: [PATCH v9 2/4] iommu: Use resource_size_t for reserved region
 length
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-add_iommu_ranges-v9-2-9bf2b7ef71c7@oss.qualcomm.com>
References: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
In-Reply-To: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Simon Song <xinmengs@nvidia.com>, Danilo Krummrich <dakr@kernel.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=7421;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=Etx/tU+Qfrd/oRuTTvGdclBbAwDIFBpNXd2VhJch4LY=;
 b=BRBbQq4dvP4ITYLR4uttV8VoU/WmlIyxzzILRF8uIVSrJDRdVhU0GYZpfv5Wvz+O4wKyq3v3n
 GReELNaWZb/Bqc4jSb3Trh3ft+RuOpRr4BorB/HhcxizGkCTb1siVvs
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX001iuiKB3JuV
 9+fJGxNCRETGhaI08kpvD8D9Nwv8N0PNiLC+FRi4LDhlLNzfpVSRAPRjRFnaJV4MbYmuFFB3fBl
 tKhxnRAgdbX9G6+J5vyRxZUNW+L+50w2JillOBRw3z8GuJHyNc8G3VWYDoaouzfLIaF4DYWEazH
 qknC3K+35LuieXvYdg+49tedIBJyLYw2wWVYIf6CkkEQULcpC8bXRAZSatLW+XtKc0NCWuclCBB
 5f4RI6il/75iiYn4pohCNEET9MsnjIydpc3LhMwxY8tWDGjzbGp/yd8GjAQSOWgJifvV7bVZhqQ
 tKfDOTTQk80AQvBF8cABa3x4VNe1ZbECS7xPu7GhBWWIFWYtO3EV9PjWLjulTn2DOJ4LTQ4hkmc
 43eFteWzRAXoiyPSTCVzMj8eLRKbViDbeinomO+MrfmKY94P+JavAAvBu1uA5T/dRq755XBmIeg
 TFtBUbA7suVa/SqG9oQ==
X-Proofpoint-ORIG-GUID: SyLBVzK3sQ7GTojNuYYfgldORuUJjkny
X-Proofpoint-GUID: SyLBVzK3sQ7GTojNuYYfgldORuUJjkny
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX9IeJccYTeQ5j
 iHk16kC9/9RnrXh1nUm9jRIs8Jpx6+19VqOrDRAmrL1ckX74EeO2LCH+hiV92gsIXe+Vq2aMNnO
 G3RzeSLz13crHdi51agXF98j51jgc8g=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2d069e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OYu7oO-Aqzh5uGTkRJkA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240046

On 32-bit systems with LPAE, physical addresses are 64-bit. A reserved
region can be larger than 4GiB, but its length is stored as size_t,
which is only 32-bit there. The length gets truncated.
Use resource_size_t for the length so it matches the width of
phys_addr_t and holds the full size of the region.

Fixes: 2b20cbba3390 ("iommu: iommu_alloc_resv_region")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/d223ee9f-b262-408a-a201-8b16d310bbe0@oss.qualcomm.com
Cc: stable@vger.kernel.org
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/amd/iommu.c       | 2 +-
 drivers/iommu/intel/iommu.c     | 2 +-
 drivers/iommu/iommu.c           | 2 +-
 drivers/iommu/of_iommu.c        | 4 ++--
 drivers/iommu/virtio-iommu.c    | 2 +-
 drivers/of/address.c            | 2 +-
 drivers/vfio/vfio_iommu_type1.c | 2 +-
 include/linux/iommu.h           | 4 ++--
 include/linux/of_address.h      | 2 +-
 9 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 82217d28f12b5632e82f8e3ad904b15f0fcaf92a..3c49f5020e76ac410fffbe398070c85c7334a24b 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -3202,7 +3202,7 @@ static void amd_iommu_get_resv_regions(struct device *dev,
 
 	list_for_each_entry(entry, &pci_seg->unity_map, list) {
 		int type, prot = 0;
-		size_t length;
+		resource_size_t length;
 
 		if (devid < entry->devid_start || devid > entry->devid_end)
 			continue;
diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index e4bfa1a4ad363b786855137ba86f08c6846948c8..ad52260361c5cbad6ee9f48238cff383b8dd310e 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -3565,7 +3565,7 @@ static void intel_iommu_get_resv_regions(struct device *device,
 			struct device *type_dev = device;
 			struct iommu_resv_region *resv;
 			enum iommu_resv_type type;
-			size_t length;
+			resource_size_t length;
 
 			if (i_dev != device &&
 			    !is_downstream_to_pci_bridge(device, i_dev)) {
diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index ad84d450eb926ba41e23ecd95d28c887cd535cf1..51c346b7c71728e85473da11b776b2e02dec234f 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -3087,7 +3087,7 @@ void iommu_put_resv_regions(struct device *dev, struct list_head *list)
 EXPORT_SYMBOL(iommu_put_resv_regions);
 
 struct iommu_resv_region *iommu_alloc_resv_region(phys_addr_t start,
-						  size_t length, int prot,
+						  resource_size_t length, int prot,
 						  enum iommu_resv_type type,
 						  gfp_t gfp)
 {
diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index a18bb60f6f3dfdba853b6e16dd2a8616f6a731c7..5c266511db78910d6fd221af5437cecff4931c22 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -170,7 +170,7 @@ int of_iommu_configure(struct device *dev, struct device_node *master_np,
 static enum iommu_resv_type __maybe_unused
 iommu_resv_region_get_type(struct device *dev,
 			   struct resource *phys,
-			   phys_addr_t start, size_t length)
+			   phys_addr_t start, resource_size_t length)
 {
 	phys_addr_t end = start + length - 1;
 
@@ -246,7 +246,7 @@ void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 				struct iommu_resv_region *region;
 				enum iommu_resv_type type;
 				phys_addr_t iova;
-				size_t length;
+				resource_size_t length;
 
 				if (of_dma_is_coherent(dev->of_node))
 					prot |= IOMMU_CACHE;
diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index ec30e02048a58215881457944d7b17dbe2caae3f..3956f2cd15e863a45634756a32f66d3a84cd6884 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -483,7 +483,7 @@ static int viommu_add_resv_mem(struct viommu_endpoint *vdev,
 			       struct virtio_iommu_probe_resv_mem *mem,
 			       size_t len)
 {
-	size_t size;
+	resource_size_t size;
 	u64 start64, end64;
 	phys_addr_t start, end;
 	struct iommu_resv_region *region = NULL, *next;
diff --git a/drivers/of/address.c b/drivers/of/address.c
index f6aceaea4a48609b69bc9c4e1f7d49440aacd71b..1716c784d2b5a5e641e5f78b80670800c92c2a03 100644
--- a/drivers/of/address.c
+++ b/drivers/of/address.c
@@ -655,7 +655,7 @@ EXPORT_SYMBOL(of_translate_dma_address);
  * Returns a pointer to the cell immediately following the translated DMA region.
  */
 const __be32 *of_translate_dma_region(struct device_node *dev, const __be32 *prop,
-				      phys_addr_t *start, size_t *length)
+				      phys_addr_t *start, resource_size_t *length)
 {
 	struct device_node *parent __free(device_node) = __of_get_dma_parent(dev);
 	u64 address, size;
diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index 7723682c9b8995feedd88c6d31ecf349286cf355..26dd8226edc3d107ef6c6f943471163c1b3ba78f 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -164,7 +164,7 @@ vfio_iommu_find_iommu_group(struct vfio_iommu *iommu,
  */
 
 static struct vfio_dma *vfio_find_dma(struct vfio_iommu *iommu,
-				      dma_addr_t start, size_t size)
+				      dma_addr_t start, resource_size_t size)
 {
 	struct rb_node *node = iommu->dma_list.rb_node;
 
diff --git a/include/linux/iommu.h b/include/linux/iommu.h
index ef5043752a3651419679316c5a20cdf049efeaba..1d8f9381a358ec2309503bfe2866f08a1f236b2b 100644
--- a/include/linux/iommu.h
+++ b/include/linux/iommu.h
@@ -306,7 +306,7 @@ enum iommu_resv_type {
 struct iommu_resv_region {
 	struct list_head	list;
 	phys_addr_t		start;
-	size_t			length;
+	resource_size_t		length;
 	int			prot;
 	enum iommu_resv_type	type;
 	void (*free)(struct device *dev, struct iommu_resv_region *region);
@@ -968,7 +968,7 @@ extern void iommu_set_default_passthrough(bool cmd_line);
 extern void iommu_set_default_translated(bool cmd_line);
 extern bool iommu_default_passthrough(void);
 extern struct iommu_resv_region *
-iommu_alloc_resv_region(phys_addr_t start, size_t length, int prot,
+iommu_alloc_resv_region(phys_addr_t start, resource_size_t length, int prot,
 			enum iommu_resv_type type, gfp_t gfp);
 extern int iommu_get_group_resv_regions(struct iommu_group *group,
 					struct list_head *head);
diff --git a/include/linux/of_address.h b/include/linux/of_address.h
index 0cff9036539168b0cf2826ee34417738a4836ace..ae6d96c8c110adad966f2c1bad2cbefaf55e5c57 100644
--- a/include/linux/of_address.h
+++ b/include/linux/of_address.h
@@ -56,7 +56,7 @@ static inline int of_range_count(const struct of_range_parser *parser)
 extern u64 of_translate_dma_address(struct device_node *dev,
 				    const __be32 *in_addr);
 extern const __be32 *of_translate_dma_region(struct device_node *dev, const __be32 *addr,
-					     phys_addr_t *start, size_t *length);
+					     phys_addr_t *start, resource_size_t *length);
 
 #ifdef CONFIG_OF_ADDRESS
 extern u64 of_translate_address(struct device_node *np, const __be32 *addr);

-- 
2.34.1

