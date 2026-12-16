Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455121;
	b=4dNDmB2N5TD8sspfkkksdfM3YFsxAKasWIeOT70mnySY3nWp+Bi1AguXLZcTApN6q4j7
	 r/74KIFXqLFI2Ul892CaW7Zc6/H8ArnJcbAYf0Ax/5i8PPxICkg7tp9y+61c7FaUKv3A7
	 02hDsw2gWomRX+4QGBoJ6sC6v7FtJvipuzKt/DpxmV8sAJBHGTRv4EMY/Owcx+MJ+B0dZ
	 R0Am41Nhzw6Zs1mMprMgbbOlrMlViMmQua+gSjH7OyTAbsALanuL+liDWMXMSxcBfmXu2
	 BLAX3ie8WxJPMVDT1wZ6dBl9d7O8X4yj8VBTJ8cSlFO1qc8tnKwWEO78SeO/fBK+wew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455121;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1RXYcXa0rsHFFp/5gwgI2Ba6Uq+5UH5Rnage7rqtJoE=;
	b=JgSixZISw+AqOoImddqsoyeFIDCFiDq67rt5KCeTiBpqT+REL5niZlUvaXlUaF7On178
	 eys0AokauHXSMCMC+dwcEjB1ph/DPvSGYcGeYjUgUHXh8Ll+cR49ALBdTpxR5sncWpatQ
	 gM/d7to74HyiBvXKM4sH7iONxGQOqKFibjbjo+n2IDz7MgNSl2EYiKyTpmO3n1hWB+obo
	 hxjMfeKwzQTwyoBCC2XcY8qhYs2FGM58IpJaotVKq8odxnSNWYl5ZNTzB+H6g50485AbY
	 dnbsAOlDHRAcGnn4Tce3FmdOb7er8m8JEo6PjAwHJnjaC/stguHrlWhRCdCQ720O/zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=gY1WeSH0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LwxEp7rQ;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB8B606D9D0
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 21:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB8B606D9D0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=gY1WeSH0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LwxEp7rQ
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 57A721D00138
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 16:05:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 16:05:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797455117;
	 x=1797541517; bh=1RXYcXa0rsHFFp/5gwgI2Ba6Uq+5UH5Rnage7rqtJoE=; b=
	gY1WeSH02gfuwX+kQOQT56LObg80X9V/wf7jAh2IGdiX6mEKH0B1cvgMeAT+xA2W
	zRzytK0G1VPje/pQJH3dJ6rMkk2xnJlT3aJ9MlyggmPqrF6cl35WxmEwuCJz3XTm
	+hOmXjCCqA+z5JNMOZq3M6Ko3S/0j87ldiqYGnfISv8ZVLnOql60Eq3nRhdeWMW0
	Iv6moDDvkb0QqTfKB22+m0QijdvR7+IqfBlaX6cCmwjmns9fQh5nfdBfQG65XzsR
	LE84xqsT/zWt4hwfcMN3sz0Te56aLA6ZVI9r5OQ2PxaWSFE5vTD37lANNOtdC45J
	QO7zJ9FMNNHts2qn7lwq8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797455117; x=
	1797541517; bh=1RXYcXa0rsHFFp/5gwgI2Ba6Uq+5UH5Rnage7rqtJoE=; b=L
	wxEp7rQzdr1YGOE3JAbhRYeV6eaYa0edr1VkLtwChrY77tyvAhBgYY15W638soH6
	3sic/eWRkBzTWgjIa9+JYuvKummIC/MW6IG8AqJeDxxz0QYnxTw/nTBLYQnItPLX
	QPq6QnWXiAUWosZQTuyxgzRYrmhWMKqRH7y/VRKRbAz/L3t+67D1xbB1RrUdAlFr
	ZPCeqhUxV6q5Rjc/Kf6wgDi9Hc5XN6hoYNH63jmfETndUTw8sSB4hmhjBkGZ7rE+
	pkM8tiHWpCIAaeGs2oToD9FzATUq9gb4pyido89t3uTNkuYvF+E+tstom9HKwuWm
	cetSZi0hcvwtKouwSVvag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797455117; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:OpDpWgRarmUB1hq2SqEUxCl8+/iQRZb3T1iqWBJ6Dsf/CjO
	TKdM/GEBsYwyFhwMSnFRMnkij2PrsxXq2W3E9/IoRmeJvyJQac6a/A3s4OQgCvLH
	voNBOaswkQRyO2FyGmjf0zMFXVwyDQd1xqAfMdhR3gmPPNL0PuGrfu0AGx2bQUW8
	9d1bOlOptcXnmQlxvDltJQpY2XcEfLIVO2VzNiX89HFmXJhRzkM3jJkjSkVIR7E4
	m6lZqVg2i273YSXU/uVzP1xMapq289GH5e9bdG6GOvHfkZ/y2DTV7qCMCLo82ui4
	KSpW6dWz+lzRLkp7zzpvgbUIWOIGZ4hLtA/9UOQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3PTIK4cIoY7pw1AMetiYFGAHmMp4L64qKJEkrSZSXzo=:WcMdCZ+6qsZr5Q4RpjVbp3BaGrR3DKRw2IXGtU94+qI=;
