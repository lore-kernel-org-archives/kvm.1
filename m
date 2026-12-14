Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272624;
	b=qb1GdVAT6ysGb7QXcTs2BnhurZxeUgB/4p+nkjDn0GRXGqzYarSvE07b4yx5mVTu048Z
	 E1i5f+buhnY419vFkcRsQc7AjMP469xRCuJCZZu6YH044LN9EJgMAAUBBWM7+vaw+aZWk
	 8TAm/eXrUdag3GtC4GSlBfE5JArX0sNd3oI6V8BLw88nD7cKWjG3VMYWL+V/0JghmIJbZ
	 xjfrJGFz53f/ZrOWx6p/2EIKPM0vLnlj56SJ6vjDvGkmQd5hn4D+/HUwrUgrYM3Ui9JAe
	 dYLs+7CgW/Boo8zOWYzZcZ/7/x44IDxz/ScUbvJU1nSztuoLZiLHpwkwR+dpRhh7ehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272624;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zlJ51oEnJh11TsXablyUi71A1nFDP6uNdPYVBolH7/o=;
	b=ePRKJ7Q2XLN+jeVjJwD19Q0y4s7O5H+rBlpi/cOfwQ8spBvG7aRlr5CKA66mlb7k95Hv
	 JBsXhJCdYPm6eX7Q/NHorzkgTHnXTSRCieO02OeMNkWTqYm3Tn7RbJrYs8cbuycinZ66T
	 aCuC6eTNDC9nlLCRjVNngdRZ9H5GSVrV+SD53iULsJKxSDyIs23J7V6vCn0ErJPb4BdM2
	 0ZPz+VB9gzZQiEOuQgzdnDqWB+Ae6hp6S8z2ro3FnXmemlfyMPazGbaOWY1NMCEQUAK8V
	 Jd0pSy5JnSInildf/njhfErMq47/HJ6iGGv9zUXhyi8jK9CB/iZlpuLbrSwIK3xq8xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=X53ASsHl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZrgKMiru;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A152F606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 18:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A152F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=X53ASsHl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZrgKMiru
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CD5217A055B
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 13:23:42 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 13:23:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797272622;
	 x=1797359022; bh=zlJ51oEnJh11TsXablyUi71A1nFDP6uNdPYVBolH7/o=; b=
	X53ASsHllMQFN4QQeQa5xlT7cKcX7VcRlrgLoROP9fQaWuXLMHvNxQPB38n4u+Yz
	qn3oyaU5LTFN7981sbn/Pm5IoqDHt4EnDv9xNSnDsCLaaQKqa4zAZmbra0J8F07n
	SIRmFTEqTus0B8stQiZh2gFY+TucUbO8VV9DS+vEjb/m50Sivj2dFCOCWLbyrXkS
	z9sRfAV2DCOC1UgP9zMO7+q5dL+6ktyGDY3cFcn0DUXXsCD4jGUISakO7eSbxSuL
	+0LeOHH2Qou4bMyfsYD0XxxfQT+qt2t/FxzNSeW2VmGk/ViQW31yFKcTyLRIEvMe
	7XmyFvCzAaulQ7gNFcvQLw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797272622; x=
	1797359022; bh=zlJ51oEnJh11TsXablyUi71A1nFDP6uNdPYVBolH7/o=; b=Z
	rgKMiruttWaDKOPjuZb5AI//GTVwZEakTqa7z00SoqGcZpZNRZURKlH7gf5LjCfb
	Zb4uFjo0Q0pnBm63JfK4KSV2XctaTntcpZIXktFWquPDn0jiUP706wn/eW7G9AG7
	IL9HtZhnhr+1AgEVtnOzA8hEUjFFmHiBphb5wgVPLoxU0D6LSJ6Xeaq6G8fXUOZg
	j0LOPh7zZz9IDYanMBCwAdSHFvSiP76NdZgots9L9Pv630B02+TWavE9ps4Dv4qB
	V3M15Jm7BIV7v4c4UqMC1iQHncsSpgooPKDzr5pEV5ONHcacKM9N7IuLkS1LRFYp
	4tOBpfwr6Qo/SyUb0og/g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797272622; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:OhTBxrWuaLNFmkjnB5Y6du92Qbd/zlidpxCYysgU4HjNn00
	TuwDtHv/8Zrfrn1CA3Adx+rEj+Jc/IP8m++255EVJs5nHpXqUTxHVypEtOj3E11G
	lhFxH/pgFURt4LjoaQDFr974005PvmoFNVtKpPMz1RN3+RUQvYkrVJJPNfEI62yU
	S1Rkfy+yLXYQzrHu3USPVQ6O/1QGsXY/HIMzWkvyU4872xuXna9n0/UIYD/C8tja
	0QpIp9WY0IGtjplr5jrdUk00DHXkl2NBIwvmJ40oySBsCnRoSHd+iI+HFnsvXLlw
	xc3u4BDZPBPyKZ/LXnsGkH42Pmpol77C50m98jQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1hs+G1vGPSCI6+/7HWz5sFURDD7m94VDdQkZvblMm0Y=:UvsCVXSu39OS2PGSHHvYR8fotaRUqSh5EzcEalSdu00=;
