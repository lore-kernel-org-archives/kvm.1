Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436230;
	b=ePJNqkM5v0xTB+ZCOhJkAju0DhplYVBCubQu0u3B5raHMxUfpI34VQexSfzeDQvtnGVI
	 YrDGMSutBJ1SjVnmD2QlIJynzXm6vfVtpdK96N8q+AYQaITTBADwh2YMAomiUYZztUYXt
	 uFr4rvRbj+EWbAyM/NB4s1miN6Q75ej3S96kNLTETU9/p7ItJPMvU2vy+rXSW5ATNCc4t
	 3ng+fPdp5uJGLaPDyghLP+CuVbUWa7weikZi17FiwiYII5qMILT1JVySB98fXvCOdPyKd
	 ADu6xUX8kAJ9NLRJvPy5lybdEmJ8l2D4nEWkkTAIUuR6cp8uYzN5rpbBPaj7AY9gumw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436230;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mzAqyp+OKPu5KnkpeAIQtusTCF0EWHs90rXetUmGYis=;
	b=v5+1lS0XN2vTLxBq+8JtHdU4FgmblnG3LeNigPNHGB9p4pmiZUVux/SoJSnyTi/z7mFU
	 Ai+sqWWocBv/XMelh6h75rwVDLQ1h6X0RA8OBJaSswV73v6BGr+pdiOF775/h4mWiI1vW
	 nW82PpHk6xgKPDAhTlb23iX8emERZSTMG8zshdQ6OKaT3E5kjdIK3Ls2CSn2d3EWtfncR
	 mlLSF/OsVekmGGINQdymEJku10XQGv4he3dzDvEicPX4ych8aswqzkCKFd5caBLICKzrz
	 p7vfGvdY/c/AU9lkuu3gpS8cyNZcfHk43eAYocquKT56K8NQWio8xafsWky8T5APOdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=IzbsDVpc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pMlRtDlZ;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337B6606A6B3
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 15:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337B6606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=IzbsDVpc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pMlRtDlZ
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7173114001F2
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 10:50:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 10:50:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797436229;
	 x=1797522629; bh=mzAqyp+OKPu5KnkpeAIQtusTCF0EWHs90rXetUmGYis=; b=
	IzbsDVpcQ5Dji9dJ3TEQg5an32XSha+ej9nZ5Q4zYxBsBs+5IAhllrXekNAnkAsr
	gHO17WpIxVcKowvcz7w9v56Iqsx05pi6Qq3+LBVAdzXKwN4b8qCz2uh9ZUc1dgWK
	RSh7Gejt2o+1TNZM8tu4PmYdp7x2Tksv7z+TW1HI/oAYbXCHgs0U+ypVbMlKnwdb
	FTYy4860fiNiPkj65Q+9wez4aSzIRM1yq7Gwf0od1cPvhxnjcnk6E5kHRV5ks5h5
	OYn8ZV4STMvm22MXjcVDWbCySODQNZLbC1AoGbQJo0NvJNkuA00cmxz+cUfjcEzP
	sBXo1RrP3AqQOZLoovp4Vg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797436229; x=
	1797522629; bh=mzAqyp+OKPu5KnkpeAIQtusTCF0EWHs90rXetUmGYis=; b=p
	MlRtDlZJrIfP7xpRy27AW8Szf4O8xdA/L740iOTG7eSJgXxlYkMwjCav132w9jJ1
	JHOAHhGqZt5mkV9o6L+5IRjDUCWRzhj/578QR3ikiBP75liwiFEnDOwbBUrknOz8
	fO1YJyejKyjtVxT++/UDsRoYbV7LFKWIgU8R2F2Xw+5Q5PY3mFa5ORH5f7PGFu17
	MZuWCDmcgs+WNJbMp5ICp08e1pd2Hv19OK7i8NT607Cza9/pFyDsN4nsWRxhsBgr
	iMQsmlnmtZE5mXJg37W/aZx4uh5NpcFWuSgkjLN9eKCouR/KHaNdcyC7u/cbbdCK
	qRY1Rb6TsSFmDUlYy99nw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797436229; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:c3zLT01FQAtzkevkf5SmpfA08kucrUjsdEp+Q20Mzm+Lv5s
	/n1p66byPPGM5nWxPRVCdhBOESrp9XHPLv6hG5lG5N3CzQPDTTwtiYwiTzcAXFL1
	GLTZOOSTUzaIHJ4Ck1AQHJ+JhrBtd5HTOSJ/ohAP21aEAfypwMAN5GthYALITZS2
	V1dYJC0e8diiw9cJImQebVkFgh9HFRKu5ViIzJ4/5SvImVhFmJPGHv6Z/KT8w/T9
	PJImAlhuICL/4SJ4frCG1/wp52FlZHB1iF8TGnkWD9ONg0jOpbAsDM2Cd/YE3ayH
	0ojicLxoe4GqNTO4hXh4cRwHEfmVevQFV3heFUg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9TA+j8JcpS71wHukCPNMiHX6Px7TH12TfcFjLtvxu6s=:RY5/ynTN3P742dsMn4XGZgmfXpqFoajNjCaj5EbYD1w=;