X-ME-Sender: <xms:DP0ia5oZU6vD4R2FPKF3eBgQkXTorA-Ye-K7SK66MCE6rm8xLOr_3Q>
    <xme:DP0ia6AszRT5wip9_80aCx8vPPXi5JZqHWmNyrGHABasdapCNmxm7KZ_VnHY8Dhv2
    AB2xYV7SaqqIPfxM9CvQetJGjhGqzHI4qNWoVTQBPTNG5_ha0giW-4>
X-ME-Received: <xmr:DP0iayN5X5D4uAPl05vdynUoqfR8b-Y5oTy7TbhPMSJ6zzIBY6tqj3PgmWg7ig>
X-ME-Proxy-Cause: dmFkZTG0sV8VrLv5s98xaMQB8D9jL0HwONpPL9fCS9rccFtMWk+gmLFoQUXOO6nPyNfJLu
    r0NijysKR2txTFGr27STN13FZdBBmFYekMouQBK2vM8E6alMthddSUvx4MpqErsrGr3Ljt
    cOUq9Jlr6Zi7+K2PbV85MuDt5oGd5750SDfZv9Q+iSO7IXxLmKIFAMQ0plNIX3goRUk6Y0
    KWDXEKKlK4/l4rkaiXF3WGyY6fxMBddjwuSZ5NRQhM80yLs17DGNmRXK8XhjrVSaa2L3sL
    FTiGHTE4KFm2mOk7VYG/AREdGqZ9Olri5CZ0i9+p0l7PUqBHo8nLOmTwcp0Ieu8/Qxtdjj
    ZMloJZpYk2xuveQaRQA0/wJ8rsJ4ZqNE7wYp0Y4bnnQ4AEmsKLMqQ3a5vHdAIx0X5VA/Pi
    EGqah4f1M7U0YBRG/vY/J2piLKOswGyYSlNTRE9U8OJvhPLtebuxJuyE7cmWAZ0JxPoone
    XOyUpNxbn8ZtrsnWp158XsDeTo01xRZITgvB4T1UXdh1EtLb7KL/UoyoSjs3MRB2vbQHX5
    AqU+cDYl2GWSkZk2XQKXRSNNzyQNK2nv3NSK/CDU2xM66XptMETVD9cjgbih1kNmU5diHR
    OcXHOKvLvbFxdY3h6le2w5aAetdZn05vazI0tjEDyH0yH99PluVlgHfs5/yg
