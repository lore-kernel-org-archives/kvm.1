Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112938;
	b=UCMuzqRg6ul8+ON0AfzHMZtQKMc+/C1tztNtANvjzvRYzLRztFx+mI1O6BNVpCHbV9UB
	 8/1wrcRESRa1XdeThhegU+32h46kdKxpSEOlRxHVrUKd6KVYwF+vDROzSQ5H/ZhIlFPfM
	 ALoiwVZv4L+DPT/J5SDHMgmH+3/09uCCl2ixXpv2dUM6eAzhsPm7VWGx8bcCS1IjByXk4
	 Ymg5wdEW9DJhIuVWcxinKQkFxp64QxlAGgGIT+ntsHLGxNqHSRes9LzgtwMeJ6IhUgMtg
	 nNqafxRiPOTe0Lu42WvG+0w2v87TU3guSbwuMt0JyyAuOF/k3qG9bb1q/yc3oIaXytA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
	b=C4/eypHRlDBbih9wClhfHlC2juOTTVV3ZlRAfbBJ6Yhd8/YKLmkqt6fwqcEwK8racon7
	 JvG1Cfzx7ZggcKHgSi1cQZXxwIJ6iubeovlfX8eLQqB6NQpmuw7A6G1UxU/TG6r6iY7UB
	 v+27xGYKS+laDayaIiuSr8zJ94uPR+XV7ypiv+GhI5HDPatm92lkmneRswTpM/lOPeBpg
	 f6sdByYLIPcCHRxXgrpoXs9dJt3pg9bx333I2WdcJ5pIiLiCZfIVBbfAiuwPjgmQIVfS+
	 LLsGlaoFmMm+cKFib9wr9aRMQdXb6L1T0Yzk2t7Lr0DWDFogyThtxkrxOjNtyqA+/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJnVi1ie;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8E1606A324
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A8E1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJnVi1ie
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93gEd2756262
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=; b=S+VsX2zw+7RAkiJJ
	iiqSLBqHp/ozCVLBtSyDirOVNCAOfJfpI1mmeAwvhIxiY4abEuproGlxBVAl+TJC
	BD6S0G4WI0zsQohL74DK6TUfG8eodOz3p2DaBOG5OFUQOfooyYE+q56oUBXGeJnr
	0szbqCneYMU0Ae1ovStESLpLbmPNXksUD0MYbHOCzVlt76dBn9JsHFIlQEeu8Tad
	34+21O2oCY5dsTTjN7oVWZRcvlkjEgXl4aGsK19kr9gnhXD+i+y35Nd/WhXhzzy2
	F3BBI/hisWErgwuZDMixQHNmkoMbE+ZQqlX6RyzM37tcaklCiIDp/ufNFKXVLyfV
	+mN+0g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw72bem-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aac41160eso6351521eec.1
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 03:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112935; x=1798717735; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=EJnVi1ieguxa0dfuefAYeSHUSQVySmQ4v8toSfsfEp1RzVdRYwUd6oWfw/fSWR68AM
         WBhjsvb4uO3k+sg3o/+OIfaChN7acyEFHGVHUgkb8zHZe+n3rozQkwG5VPGO0bHMN2rU
         I1H4vKLo1hv9HvLTp4I0VhIxE2uGu8bk3auPGU/MqVqm32dt6BJ0qJtYjbZjY5MwmowW
         T22RV+Fc3QbENKC8uhpK+6AIZLDMkr09YW9WQXoklYF5gYxVXfIcTR1GZY8OnxAdlAnz
         bxo4TttfZm4j7MOrQ7ddPzp/GAt7Eh/pNk5rR9ibwHFCR3gzHI5O1N9JeTmIE1i3Yq4D
         EeJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112935; x=1798717735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=khB9NBTG0IYVmKJnJ9JxdYPVAfHm+S9bbU/fZC/yV1lU6qj2ot14god4R++3W0XkuS
         hJLWIB7mnQIKxVmgYmdbdlOgXrPILnah2EQ3VCbRih7m0cElqFsqzBE4/aYHd1Rq1HcU
         RWJ0ElTSzuoplZ/KMGJmxvNRctyicryGbuJR4CEm8inydzu/QPo7a955Y0SBRnxwRqqM
         iyKz+amWsH+y3I/+eUAhc47qbJaHDokb7HiLYmEPPMaSI9evF9/vEix46HBfEs3nhDIP
         N/hoWwOnOhNQUU6mBEzN3ZMiPAqjf7sK2t5KCoRbSP7lKwRpDDBj76mRZ/k9kXKV1xES
         Jgbg==
X-Forwarded-Encrypted: i=1; AL+hErG5qrnmT6es13cLrnNsjAHsVZI2GwIUT1+A+k+oeUp3WQb2DnK80gHTSd9gIYm7ieDa2Js=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9V9dbSPWfvZN/am7i47LmcEI8iCQANj7/ZwhKJ/CSg8w7+DsR
	uXExpotqfZZ2E5ItrMn1WmsP7d5iMHztLvv2vGPxIjIDBFNMNPM9aSJedv+ek40fO+zoqT/1vmi
	niMZSNBCCw4GNdMw6B4xC2AJ6CA1XKnNRTe9JsYJ5jRYGU1uWk8fFQdM=