X-ME-Sender: <xms:RbMia7W7Q5ADGIMRTGaj094aS7WFx1-2Iig3dGOgp6Y85wyRVnt3EA>
    <xme:RbMia7CBKfrLfgrZTe57OeRs0GWTTl2IECRUCktEfJYFImn9B_JebbFe7Y41Rjt4a
    8SN1yLRGF5kAyL5lKumoKp0g3lTWzeefdvGoE_7o4hRQn6ghCsURQ>
X-ME-Received: <xmr:RbMia0xg7jCuK81dFlycgtqfeTmjRqQrY5QC_pDqCMiV-Zb3-fYBKyFJU_W-xw>
X-ME-Proxy-Cause: dmFkZTEAkf1P/2PWt/p0GO7c2gnrTd0IUMTOz8d7HSSo1jrTienhJtjphuQGmSyQ4MovoR
    QIAy8YeRjykuKIIgP2YQLgHAuf+jLE4eE9mLOo5sSG3ZyQJEaTMmLYZL4UCT06/X/Wd0dW
    qQON8XI+75JKakNb93oYaOMBIaJhLe68MXh7IMJqo6qvcNiaBQusxBg5GHJ/BIgF2ThV7V
    7DaWooqsAzl316PvxzpcS8OyakZieeRZicLkUs7oe8IAlFYYwR29gvZ7HqCQmwNk2g5u7C
    4U4AXwzVB7eimARJEdQC1ZksQpRGeQ2RDM4GOcUFhQXhPmrUMPA7GiT5/sgiw1OJJmfPZi
    maYrrtZ9HDdJ6OrdCrF5X/OamIcGriWtibqsKc3huZXEHJQGe58HoHggNzPx9DC0kyGB++
    fWYZ5etOWkDv3ObGx9lr4+OauX2etTDh48qkhPVkZEX0wLGwelPT9ZV/3S96hC2JwvUIAh
    ltROAsqgJryAfy27hW3XAs9BrGaVsyvkTvztCge1ezHfNQpPlw2cAv7YgXm2BmC/nlTAz0
    d4tOSSO5MHtcA9jRBPtwdszqpKPyc6wNw8DXpVVbulMsIeXmS2Yh3tTOkoy7ZnIbzOUwkr
    +IWQV9kVkPouPLNKlztxcBR7S5iVsm48qMlUBdzMVplJnPoeQf61hXP3/t/Q
X-ME-Proxy: <xmx:RbMiawDM3Zb3oKLeeGu7Uk9HGXMyY9JY3-KaxngqjJoCaR8ykH0lKw>
    <xmx:RbMia5ZXGfxs6IdsLZNxPn4zt1cTOTCjr-4OBUny0mgZZEQS1aM5pA>
    <xmx:RbMiawiQVPj9duXPVLmBTNIEayFNZLWSKFxIsdd-3T8AidFge9NiBg>
    <xmx:RbMiaz6Nm9q8SjS4q7y2yQfvBJJgBV2HUXaIC3ca5NBlzxRKg3thHw>
    <xmx:RbMia8AefROqOsW-akldo3MqNVBzbLrlKLjSTDq17cOBUjc4dyWvSeAH>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 10:50:28 -0500 (EST)