X-ME-Proxy: <xmx:DP0ia4CcGwYzKdNCxeBlK2vbvsFSbLjX9uI0cwLT3D18T0NWHkM_jQ>
    <xmx:DP0iaw_EJrjNcWz5s5zfUx0DB5-Q6GU1YfgXSWRLG6n9KWEfRHfxXg>
    <xmx:DP0ia5GoicYKSSHJi7q_MGbYyuYtMQWkzsI-9GDZzi9E3KCwdweLAA>
    <xmx:DP0ia3IZddiIiYbg8_5i1G19t5v-GwAZAzrdPFlrXYe_cImoUtKo8w>
    <xmx:Df0iaxBkRPA2bA_ZuWabcC5WGkegNleoG0v6H2cWqxYDwx9U4WCjYok6>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 16:05:14 -0500 (EST)
Date: Wed, 16 Dec 2026 14:04:43 -0700
From: Alex Williamson <alex@shazbot.org>
To: Simon Song <xinmengs@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, "Kevin Tian" <kevin.tian@intel.com>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Longfang Liu
 <liulongfang@huawei.com>, Shameer Kolothum <skolothumtho@nvidia.com>,
 Yishai Hadas <yishaih@nvidia.com>, Danilo Krummrich <dakr@kernel.org>, Zhi
 Wang <zhiw@nvidia.com>, Alok Kumar <alkumar@nvidia.com>, Manish Honap
 <mhonap@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>, Aniket Agashe
 <aniketa@nvidia.com>, Neo Jia <cjia@nvidia.com>, Kirti Wankhede
 <kwankhede@nvidia.com>, Surath Mitra <smitra@nvidia.com>, Krishnakant Jaju
 <kjaju@nvidia.com>, Alexandre Courbot <acourbot@nvidia.com>, John Hubbard
 <jhubbard@nvidia.com>, alex@shazbot.org
Subject: Re: [PATCH v2 0/2] vfio/pci: let a variant driver report the size
 of a BAR
Message-ID: <20261216140443.57a8c428@shazbot.org>
In-Reply-To: <20261211165300.3649359-1-xinmengs@nvidia.com>
References: <20261211165300.3649359-1-xinmengs@nvidia.com>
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

On Fri, 11 Dec 2026 08:52:56 -0800
Simon Song <xinmengs@nvidia.com> wrote:

> A variant driver may present a BAR smaller than the physical PCI
> resource. This series adds a callback to report the presented BAR size
> and converts hisi_acc_vfio_pci to use it.
> 
> The motivation is the nova-vgpu variant driver [1], whose framebuffer
> BAR size depends on the vGPU type assigned at open. The Rust binding for
> this callback is the last patch of [2]. The series is based on the next
> branch of the vfio tree.
> 
> Changes since v1 [3]:
> 
> * Cap the length that get_bar_len() returns at the PCI resource length
>   (Alex).
> * Disable mmap when a BAR is shortened to a size that is not page
>   aligned (Alex).
> * Document struct vfio_pci_device_ops in kerneldoc and drop the
>   page-size minimum for get_bar_len() (Alex).
> * Add the Fixes tag to the hisi_acc patch (Alex) and update a stale
>   comment that named the removed handlers.
> 
> [1] https://lore.kernel.org/r/20261204144900.286240-1-xinmengs@nvidia.com
> [2] https://lore.kernel.org/r/20261210154611.2648364-1-xinmengs@nvidia.com
> [3] https://lore.kernel.org/r/20261209025018.1786193-1-xinmengs@nvidia.com
> 
> Simon Song (2):
>   vfio/pci: let a variant driver report the size of a BAR
>   hisi_acc_vfio_pci: report the size of BAR2 through get_bar_len()
> 
>  .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 126 +++---------------
>  drivers/vfio/pci/vfio_pci_config.c            |   7 +-
>  drivers/vfio/pci/vfio_pci_core.c              |  20 ++-
>  drivers/vfio/pci/vfio_pci_dmabuf.c            |   2 +-
>  drivers/vfio/pci/vfio_pci_rdwr.c              |   5 +-
>  include/linux/vfio_pci_core.h                 |  26 ++++
>  6 files changed, 70 insertions(+), 116 deletions(-)
> 
> 
> base-commit: fc7e17f25a5c45af2d5b2e377d7766d5cec16e1c

Applied to vfio next branch for v7.5.  Thanks,

Alex
