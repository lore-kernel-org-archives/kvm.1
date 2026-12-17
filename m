Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501929;
	b=27/bDB1Pm3A14mR4k2H1V6Bdeq0ZBP8A5UQMh4FWtJU0LGozYV7USJ1SgwFq+mX+PNhO
	 lYkMAWIUuVjTeQi4yTmMgx7/Byt8SrBEdQ56XPvB2pQdN8m3xQVwUDigKbf1rU7BFIvnP
	 g3Ly+SrNtO1780Kh9LZ0+ylony489A/iiTuxBXJeooNwkcDfRhkX3cgIoWvrY2wz8oz1L
	 6yiwA8lLR6brauWGFHkJR9owvcgXCtfSdZQvQqfpjrQgDY4wWEKfpDPxZt1Qm+9l0kaEW
	 PZlYjg2AY2IWv+5eu3cBANtE+nja6WPNwEeKXQsvHEA9ZyFnNNXX7MwPXDxtGBcBIHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=fD+yNxpvVJPtnHtMySTWhkoWcfOvcrST4ULMSN/Fm2qEA4z9bnohUQkzz0nkjrlRiUd3
	 uffxO7RYWyGKwlpI4XITSwwtgRdo/Ep3aNdikrKZ2QRNCDWbP4ebXOFR1jR0lxBmnAMDq
	 NtsM8uwmAVYMNrS3w2D5ePQqSWg7EhBLxsqoy5z2wW4Md+az44JYjO17BYayIrv2gKLx9
	 mq5kNxSHm0acl87N7RDS4umGfUrp7BArDsWZ2HFbdz3qPnlD5vhiMMyMYnnRO0LAw2iXA
	 fJaHabWo6e+5N00SCELcGsDk2Z/FiFngStqMzaD/ikfKvwxVtqy6vZuZ7tKh7Q7nVWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C006606A32C
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C006606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49412eb1474so332094f8f.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=GVpxd4i3Zw9cf0XZeS15TCYj5ETymDSUlNXgmGbBbBaVwr9ccAqwk3jp7dn+RVtMOf
         F/c8p1o9vOXtUJ/2bLTXXqAaiI3ibCkB1bs3qY1pSlthXidfSjBrwaNuaFo/axRs8snI
         XWabtWwhN4/3YkoRhn2xw4s/IAD4ZbNdt/8f7oD+WQ4pQ0MZXvAbkQVo7HfTA0AUYI6L
         ibU2mMgOmpDOoQ3q8VDjJDNrW84AwPire/dDGx+hctehrwPfHY267KevSzl04Ay6t8vN
         VANKkryFFNxleRvTZJ2ZIyrogCBGZxmq94Pdn0bqgeBFiCf8Sn0Rck4bcoe+XTbt8Ihp
         yhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=YC7EsKLT81bx8ZSFJsB87XHaRKbGuI2JlYfJ/H7zvgpBqzH/keTAA6QcVzuXP3B1FN
         /JoV3tDLHlaGUmpg7087GwCxp5TouFS+0rPkpNgRVNsAH59h6JZSqkdV0AJwytBdiHtV
         3P02Tis1Ubk7dYivVIrn29hIjgR2gZ65TdVtb3nRf0lsVkm1QzJqpeGiflvrCVcNA31f
         wW8WvGPXIyoSZrbAf8EukDn708bxoTNjNCTg3wtBY9xm3twbTKp0q8X2PW9acCtEL1Xc
         9bvyqVE+aGhk7TzXw8D/VomPMdlFi/98To4i7hPOg+5IrHVblIWqX2H/YOKqV8ZkBhAT
         Rlmg==
X-Forwarded-Encrypted: i=1; AL+hErFyNHEwZlWa+XKlNywLDVn8tKA+lCnclxyj3jxiUYnsRqVZKU6giG0xJElyyJSmlH1oywM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJDqTQ/Lq9m2GueMSL/8bZcsg1EXpTN3DvZPAQxbzS6+y2yFXa
	tvX2IPxqNdO06XK1FdddjwZjRrwu6U22MXWRqNAmPuGa97qPrA/2mGcy
X-Gm-Gg: AZFdTZd5LM53kYMUVbewmYGfGzjfmveAbAsqv9eA3GZT274tMnxUdG5zO/F+Od1i7Sm
	68gvqz+6g2Y6j/od0j0vN/JIgV+hT0XghltLN+te4++wR51b/GsmBaCSBlg+NNlWVT4Qe9dGb/x
	8g4xdFTEPpb7zmMEtPRtetlg68wJiNrcIGQa7s3mOu9K3oOvvwDF/gbX0CPV3br91MXTW4SLr09
	KdtmH8MZYX6KtSouIjFbF+t1Sm6KGUvnPaXiejZK3sr3S/LpR2mZZzs/lOZJoPN8SFh7l+ZvtWk
	jTSGCoY5EYCaau8a7xL6F0g8jcuj23Fdl+2NcBYMJBr39ChmIULXguRmbhx5/CpQlIakOl37ceK
	pLGEjn6IblI2XbTrF3ufDflH3k6nkIB9onlKzjDK0I5Vyqlnja9VLJDMXI/oCozSHcMbpaHiNCs
	8Y+ibglfKmqYbgp7A7nOwTwFzyfHRILa77XOHx+JURsTEHa/BRDrZRAs98BBiuHtWttWCiSDXCe
	ZMXm12USah1HPqg3EFbAqP32seVGiEIoUuHYTMTHFubxrpY7IMZqTYAztQmAviF3OTl6raO9lpe
	IMDtYVVwdLrSg3yilxWwv75NwQFNzgEfrqQmw/Hs9T1+Im05nCaSjVahKWo6AwqFxyv++8X98PZ
	vgXcePzP2zWYztgqjC/jYyw7I9LQBUCQBwJmhjsyqpvvuF/w6awNWgySAEySSwq6+Nb/9vXiuly
	XS2jDx7IIsqzn2mg==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