Date: Wed, 16 Dec 2026 08:50:27 -0700
From: Alex Williamson <alex@shazbot.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: kvm@vger.kernel.org, alex@shazbot.org
Subject: Re: [PATCH v2] vfio/pci: Skip the reset on open after a reset on
 release
Message-ID: <20261216085027.7bfbf22b@shazbot.org>
In-Reply-To: <20261216-feat-vfio-pci-open-reset-v2-1-5941e306ddb5@linux.dev>
References: <20261216-feat-vfio-pci-open-reset-v2-1-5941e306ddb5@linux.dev>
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

On Wed, 16 Dec 2026 02:27:42 -0500
Qiliang Yuan <qiliang.yuan@linux.dev> wrote:

> vfio_pci_core_enable() resets the function when a user opens the
> device, and vfio_pci_core_disable() resets it again and restores the
> state saved at open when the user releases it.
> 
> When the reset on release succeeds, the device stays bound to vfio-pci
> with no user until the next open, which resets it once more. A function
> level reset alone waits 100 ms, so restarting a VM or a userspace driver
> pays for a second reset of every assigned device, although nothing has
> used the device since the first one.
> 
> Remember a successful reset on release and skip the reset on the next
> open. The reset on release bypasses the driver's reset_prepare() and
> reset_done() callbacks, so only remember it for drivers without them,
> and only when the device is alone in its IOMMU group, has no VFs
> enabled and no other device in its dev_set is open. Set the mark under
> the device lock that AER error reporting holds, and clear it when an
> error is reported, VFs are configured, another device in the dev_set is
> opened or the system prepares to sleep.
> 
> Opening an emulated 82576 PF with vfio-pci through iommufd on a 32 vCPU
> VM, median of the per-round medians of 10 iterations over 3 rounds of
> each module, range of the per-round medians in parentheses:
> 
>   step                 before (ms)          after (ms)           change
>   bind to iommufd      160.1 (159.2-160.7)   36.4 (36.2-36.8)    -77.3%
>   open, reset, close   408.0 (407.8-408.3)  285.2 (279.0-287.8)  -30.1%
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
> V1 -> V2:
> - Don't skip the reset for drivers with reset_prepare() or reset_done()
>   callbacks, which the reset on release bypasses (Sashiko review)
> - Don't mark devices after a bus reset, so a device that was never
>   opened still sets reset_works on its first open (Sashiko review)
> - Only mark a device that is alone in its IOMMU group, has no VFs
>   enabled and no other open device in its dev_set, and clear the mark
>   when another device in the dev_set is opened (Sashiko review)
> - Clear the mark on SR-IOV configuration and before system sleep
>   (Sashiko review)
> - Set the mark under the device lock to serialize against AER error
>   reporting (Sashiko review)

This is a performance optimization with growing complexity and various
sashiko warnings to evaluate.  It's days before the v7.5 merge window
opens.  Please propose again for v7.6 in the new year.  Thanks,

Alex