X-ME-Sender: <xms:LTQgayC7krPeppYWJAw62URVaLmT5ADS13zr3VBqxBMXj93hXX9h0g>
    <xme:LTQga65Wi94iGMTAJXBv74RLwg9Ebas06cNtghXRR23T0zsuaRd9itCDnGortsHiC
    ATHcl8vCiknQCyZsIC24QLcPNzjDnlzQODtbElr5iAq7xBzWNbSgQ>
X-ME-Received: <xmr:LTQgaxn1Bzm-g9E1TZpGlQ29vxzZWMXtKTqH61Vcllzpt3yFClYim3Sb4g13nQ>
X-ME-Proxy-Cause: dmFkZTFkyBXsRB5RwhlQ5kZCwK/hiFmGKymJtq7V+Jr3VDc3xL0rJC69xudXlYvJYegb07
    9dvWUY2bmgRiQXzfMAM8esMkKNqqViMGirI3VSXNixKeWX1SVlwVrY9eZcJntFBlsp0ycY
    QZcowAUiU38puKbd9Sut8ohvTayOrJwnw8Q1rPkj0RpgbBYbUMnyYvUBkhahel7CzCwekD
    lUyIi4yHq+7bw0PlPNQFQSLRqnFhmQrqp9BCiAcwOir9qoEhMC0ZH6F0lj35Uho/UvxwrW
    AQPdq2IjG7HyT1Mwu3OuCiKwG2ry8LcrrFnWdcf0D9jWq3zgDHKDxNdr6RsBUrYQq5Z0R8
    4rVknHJW7dedemoKRRyd8yfRngFqXYrPwQNLgEvEN/MSenouIWcMqxxQAWfl0MpDErpTtX
    UtgxijTc5lNg7zVNB3m9NeGLoR23S3TuLC9uWmNTz1m4sVwWYcKM+m6bFG29zRsSFPRy3G
    1h9TWTe5d6jhM37D5eLukKKTiqijVeRa6/s7lhgx2Sbc0GdHD0qCS7PbYGkDOgC80ksQIU
    MDwPidj747OMuo9apGD8xy2DtMfQcUIv68ifEHeNjeoDCg03PC8w2nT6D6Iaud7upJqzGy
    ti02iSTypRnbTYJ6p/xGfyCKG5mZdV2bPxOa6AcAF+scMPGyhEu9tL2EQ+iw
