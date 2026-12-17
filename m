Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502663;
	b=BvojTtjjQhJWyy9q6ov4ezQgW0X++XpG8ok+Ij7+oChIJ1eaVgB3LNGyZdHNOaR2wz4G
	 G38BoRnRSrP5yZX3dP/48GfyGzSThZGUNwPVwoP+olP8YOh8f29FnsF6/Vc/cxyqkqxh0
	 AIe3Sn6YD8WUeE6OnsOK4Bruz0ch/10gn2Npq/Fz3mSmVDWKDdUufX6tBqryWRpVhl9g3
	 hnnOSSkO2mZCsVOJtib6UVaYb/wai7OLu3LGqkd+rHV84caxihBZG3iWxF077S57QLZkr
	 BP8HJtguUUEV4p7nE/sGHFTM6IR/Jz7ThRC4xBbsn/ZRfly1NdxoXuawrt552ieN19Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=zKXCkoCjOP5qXL2BnDlIw66+QsvdKn/Jw9I8LBkNLBZlzYXrv/v+upktIKsQYdvsUAQX
	 tEOomb5wbEXYSiXqHWDBr9kBXRd3myY7oG7YdER/cjgaex6ECyl6YeFNsaC/2afpccdSw
	 HZ4XJB2f7hvOcVlcJBnSAz9EVi56jXNdEDo1v4bg7r6OqIf3PYMbYsE1orgBjug7Mh0G2
	 QkPi5RdmvjOFktYzKB15eQz8tAg7UQ+AsHfuVQkL+JCEjEYMmI8xFKrI3AOlbJkxCvonp
	 REB5oxfd+qzvSWTjAmkSxV1NaPZrgQ51G9BViiwf5UhTexIwlTbuA2IKlfxENWfnMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292D8606A33A
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 10:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 292D8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so301832f8f.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=akrsb+gr06cji4HlwaufoKzCDlixBFfku6Fxlwn/cEc3IUIR8IgO+zZZo+JsozhLEQ
         aSi+QWgXCIjhhVMebLdhmXqDf0ObmfhmCAU85uJ7sTY8bXNPH7/z6QvwuijDTyrN9dpS
         WU72YjLx2DgV4yL9ugF5rq9x0zePbm7/LAH+yISMcXR5lJPHIMWZqPaMRvr8e0pdWv9D
         0ryHYvlbZ8F5Lv9wA+IsuO+xYgJRJkf0kW4vyZKrg76G8uLaLibf6paccDu6hM0JvQVU
         rUJF3S58FaAx4Sc6nu5W/bP2sFID8AD7/2iGPkyccrcfgCX+4dleIlGQixz+9+B1b/3z
         bJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=Je9rUpW9amiQ7x2qrtglu3j8hIid5iy6QCfdtyg+3zt0EqD7fQ9FhfAK0FZPnreFsq
         dsZPz+ToFceViFxgu4N8eNNR8+DK3Rqb/iWz10cjlBbTN9AybxxXRb9PLIoGQ3yVjinO
         Lzc5oPkkBSJ2ui9wu8OIz72MkzqWP3FSL/Eq9SUQjVyG2bN/6CAfpUHplkAmWm6UVGod
         1RAc3UsM9NUi6b2wBlUyFo7RfNEH+3yhzKF7WM4Ad3P/h2vYFo24jLENGETIiWtU1Q+/
         TU3lS1qE7crbAYBnazHYWWHBAVbYO2t9eLRveb5PLu5y8ejjOqR9i8TOVlljZWAga8Mf
         L2Iw==
X-Forwarded-Encrypted: i=1; AL+hErFGvbruW85jqrNFDHhUW8N8VB+lfcfQ+zuOvQlMuAMfS8pUxmQUekMfcHmD53fY3HSEUMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2nwv1YDtsLWGpk/Vcok3pX744EnxPsA1mm/5Kq2vVc3aO63Oz
	XPgsEiXUniNVcvR0kpTRfRO8hyEQumKTVbzde8jxUExhG5wS08I+Yw5v
X-Gm-Gg: AZFdTZdsfh6vjpDP343lDrQcKFO1chr6sJXAlLBphqt/8p2ycVHguCtEsJ84pCo3My7
	BV8Up9Hpg8Rc7LPHdGZG3qujChIdC3HjwMvKd+owXdd5wKBvk5k5MyUtFxOJFCbbfuycHdGYlN1
	tntFpJ+6gByiN1Jgxl9PuRRGgvYrJFf5CxFPXQ3cx+7/roe3qGnqreAFcMzbTxgwi2t7QjNI8py
	Ex73RzmTUjW0jtP5gtw8m4m5fIdwO3wp5nF085Oy8O/wVBLfdxvaY0ppgxsDd5omfh7hkEdbDC4
	pUJaZtKw/GtVQDVnBVP87yCVrxmEuEQXbRA7kM6D7hGFHde1l6K/A9om5mRFW/yKroiCQtcIe2R
	APYmNHvhbd0anYNZh53Mt4SCML36OrUyBT+yTohZWOzzo4W/GVnfQ4/+jyxFwW+WCydaie4YQfb
	W9jiD0rz33hhCxG/kYXvY1joEldairo0SKeGdARABICE/QOhG5aV9jrDVv5aJigZg4AZrCzeRtl
	azzuEUrNj4fb5GL/vpMi8Q0nrjMIarzBMCjzfIPmM5wywUOspWCFnoitceh8MF1E7mrVHsProvE
	SxGyazMm4yGc7e3VJ5CalU/tTRyTTiLiRwYetF5Yj3OpmhYAvsqznqycXxU3Wnm5V5UMlh0/0Ii
	92yW/NNj6bjNjlm8UkRbZ97c/gWZE1a7/39G+YwBwX41xw4vhAQ3JwKk7YVqSUyXACkAPED7v3B
	xDGGl1GyWkwMX4Rw==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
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
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