> 
> v1: https://lore.kernel.org/r/20261215-feat-vfio-pci-open-reset-v1-1-8de5a1d7ce61@linux.dev
> ---
>  drivers/vfio/pci/vfio_pci.c      |  8 +++++
>  drivers/vfio/pci/vfio_pci_core.c | 77 ++++++++++++++++++++++++++++++++++++----
>  include/linux/vfio_pci_core.h    |  9 +++++
>  3 files changed, 88 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci.c b/drivers/vfio/pci/vfio_pci.c
> index e7c012febe912..6fd49a4a29a89 100644
> --- a/drivers/vfio/pci/vfio_pci.c
> +++ b/drivers/vfio/pci/vfio_pci.c
> @@ -237,7 +237,15 @@ static int __maybe_unused vfio_pci_pm_resume(struct device *dev)
>  	return vfio_pci_core_runtime_resume(vdev);
>  }
>  
> +static int __maybe_unused vfio_pci_pm_prepare(struct device *dev)
> +{
> +	struct vfio_pci_core_device *vdev = dev_get_drvdata(dev);
> +
> +	return vfio_pci_core_pm_prepare(vdev);
> +}
> +
>  static const struct dev_pm_ops vfio_pci_pm_ops = {
> +	.prepare = pm_sleep_ptr(vfio_pci_pm_prepare),
>  	SET_RUNTIME_PM_OPS(vfio_pci_pm_suspend, vfio_pci_pm_resume, NULL)
>  };
>  
> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index fcbb2da860e2a..f8184c83071d0 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -538,6 +538,51 @@ int vfio_pci_core_runtime_resume(struct vfio_pci_core_device *vdev)
>  EXPORT_SYMBOL_GPL(vfio_pci_core_runtime_resume);
>  #endif /* CONFIG_PM */
>  
> +/* Firmware or a resume path may change the device state during sleep. */
> +int vfio_pci_core_pm_prepare(struct vfio_pci_core_device *vdev)
> +{
> +	WRITE_ONCE(vdev->reset_done, false);
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(vfio_pci_core_pm_prepare);
> +
> +static int vfio_pci_count_dev(struct device *dev, void *data)
> +{
> +	(*(unsigned int *)data)++;
> +	return 0;
> +}
> +
> +/*
> + * A reset on release can stand in for the reset on the next open only if
> + * nothing touches the device in between.  It bypasses the driver's
> + * reset_prepare() and reset_done() callbacks, so it can't be used for
> + * drivers that have them.  It also can't be used with VFs enabled or
> + * while another device in the dev_set or the IOMMU group may be open.
> + */
> +static bool vfio_pci_reset_reusable(struct vfio_pci_core_device *vdev)
> +{
> +	struct pci_dev *pdev = vdev->pdev;
> +	const struct pci_error_handlers *err_handler = pdev->driver->err_handler;
> +	struct iommu_group *group;
> +	unsigned int count = 0;
> +
> +	if (err_handler &&
> +	    (err_handler->reset_prepare || err_handler->reset_done))
> +		return false;
> +
> +	if (pci_num_vf(pdev) ||
> +	    vfio_device_set_open_count(vdev->vdev.dev_set) > 1)
> +		return false;
> +
> +	group = iommu_group_get(&pdev->dev);
> +	if (!group)
> +		return false;
> +	iommu_group_for_each_dev(group, &count, vfio_pci_count_dev);
> +	iommu_group_put(group);
> +
> +	return count == 1;
> +}
> +
>  /*
>   * Eager-request BAR resources, and iomap them.  Soft failures are
>   * allowed, and consumers must check the barmap before use in order to
> @@ -577,6 +622,7 @@ static void vfio_pci_core_map_bars(struct vfio_pci_core_device *vdev)
>  
>  int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
>  {
> +	struct vfio_pci_core_device *cur;
>  	struct pci_dev *pdev = vdev->pdev;
>  	int ret;
>  	u16 cmd;
> @@ -595,12 +641,23 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
>  	if (ret)
>  		goto out_power;
>  
> -	/* If reset fails because of the device lock, fail this path entirely */
> -	ret = pci_try_reset_function(pdev);
> -	if (ret == -EAGAIN)
> -		goto out_disable_device;
> +	/*
> +	 * Skip the reset if the device was reset when its previous user
> +	 * released it. If reset fails because of the device lock, fail this
> +	 * path entirely.
> +	 */
> +	if (!READ_ONCE(vdev->reset_done)) {
> +		ret = pci_try_reset_function(pdev);
> +		if (ret == -EAGAIN)
> +			goto out_disable_device;
> +
> +		vdev->reset_works = !ret;
> +	}
>  
> -	vdev->reset_works = !ret;
> +	/* This device may now touch the others in its dev_set. */
> +	list_for_each_entry(cur, &vdev->vdev.dev_set->device_list,
> +			    vdev.dev_set_list)
> +		WRITE_ONCE(cur->reset_done, false);
>  	pci_save_state(pdev);
>  	vdev->pci_saved_state = pci_store_saved_state(pdev);
>  	if (!vdev->pci_saved_state)
> @@ -781,8 +838,12 @@ void vfio_pci_core_disable(struct vfio_pci_core_device *vdev)
>  		if (bridge && !pci_dev_trylock(bridge))
>  			goto out_restore_state;
>  		if (pci_dev_trylock(pdev)) {
> -			if (!__pci_reset_function_locked(pdev))
> +			/* The device lock serializes this against AER. */
> +			if (!__pci_reset_function_locked(pdev)) {
>  				vdev->needs_reset = false;
> +				WRITE_ONCE(vdev->reset_done,
> +					   vfio_pci_reset_reusable(vdev));
> +			}
>  			pci_dev_unlock(pdev);
>  		}
>  		if (bridge)
> @@ -2319,6 +2380,8 @@ pci_ers_result_t vfio_pci_core_aer_err_detected(struct vfio_pci_core_device *vde
>  {
>  	struct vfio_pci_eventfd *eventfd;
>  
> +	WRITE_ONCE(vdev->reset_done, false);
> +
>  	rcu_read_lock();
>  	eventfd = rcu_dereference(vdev->err_trigger);
>  	if (eventfd)
> @@ -2337,6 +2400,8 @@ int vfio_pci_core_sriov_configure(struct vfio_pci_core_device *vdev,
>  
>  	device_lock_assert(&pdev->dev);
>  
> +	WRITE_ONCE(vdev->reset_done, false);
> +
>  	if (nr_virtfn) {
>  		mutex_lock(&vfio_pci_sriov_pfs_mutex);
>  		/*
> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index 2f3fa2787737a..258021e69f22a 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h
> @@ -133,6 +133,7 @@ struct vfio_pci_core_device {
>  	bool			disable_vga:1;
>  	/* Flags modified at runtime - dedicated storage unit */
>  	bool			needs_reset;
> +	bool			reset_done;
>  	bool			pm_intx_masked;
>  	bool			pm_runtime_engaged;
>  	bool			sriov_active;
> @@ -261,6 +262,7 @@ int vfio_pci_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
>  
>  int vfio_pci_core_runtime_suspend(struct vfio_pci_core_device *vdev);
>  int vfio_pci_core_runtime_resume(struct vfio_pci_core_device *vdev);
> +int vfio_pci_core_pm_prepare(struct vfio_pci_core_device *vdev);
>  pci_ers_result_t vfio_pci_core_aer_err_detected(struct vfio_pci_core_device *vdev);
>  
>  /*
> @@ -284,7 +286,14 @@ static int __maybe_unused name##_pm_resume(struct device *dev)                \
>  									      \
>  	return vfio_pci_core_runtime_resume(&drvdata->member);                \
>  }                                                                             \
> +static int __maybe_unused name##_pm_prepare(struct device *dev)               \
> +{                                                                             \
> +	drv_type *drvdata = dev_get_drvdata(dev);                             \
> +									      \
> +	return vfio_pci_core_pm_prepare(&drvdata->member);                    \
> +}                                                                             \
>  static const struct dev_pm_ops name##_pm_ops = {                              \
> +	.prepare = pm_sleep_ptr(name##_pm_prepare),                           \
>  	SET_RUNTIME_PM_OPS(name##_pm_suspend, name##_pm_resume, NULL)         \
>  };                                                                            \
>  static pci_ers_result_t name##_aer_err_detected(struct pci_dev *pdev,         \
> 
> ---
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
> change-id: 20261215-feat-vfio-pci-open-reset-d1afaac4f01c
> 
> Best regards,