X-ME-Proxy: <xmx:LTQgaz5o_89Uli4OCYUuI5hpab2YPjNat4-DeRLk8kKUAGFGzkZYyA>
    <xmx:LTQga_U3We70gNPWUNl7n2EK36WcZd8KobAelEwEAq7pkGB6XyN2CQ>
    <xmx:LTQga3-lLXokshBHZgUznqRamYS506KPbtPyRhUkE-jPPI3C4yR_Ow>
    <xmx:LTQga8ie7TkQG_N00pkxKAfKt9NYHthJK8Av-_ZJt82tM3xMpRkZrA>
    <xmx:LjQga87CxCUxmAdWlsCi38GwxV6wM28VmO3LN-BZZOl2UewvDcGVd3Jg>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 13:23:40 -0500 (EST)
Date: Mon, 14 Dec 2026 11:23:38 -0700
From: Alex Williamson <alex@shazbot.org>
To: Simon Song <xinmengs@nvidia.com>, Longfang Liu <liulongfang@huawei.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, "Kevin Tian" <kevin.tian@intel.com>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Shameer Kolothum
 <skolothumtho@nvidia.com>, Yishai Hadas <yishaih@nvidia.com>, Danilo
 Krummrich <dakr@kernel.org>, Zhi Wang <zhiw@nvidia.com>, Alok Kumar
 <alkumar@nvidia.com>, Manish Honap <mhonap@nvidia.com>, Ankit Agrawal
 <ankita@nvidia.com>, Aniket Agashe <aniketa@nvidia.com>, Neo Jia
 <cjia@nvidia.com>, Kirti Wankhede <kwankhede@nvidia.com>, Surath Mitra
 <smitra@nvidia.com>, Krishnakant Jaju <kjaju@nvidia.com>, Alexandre Courbot
 <acourbot@nvidia.com>, John Hubbard <jhubbard@nvidia.com>, alex@shazbot.org
Subject: Re: [PATCH v2 2/2] hisi_acc_vfio_pci: report the size of BAR2
 through get_bar_len()
Message-ID: <20261214112338.7ffdf6e3@shazbot.org>
In-Reply-To: <20261211165300.3649359-3-xinmengs@nvidia.com>
References: <20261211165300.3649359-1-xinmengs@nvidia.com>
	<20261211165300.3649359-3-xinmengs@nvidia.com>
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


Hi Longfang,

This series looks good to me and offers a significant cleanup, removing
all the custom handling of read/write/mmap, and closing gaps in config
space BAR sizing and ioeventfd.  I intend to merge the vfio-pci-core
support for v7.5 and I'll bring this along unless you object or insist
on a precursor that drops ioeventfd ioctls as a stable fix.  Thanks,

Alex

On Fri, 11 Dec 2026 08:52:58 -0800
Simon Song <xinmengs@nvidia.com> wrote:

