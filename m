Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925719;
	b=O5CyvkEftj0yxQboK8ho2D9W9ooLAiNWrejeR5kJzY3hXarQ8q3s7CxK9T9MnZl6dUqL
	 rH1xHgkAqIYeS5z2THCPaTPgULCUCEWALJRzf0dgSi1nTDvMhkCqQXtNF9f1RTHzrObJY
	 pRgxU520PdLX5YRwGShzhm5GX3U0J7JrbE6u21cv0k6uQnBGaW20Y+k3usp++Hsh1HsXP
	 vE4SYqQeCrE1PnTK6wFwVAjFw2Jc6HeeZ6Aak1/K9P+KSqwtSf7w650RCjsg8pik5FTwq
	 KkeGULiDNT/RTSG5OY4BUJi8621iEfRDSwDP5vOa3Ul4jH0wmO56ASXecTDnUt5Mb8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925719;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=2APuaqU/E0ALBBEAspWXdhDidx1dXosMveR4mUh9OEk=;
	b=jekAspCpAbIzEda4hjKZcDV7C4mVoaDJkxUQeRhvI9RA/8CU9mGjiZKQlRHDykcmuoF4
	 yIbjikJza7Ye0G7Y54MXEe2JI+e40lpRxr6qJEryDJS1Rey9oWaTws6oJ9KHMhuTRU1Ki
	 OyMAWal02hAefCl1fAQUHmW2r85pC8pxQf3xqxXTD3B8zGSYPDNJGoJTtnbMRkwqX3c4i
	 KbvIORMeGBvPRrXKRFzAbt+uG3is8CQjZwGN0CEH8L7xthtH9kjI5iAGRJLxOpiSKI0am
	 Xxp8AI8tyen287UzTYq28GBf//UtBS4JBeply0iV1KkOhUvyp8lJfERq5ZYwX3TGU4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HoYG1IDn;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84258606A334;
	Tue, 22 Dec 2026 07:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84258606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HoYG1IDn
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=2APuaqU/E0ALBBEAspWXdhDidx1dXosMveR4mUh9OEk=;
	b=HoYG1IDn6Bqfym5IsYwRvttLmBTIos7aeI2fQ3gMd5CXeXbi5h6dHVxScHH5iDRU8GLpt83/d
	t/LUPp34d1dTki72WfDmp+JOoK8nacfNkDlJihLFx3dI/6fWMyqe+GStgYgKql2kHZT374UIEgc
	Cu/vfTYkO/UXqIFGEaBIZU4=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jtnJm6sBdz1T4Jt;
	Tue, 22 Dec 2026 15:47:04 +0800 (CST)
Received: from whupemk100014.china.huawei.com (unknown [7.152.184.20])
	by mail.maildlp.com (Postfix) with ESMTPS id 4B8994057D;
	Tue, 22 Dec 2026 15:48:33 +0800 (CST)
