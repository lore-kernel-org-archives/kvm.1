Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083496;
	b=ubIluiX+DzDPVPTz9M3B78XsLkC+VUvn1je6ZMagY8N6rBC9ZyCl0/30vG9vjq5CQJ7s
	 NpGshhusAStB3q72zGdcI4OI5CgcDNJO9pY9p/nSIZrcaYqqFvbvW1UaBGm9wAbFJyeqk
	 2VzltlPAk1JWmSGHVSbV2rFfF6B4zB1zj/TSkABK47j+OMwWP28svLW6xYHTu+itDcbsH
	 771K5CyN4BUCGEhGxSxxcjo8bvFi95KR1J1cX/0o2bF92Dvh7CDi8WZhv7MzrwEAh4K4a
	 CpyCF/nA8w3Jn/FKhEY2lHptf7mU4AlroR5z9iuL6KSH3Gzgjyk2expobQVsPlu+h6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083496;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=TKYQPj6X4WSZCNB73fOvp6mqPJUpojKQS1LpB4nwgwA=;
	b=m9TG96WXA4o1RfkoqrG1pkR2tsRsieLFIvb87Id9NITwuhN5L6casiwQkimUdjq7HAzU
	 NG8uDLsHnpB5oqUQTLo0h+TERtzix9D/fcGKxqiqvJ/RE1VwAl+y6/EUDiOJQii2gUKRZ
	 qeCFmiyyJ2lfcA3Gw96y4D/zBAt1a+HcTLbId1qkolThQVGGr64YNaU/OcaYnk/c/ZW/n
	 kdRic+5xNfG17DxsI6CQiz0CxE/uotvPYs9jhyTXL7/aVl/2WJtMcLrtswhJ+29aLIQEO
	 A7ZFtnmiqvZJhO1uI9jREGpfzxVm0C/iUKsWokPYbR4m3K8EYmivgKjFoHHe1TNFgow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Waedv0Z1;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC42606A31A;
	Thu, 24 Dec 2026 03:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Waedv0Z1
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=TKYQPj6X4WSZCNB73fOvp6mqPJUpojKQS1LpB4nwgwA=;
	b=Waedv0Z1QWEtsKnQ1ETedG8hIKQ1B/I7lFOxbFldJg1tqQei5mEhPFNU8LAahIE4fuIjSLXlM
	nkxYE/VM8pevPOrhRe1ZdPTFsBGnWVcDvvpXgi5yzEzIRLePrciHZeidLKxcOXO1IxkV+ePyfXv
	PZLMhT/V8XChrwk/s+c8ggE=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvvfc3jGfzKm5B;
	Thu, 24 Dec 2026 11:36:24 +0800 (CST)
Received: from whupemk100014.china.huawei.com (unknown [7.152.184.20])
	by mail.maildlp.com (Postfix) with ESMTPS id 0C74A4057A;
	Thu, 24 Dec 2026 11:38:03 +0800 (CST)
Received: from [10.67.121.110] (10.67.121.110) by
 whupemk100014.china.huawei.com (7.152.184.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 24 Dec 2026 11:38:01 +0800
Subject: Re: [PATCH v2 0/2] hisi_acc_vfio_pci: Two fixes in the resume write
 path
To: James Widner <jameswidner2@gmail.com>, Alex Williamson <alex@shazbot.org>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>, Shameer
 Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Giovanni Cabiddu
	<giovanni.cabiddu@intel.com>
References: <20261222191507.298582-1-jameswidner2@gmail.com>
From: liulongfang <liulongfang@huawei.com>
Message-ID: <6d06556a-82cd-67bf-c8a4-cd337da97ed4@huawei.com>
Date: Thu, 24 Dec 2026 11:38:01 +0800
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
In-Reply-To: <20261222191507.298582-1-jameswidner2@gmail.com>
Content-Type: text/plain; charset="gbk"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemk100014.china.huawei.com (7.152.184.20)

On 2026/12/23 3:15, James Widner wrote:
> hisi_acc_vf_resume_write() in the HiSilicon accelerator VFIO driver has
> two separate problems.
> 
> Patch 1 makes the compatibility check gate the restore. Today a rejected
> write stays in the stream and is loaded when the device leaves RESUMING,
> and after one successful check every later resuming session of the same
> open device skips the check.
> 
> Patch 2 takes migf->lock before the write position is checked, as was
> done for the QAT driver. Today two writes to the same migration file at
> the same time can both pass the bounds check, and the second then
> writes past the end of vf_data. samples/vfio-mdev/mtty.c has the same
> order of check and lock and is not changed here.
> 
> The two patches do not depend on each other and apply in either order.
> Both are based on vfio next f920bde87fe6.
> 
> Changes in v2:
> 
>   - Patch 1: clear match_done in hisi_acc_vf_disable_fd(), as Longfang
>     Liu asked in his review of v1.
>   - Patch 2: no change.
> 
> Testing performed:
> 
>   - kernels built from vfio next without the series and with both
>     patches, in x86_64 QEMU/KVM guests with KASAN and lockdep;
>   - the driver file of each tree in a test module with a mock VF;
>   - patch 1: a rejected stream is loaded without it, -EINVAL with it;
>   - patch 2: two writers forced to overlap; a KASAN out-of-bounds write
>     without it, -ENOMEM for the second write with it;
>   - the v2 code gives the same results as v1 in these tests. They do
>     not observe the line added in v2: the driver drops a disabled file
>     right after it is disabled;
>   - x86_64 and arm64 W=1 builds, strict checkpatch.
> 
> Not run on HiSilicon hardware, a real VF or arm64. The test code and
> the logs are available on request.
> 
> These findings were researched and validated with substantial
> assistance from LLM-based tools, including Codex Daybreak, DeepSeek 4.1
> Heretic, Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the
> series and take responsibility for it.
> 
> v1: https://lore.kernel.org/all/20261221030820.2624632-1-jameswidner2@gmail.com/
> 
> James Widner (2):
>   hisi_acc_vfio_pci: Only restore migration data that passed the match
>     check
>   hisi_acc_vfio_pci: Fix f_pos race in hisi_acc_vf_resume_write()
> 
>  .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 54 ++++++++++++-------
>  .../vfio/pci/hisilicon/hisi_acc_vfio_pci.h    |  3 +-
>  2 files changed, 38 insertions(+), 19 deletions(-)
> 
> 
> base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
>

Tested on real hardware (openEuler, aarch64): the functionality works as expected.

Thanks.
Longfang!