> In VF-control migration mode the upper half of BAR2 holds the
> migration control registers. The driver limits the region info, read,
> write and mmap to the lower half itself, but the BAR sizing that VFIO
> shows in the configuration space still uses the physical size, and an
> ioeventfd is accepted in the hidden half.
> 
> Report the size with get_bar_len(), so that the VFIO PCI core applies
> it on these paths too, and remove the driver's own handlers. The
> region flags and capabilities of BAR2 then follow the core's normal
> BAR handling.
> 
> Fixes: 6abdce51af1a ("hisi_acc_vfio_pci: Restrict access to VF dev BAR2 migration region")
> Suggested-by: Alex Williamson <alex@shazbot.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>
> ---
>  .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 126 +++---------------
>  1 file changed, 20 insertions(+), 106 deletions(-)
> 
> diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> index c82c59246a3f..dbb500a754c7 100644
> --- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> +++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> @@ -1212,7 +1212,7 @@ static int hisi_acc_vf_qm_init(struct hisi_acc_vf_core_device *hisi_acc_vdev)
>  		 * But unnecessarily exposing the migration BAR region to the Guest
>  		 * has the potential to prevent/corrupt the Guest migration. Hence,
>  		 * we restrict access to the migration control space from
> -		 * Guest(Please see mmap/ioctl/read/write override functions).
> +		 * Guest (please see hisi_acc_get_bar_len()).
>  		 *
>  		 * Please note that it is OK to expose the entire VF BAR if migration
>  		 * is not supported or required as this cannot affect the ACC PF
> @@ -1268,122 +1268,33 @@ static struct hisi_qm *hisi_acc_get_pf_qm(struct pci_dev *pdev)
>  	return !IS_ERR(pf_qm) ? pf_qm : NULL;
>  }
>  
> -static size_t hisi_acc_get_resource_len(struct vfio_pci_core_device *vdev,
> -					unsigned int index)
> +static resource_size_t hisi_acc_get_bar_len(struct vfio_pci_core_device *vdev,
> +					    int bar)
>  {
>  	struct hisi_acc_vf_core_device *hisi_acc_vdev =
> -			hisi_acc_drvdata(vdev->pdev);
> +		container_of(vdev, struct hisi_acc_vf_core_device, core_device);
> +	resource_size_t len = pci_resource_len(vdev->pdev, bar);
>  
>  	/*
>  	 * On the old HW_ACC_MIG_VF_CTRL mode device, the ACC VF device
>  	 * BAR2 region encompasses both functional register space
>  	 * and migration control register space.
>  	 * only the functional region should be report to Guest.
> -	 */
> -	if (hisi_acc_vdev->drv_mode == HW_ACC_MIG_VF_CTRL)
> -		return (pci_resource_len(vdev->pdev, index) >> 1);
> -	/*
> +	 *
>  	 * On the new HW device, the migration control register
>  	 * has been moved to the PF device BAR2 region.
>  	 * The VF device BAR2 is entirely functional register space.
>  	 */
> -	return pci_resource_len(vdev->pdev, index);
> -}
> -
> -static int hisi_acc_pci_rw_access_check(struct vfio_device *core_vdev,
> -					size_t count, loff_t *ppos,
> -					size_t *new_count)
> -{
> -	unsigned int index = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
> -	struct vfio_pci_core_device *vdev =
> -		container_of(core_vdev, struct vfio_pci_core_device, vdev);
> -
> -	if (index == VFIO_PCI_BAR2_REGION_INDEX) {
> -		loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
> -		resource_size_t end;
> -
> -		end = hisi_acc_get_resource_len(vdev, index);
> -		/* Check if access is for migration control region */
> -		if (pos >= end)
> -			return -EINVAL;
> -
> -		*new_count = min(count, (size_t)(end - pos));
> -	}
> -
> -	return 0;
> -}
> -
> -static int hisi_acc_vfio_pci_mmap(struct vfio_device *core_vdev,
> -				  struct vm_area_struct *vma)
> -{
> -	struct vfio_pci_core_device *vdev =
> -		container_of(core_vdev, struct vfio_pci_core_device, vdev);
> -	unsigned int index;
> -
> -	index = vma->vm_pgoff >> (VFIO_PCI_OFFSET_SHIFT - PAGE_SHIFT);
> -	if (index == VFIO_PCI_BAR2_REGION_INDEX) {
> -		u64 req_len, pgoff, req_start;
> -		resource_size_t end;
> -
> -		end = hisi_acc_get_resource_len(vdev, index);
> -		req_len = vma->vm_end - vma->vm_start;
> -		pgoff = vma->vm_pgoff &
> -			((1U << (VFIO_PCI_OFFSET_SHIFT - PAGE_SHIFT)) - 1);
> -		req_start = pgoff << PAGE_SHIFT;
> -
> -		if (req_start + req_len > end)
> -			return -EINVAL;
> -	}
> -
> -	return vfio_pci_core_mmap(core_vdev, vma);
> -}
> -
> -static ssize_t hisi_acc_vfio_pci_write(struct vfio_device *core_vdev,
> -				       const char __user *buf, size_t count,
> -				       loff_t *ppos)
> -{
> -	size_t new_count = count;
> -	int ret;
> +	if (bar == VFIO_PCI_BAR2_REGION_INDEX &&
> +	    hisi_acc_vdev->drv_mode == HW_ACC_MIG_VF_CTRL)
> +		return len >> 1;
>  
> -	ret = hisi_acc_pci_rw_access_check(core_vdev, count, ppos, &new_count);
> -	if (ret)
> -		return ret;
> -
> -	return vfio_pci_core_write(core_vdev, buf, new_count, ppos);
> -}
> -
> -static ssize_t hisi_acc_vfio_pci_read(struct vfio_device *core_vdev,
> -				      char __user *buf, size_t count,
> -				      loff_t *ppos)
> -{
> -	size_t new_count = count;
> -	int ret;
> -
> -	ret = hisi_acc_pci_rw_access_check(core_vdev, count, ppos, &new_count);
> -	if (ret)
> -		return ret;
> -
> -	return vfio_pci_core_read(core_vdev, buf, new_count, ppos);
> +	return len;
>  }
>  
> -static int hisi_acc_vfio_ioctl_get_region(struct vfio_device *core_vdev,
> -					  struct vfio_region_info *info,
> -					  struct vfio_info_cap *caps)
> -{
> -	struct vfio_pci_core_device *vdev =
> -		container_of(core_vdev, struct vfio_pci_core_device, vdev);
> -
> -	if (info->index != VFIO_PCI_BAR2_REGION_INDEX)
> -		return vfio_pci_ioctl_get_region_info(core_vdev, info, caps);
> -
> -	info->offset = VFIO_PCI_INDEX_TO_OFFSET(info->index);
> -
> -	info->size = hisi_acc_get_resource_len(vdev, info->index);
> -
> -	info->flags = VFIO_REGION_INFO_FLAG_READ | VFIO_REGION_INFO_FLAG_WRITE |
> -		     VFIO_REGION_INFO_FLAG_MMAP;
> -	return 0;
> -}
> +static const struct vfio_pci_device_ops hisi_acc_vfio_pci_dev_ops = {
> +	.get_bar_len = hisi_acc_get_bar_len,
> +};
>  
>  static int hisi_acc_vf_debug_check(struct seq_file *seq, struct vfio_device *vdev)
>  {
> @@ -1578,11 +1489,11 @@ static const struct vfio_device_ops hisi_acc_vfio_pci_migrn_ops = {
>  	.open_device = hisi_acc_vfio_pci_open_device,
>  	.close_device = hisi_acc_vfio_pci_close_device,
>  	.ioctl = vfio_pci_core_ioctl,
> -	.get_region_info_caps = hisi_acc_vfio_ioctl_get_region,
> +	.get_region_info_caps = vfio_pci_ioctl_get_region_info,
>  	.device_feature = vfio_pci_core_ioctl_feature,
> -	.read = hisi_acc_vfio_pci_read,
> -	.write = hisi_acc_vfio_pci_write,
> -	.mmap = hisi_acc_vfio_pci_mmap,
> +	.read = vfio_pci_core_read,
> +	.write = vfio_pci_core_write,
> +	.mmap = vfio_pci_core_mmap,
>  	.request = vfio_pci_core_request,
>  	.match = vfio_pci_core_match,
>  	.match_token_uuid = vfio_pci_core_match_token_uuid,
> @@ -1694,6 +1605,9 @@ static int hisi_acc_vfio_pci_probe(struct pci_dev *pdev, const struct pci_device
>  		return PTR_ERR(hisi_acc_vdev);
>  
>  	hisi_acc_vdev->drv_mode = drv_mode;
> +	/* Only the migration ops hide the migration control registers */
> +	if (ops == &hisi_acc_vfio_pci_migrn_ops)
> +		hisi_acc_vdev->core_device.pci_ops = &hisi_acc_vfio_pci_dev_ops;
>  
>  	dev_set_drvdata(&pdev->dev, hisi_acc_vdev);
>  	ret = vfio_pci_core_register_device(&hisi_acc_vdev->core_device);