Received: from [10.67.121.110] (10.67.121.110) by
 whupemk100014.china.huawei.com (7.152.184.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 15:48:32 +0800
Subject: Re: [PATCH 1/2] hisi_acc_vfio_pci: Only restore migration data that
 passed the match check
To: James Widner <jameswidner2@gmail.com>, Alex Williamson <alex@shazbot.org>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>, Shameer
 Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Giovanni Cabiddu
	<giovanni.cabiddu@intel.com>
References: <20261221030820.2624632-1-jameswidner2@gmail.com>
 <20261221030820.2624632-2-jameswidner2@gmail.com>
From: liulongfang <liulongfang@huawei.com>
Message-ID: <ff417391-c94a-8388-18dc-ad473708f99e@huawei.com>
Date: Tue, 22 Dec 2026 15:48:31 +0800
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
In-Reply-To: <20261221030820.2624632-2-jameswidner2@gmail.com>
Content-Type: text/plain; charset="gbk"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100014.china.huawei.com (7.152.184.20)

On 2026/12/21 11:08, James Widner wrote:
> hisi_acc_vf_resume_write() adds a write to the stream before it runs the
> device compatibility check, vf_qm_check_match(). A failed check only
> makes the write return -EFAULT: the rejected bytes stay in the stream,
> and hisi_acc_vf_load_state() programs them into the VF when the device
> leaves RESUMING. match_done is kept in the device and is cleared only
> when the device is opened, so after one successful check every later
> resuming session of the same open device skips the check, even after a
> device reset.
> 
> Without the check, qp_num from the stream, any 32-bit value instead of
> the VF's own count of at most 1024, bounds the doorbell loop in
> vf_qm_fun_reset() when the device is started, in the caller's ioctl
> with the state mutex held.
> 
> Keep the result of the check in the migration file and run the check
> before the write is added to the stream. Refuse to load the state
> unless the check has passed for that file, and take the file lock in
> hisi_acc_vf_load_state().
> 
> This finding was researched and validated with substantial assistance
> from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
> Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
> and take responsibility for it.
> 
> Fixes: 190125adcad4 ("hisi_acc_vfio_pci: Move the dev compatibility tests for early check")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Widner <jameswidner2@gmail.com>
> ---
> Base: vfio next f920bde87fe6.
> 
> Not tested: no HiSilicon hardware, no real VF, no arm64 runtime; the
> test mirrored the migration statements of open_device and close_device
> instead of calling them. What the device does with doorbells for queues
> the VF does not own, and how long the loop takes on real MMIO, are not
> known. Stable: applies with offsets to 7.3.y and 6.18.y; 6.12.y and
> 6.6.y have the bug but need a backport, which is not written; 6.1.y
> does not have the bug.
> 
>  .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 38 ++++++++++++-------
>  .../vfio/pci/hisilicon/hisi_acc_vfio_pci.h    |  3 +-
>  2 files changed, 27 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> index 863d2bae4..1c1344009 100644
> --- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> +++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> @@ -369,7 +369,8 @@ static int vf_qm_version_check(struct acc_vf_data *vf_data, struct device *dev)
>  }
>  
>  static int vf_qm_check_match(struct hisi_acc_vf_core_device *hisi_acc_vdev,
> -			     struct hisi_acc_vf_migration_file *migf)
> +			     struct hisi_acc_vf_migration_file *migf,
> +			     size_t length)
>  {
>  	struct acc_vf_data *vf_data = &migf->vf_data;
>  	struct hisi_qm *vf_qm = &hisi_acc_vdev->vf_qm;
> @@ -378,7 +379,7 @@ static int vf_qm_check_match(struct hisi_acc_vf_core_device *hisi_acc_vdev,
>  	u32 que_iso_state;
>  	int ret;
>  
> -	if (migf->total_length < QM_MATCH_SIZE || hisi_acc_vdev->match_done)
> +	if (length < QM_MATCH_SIZE || migf->match_done)
>  		return 0;
>  
>  	ret = vf_qm_version_check(vf_data, dev);
> @@ -418,7 +419,7 @@ static int vf_qm_check_match(struct hisi_acc_vf_core_device *hisi_acc_vdev,
>  		return -EINVAL;
>  	}
>  
> -	hisi_acc_vdev->match_done = true;
> +	migf->match_done = true;
>  	return 0;
>  }
>  
> @@ -724,14 +725,21 @@ static int hisi_acc_vf_load_state(struct hisi_acc_vf_core_device *hisi_acc_vdev)
>  	struct hisi_acc_vf_migration_file *migf = hisi_acc_vdev->resuming_migf;
>  	int ret;
>  
> +	mutex_lock(&migf->lock);
> +	/* Never restore data that did not pass the compatibility check */
> +	if (!migf->match_done) {
> +		dev_err(dev, "failed to match the VF!\n");
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}
> +
>  	/* Recover data to VF */
>  	ret = vf_qm_load_data(hisi_acc_vdev, migf);
> -	if (ret) {
> +	if (ret)
>  		dev_err(dev, "failed to recover the VF!\n");
> -		return ret;
> -	}
> -
> -	return 0;
> +out_unlock:
> +	mutex_unlock(&migf->lock);
> +	return ret;
>  }
>  
>  static int hisi_acc_vf_release_file(struct inode *inode, struct file *filp)
> @@ -775,13 +783,18 @@ static ssize_t hisi_acc_vf_resume_write(struct file *filp, const char __user *bu
>  		done = -EFAULT;
>  		goto out_unlock;
>  	}
> +
> +	/* Only data that passes the compatibility check is committed */
> +	ret = vf_qm_check_match(migf->hisi_acc_vdev, migf,
> +				migf->total_length + len);
> +	if (ret) {
> +		done = -EFAULT;
> +		goto out_unlock;
> +	}
> +
>  	*pos += len;
>  	done = len;
>  	migf->total_length += len;
> -
> -	ret = vf_qm_check_match(migf->hisi_acc_vdev, migf);
> -	if (ret)
> -		done = -EFAULT;
>  out_unlock:
>  	mutex_unlock(&migf->lock);
>  	return done;
> @@ -1438,7 +1451,6 @@ static int hisi_acc_vfio_pci_open_device(struct vfio_device *core_vdev)
>  		}
>  		hisi_acc_vdev->mig_state = VFIO_DEVICE_STATE_RUNNING;
>  		hisi_acc_vdev->dev_opened = true;
> -		hisi_acc_vdev->match_done = 0;
>  		mutex_unlock(&hisi_acc_vdev->open_mutex);
>  	}
>  
> diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h
> index a3d91a31e..99f8dc4f1 100644
> --- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h
> +++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h
> @@ -120,6 +120,8 @@ struct hisi_acc_vf_migration_file {
>  	struct file *filp;
>  	struct mutex lock;
>  	bool disabled;
> +	/* The match data written to this file passed vf_qm_check_match() */
> +	bool match_done;
>

First, thank you for reviewing and fixing this driver code.

I have carefully reviewed this patch set.
The issue being fixed does exist, and the fix approach is also correct,
but there is one more place that needs some additional work.

In `void hisi_acc_vf_disable_fd()`,
a line `migf->match_done = false;` needs to be added.

Thanks.
Longfang.

>  	struct hisi_acc_vf_core_device *hisi_acc_vdev;
>  	struct acc_vf_data vf_data;
> @@ -128,7 +130,6 @@ struct hisi_acc_vf_migration_file {
>  
>  struct hisi_acc_vf_core_device {
>  	struct vfio_pci_core_device core_device;
> -	u8 match_done;
>  	bool set_reset_flag;
>  	/*
>  	 * io_base is only valid when dev_opened is true,
> 