X-Gm-Gg: AZFdTZcdS8M2WxbBVN9BcvkmK1qJA4YZXjHKARCPl4Vzh9gdC2RkPJRd6UPLfTFyfGt
	Lojh2EXJZ5YjFc1q/P+NvZSHsOSALIZSuGTBjpcK+SzwJO8wgCvvyHUPlJkFmu3j4dVjMde4EAZ
	nzxGwcJ6IO2HueSvW+4BZUIAgrLbMEd8ca6GndscugvqAzw9n2qmIfX92FogY5QCCx2vKUb8Qq8
	a+uUBXV30En2DzFGwi1Okz3ceeCuXlIS0pUkYr+EOCe9v3idNDR7BezYGCunvWqcv+IcAxVjR6D
	8URpHnKanJGXkhgveIe3c11KJQOsb8ONfqWh3F/HND1Hl75qR9fokGxjUubNOVqAOxuaPA+SFGl
	neNb83NOfOAj/x3tV0NmtvvwnKrnDlLGziTv/bo+kiEkQMRxstjPuxJ19BFhV/P8trTSzfXwy3E
	HLud1BK2giu/AE9FrZvOE=
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867555eec.9.1798112935321;
        Thu, 24 Dec 2026 03:48:55 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867491eec.9.1798112934787;
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:40 +0530
Subject: [PATCH v9 3/4] iommu/of: Make OF_IOMMU depend on OF_ADDRESS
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
Message-Id: <20261224-add_iommu_ranges-v9-3-9bf2b7ef71c7@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=2526;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=8VtOi8S+vuKc7RA+CVg3aczf+OtltBZNKbr3XIYNYKo=;
 b=dCRqOcMpMGOXPlEmA2r+xmLT2gOS+yXviYQB1iXR2yVdySOUdJuqT1t3ULEPuJa+XmG4ZRbHw
 6NjyoV9hJqCDq6yPiNI5Klv3e0MR/XeH8LPAoL9S5t3o1iRo+Sg/5Jb
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-GUID: ZPD0BT2S9qA1lxdbQX-KmoYObEFfe4Wr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX3c3rf62ThniF
 tEesi0DJfnKPwCan2hE2bqiRUwknYOat3bLrgj3lN3KViDkmP5vl3Zgu5rQA+G6ADGxdCCOlKQe
 9Z4SLKs9XQQTVtSaAhxnvYk6BWERqDdzR3Z+7AQvb1G7sikVz7OFfYHVpuRa70O5vXKZrAeEzJb
 IualeoEpeC7z+EMvKTURW+Tl6PZ4nlDO1CyvIl4o7mNZ33MbfXE0QFc/OtJ/Bs+heVvj8z6dPTy
 HXwigO7ycO/bkmiUHxLHwQ1Buv8ex6hZas/tRl+ljZl6ooAJBhFF3OLFgGzTFuZpkoQPlYj0fiv
 MkI2IqB0X8P+ufpal5kNW4jEAH915MYR+fJnd7zOyWdzdmhlGtbFc7BZui1RMB7LLv4zIcUjzFB
 8fwH119gEw6nSpYfPY0kh5u+zwwbFFYrYwK+blgRGMFCoXhacojjL8Bc55UrrucjLiddYSJcK3Z
 t9ifE8c2rrEkM5wTDEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfXwHgzugrsAuM2
 I91UPeiGALvYscLm+z2ePLHyGNYkKUL+aCXuwIWtriFOdV12WW3QtwbfN0hA4QAaRRTUbB/NN5b
 /LN+LXu5xc6KdpcIGhGKg5HUuuZVaoU=
X-Proofpoint-ORIG-GUID: ZPD0BT2S9qA1lxdbQX-KmoYObEFfe4Wr
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2d06a8 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ntQ06SF4OG-o5Uha_HkA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240046

Currently, the OF_IOMMU code is built when OF and IOMMU_API are enabled.
However, the code also uses OF address parsing helpers, which are only
available when OF_ADDRESS is enabled. Since this dependency is not
expressed in Kconfig, when OF_ADDRESS is disabled the code relies on
CONFIG_OF_ADDRESS guards and a __maybe_unused annotation to avoid
compilation issues.

The only architecture supporting OF without OF_ADDRESS is SPARC, which
does not use OF_IOMMU. Therefore, make the OF_IOMMU code depend on
OF_ADDRESS so that it is built only when the required address parsing
support is available, avoiding the CONFIG_OF_ADDRESS guards and
__maybe_unused annotation in the code. No functional change is intended.

Suggested-by: Rob Herring <robh@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/Kconfig    | 2 +-
 drivers/iommu/of_iommu.c | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
index 85a8d7fdfa30b64e21b8db0db1d5bc268c04f24b..c1e97bd885f933cae45fb7806183477f2d64cd5d 100644
--- a/drivers/iommu/Kconfig
+++ b/drivers/iommu/Kconfig
@@ -147,7 +147,7 @@ endchoice
 
 config OF_IOMMU
 	def_bool y
-	depends on OF && IOMMU_API
+	depends on OF_ADDRESS && IOMMU_API
 
 # IOMMU-agnostic DMA-mapping layer
 config IOMMU_DMA
diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index 5c266511db78910d6fd221af5437cecff4931c22..6675fc900e6c2d55b34c61dc9effaeb48e24f18f 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -167,7 +167,7 @@ int of_iommu_configure(struct device *dev, struct device_node *master_np,
 	return err;
 }
 
-static enum iommu_resv_type __maybe_unused
+static enum iommu_resv_type
 iommu_resv_region_get_type(struct device *dev,
 			   struct resource *phys,
 			   phys_addr_t start, resource_size_t length)
@@ -203,7 +203,6 @@ iommu_resv_region_get_type(struct device *dev,
  */
 void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 {
-#if IS_ENABLED(CONFIG_OF_ADDRESS)
 	struct of_phandle_iterator it;
 	int err;
 
@@ -265,6 +264,5 @@ void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 			}
 		}
 	}
-#endif
 }
 EXPORT_SYMBOL(of_iommu_get_resv_regions);

-- 
2.34.1

