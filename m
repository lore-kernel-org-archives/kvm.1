Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966736;
	b=UPyhsL99DpTf5qh4g7hD1ENUCe1zp9Z9eZ7lbejAR2+PrQchsNGLeyeQqbYMS37ZbTQc
	 7xtxm2GwTYemqznlQ0GmKoVwfUGglGvc/x7OfwWUUk6BTfTTIkZ9JdoJu9/hKbY3bC9+r
	 y4jXuawlhk+lvyz+kCxXlK0ZqWnOg16BUOq3nlI6MnANqq7V4lnVQHmB5GIW86JMpXUAc
	 UJ4TSwxYXqWiII0kRyb/bA4Lyf2WAz8dbWzTVJZN8A300/RlykgmPu6U9ei9dNAk6cQtQ
	 rF+deRb9Qv2YFqEMQDr8y2EiJpFDaK3j6g/oT/yd5iU9yYmEP0d5TNBFORUKqz+cAQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=A27IhC6CSAr0JkQ/Bzn1eZDixvMAfbUeVFGi9st8IjM=;
	b=MSFFPPXovns/lpA/lwvsbNr6yWXOba70rPKTHm/PKyEpklnwXyrFuC2R2VWcXsr0cQpU
	 TTC5Z+hEIrTL4d5zgwW3IugVDzjIVw9CxA1Xkr/rsmxdk/vEto0ySJUthdg4fFXJOHxC2
	 Ver94dVGyW6axVSarjDvvBZTszwN9X4YdfmkpMg79OpoOKAOxV7d3TOCRUuu9pFyDSP9N
	 8/H7s4e3sLhboDPnH11fO2Hha6j7Bg5x5LZi7jfLRWXUPalAYiKXB2GhWx0FmPz0dwWEZ
	 TgAEKX4M9LzkJ5nKy51SGGNJBueVYEH2x2v6WnIKX40XC4+P/b5jKQGb2x3jCqdoRGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugXH+FqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E82D606A338
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 19:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E82D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugXH+FqW
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3bee35a6c17so11340981fa.0
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 11:12:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797966735; cv=none;
        d=google.com; s=arc-20260327;
        b=pJWoDhvKLwoR3zzHuyDMg6hXz39h8Pmg9UXiJ7L0eb7f/3tTI2xPNUJ12mzAbGXySn
         YsJyjws6ZI4jWc50Gc54vHJGnZBDLTWhUR+dXXK9ywFaLPmELrgVRfBOXW0HqQXb6MEE
         NR2RaB+Rg3maWMo29NxkrnjVrEgDk8HUYq1jprMkO28hv36CRin2qSY568SGJrA6cbq/
         DWfmt7moeBqBEiKuPNFV5dI4t2IXzpUaCrHlaOB6DGsgmHtEfUEcKJXo6cSOaAUdpBrK
         dFwSNBj34Ps8kFcvgLplJI4OdTMAVmRzosd4UUib5bKrbsNOEAP5Rtllic7ew0dar3XU
         f/hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=A27IhC6CSAr0JkQ/Bzn1eZDixvMAfbUeVFGi9st8IjM=;
        fh=cbt4//fUrHvCBsZ6rhePD9fvR9aZPE8wiIB/T2E6Gp0=;
        b=XSU41poY2IUctLVNl5i8chUGJ5Mum16vVo1zlU7YbvRbkXhH7s10mIdgmF1kHygXxv
         SEV0WW1u37fktnT8Q5nF9Rs19oDfDuiYKxUY8fEqISC43NmFBADVtbk96y17wCMhTa/H
         A80c0XIUFdu9/WXufx+c0fRS1YVCPuGlbzKsegmkNoUhlIdMO6fAUtS6ZmZw8BS8Jh0F
         J8ZbCAPz18I2868+BtTdAaMx+x2nd5/Gpshr04vyh414oagHIjG2jvwycpe0yf1vv6NR
         b2HfkAqW44/sOWbjzMdQdf8VxfvLh0TIluuaVSbyfvV7tPPt3g+VlyOCAjG35bXZ0+4l
         pjUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966735; x=1798571535; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A27IhC6CSAr0JkQ/Bzn1eZDixvMAfbUeVFGi9st8IjM=;
        b=ugXH+FqWa0O0pjcFtuNXFf5Bt0XdHvn/06Mkl+dRrmalaqVZlWV7AxeE+bXSjikTmX
         V7k7IsWtC8S68kR69z36j2hb38y5qWoI82kHZosV8uJan1IwQVZ0oRiap2vq+Cd8RU+C
         5Fb9raAtpL2EyzjgtydUoUMf3QgErmkhlyH9BEcii49Y+uAD5AJuZN9sQWDTn2h/LI3c
         6QyjB9N4T+U0K6JvM9zVgd5ezpYcNls/EmgDioxUONK+tzt8yNJoXXk6QvMruCm73aSO
         2anWTRhVQor71ivOCKNcY9Kfd7ObgHPj1sIaUDYJMy+39+yEgchLpamUYUhV4GI/5QYP
         sSYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966735; x=1798571535;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A27IhC6CSAr0JkQ/Bzn1eZDixvMAfbUeVFGi9st8IjM=;
        b=I2a3dN5dgcE3/skdD4gsSwuSczHaAGZqKZiV+zxIo1m9nAZjSrTEwFQdILLTn3HZEI
         2TRYAlTOK5sbXnoxygoOShS4T7Ynz4BSl6enzYjI76QsfRQBA6r6GRTycnRDhl0/W7B3
         BwFSOxRLPAfrGL/BQ7cscTpR2e00wL6k/ggPkERxjt2lEC68i17+jFgey5n2a0HJzMqy
         XeYdoSSJ8C7X0O9LAISJApfyD8fSIUOjLupDhCTL+9jEWxz75iLWnuvVfxdCojajWryd
         DBG4oWg63alqZoP46KyzKv8bMd5r3p8mOLvK+NfPxXe/OHwX/QZlFhFfeaFdx5fmEKmU
         m/uw==
X-Forwarded-Encrypted: i=1; AL+hErHZkMHlzh0ovOltoiqAinetrOg1yuiQWEknylBJVZb4swjKeqKIOKUU1q9v1TXYNgrufkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsSXYBbGw46CwYKblYaMctKhAdfcuYKNylIm13KyEFFbzKWVhW
	czV8egJ7DcwKxLIx1pAx7nbLIyc9KCFfkD/HOT1CvOQdMFXvCtMh7QeY99Gw3RGmFrnwNZec5BB
	KR5XO7upXXhI11wRsDDWReB38kgT64cY=
X-Gm-Gg: AZFdTZc7QBK7T+2t8a4afQpC5Y8oSnaB3WHJwdYk1xzmHLYJdapYpA67dTZt1e3oZiI
	zKs0nku2G60qXHf9uhHIj/h+yVCVR3Vr9BhQwxOMXdfjhu5w63Ub/EFrHaVc/yXR5WGCsdSJIbx
	72Oqm/R98SzvONbfNl8nm25mP3kndrIfFQEITEF1atMm+Y9MwhM9pdwQqcN0E+YfeOqmNfLMimu
	KFN1yBRL2lcnxJCGz2wSY3W+Ii9ER5NCvifA7VXhYzqasCj17p64ooig2F9dHHZ4JLvFhqXYAqU
	70wQXt1hvUkfEne/WAtjIoRE64nagbsdT2QFdri6q+zEinQmZmnIyROEXpQjk6jjlc5lGyke5Bc
	+hNRiBI+ccaSt+WmVuDXH13dzXrgbVngaXa1NDRGNxw8B3PcKp79CscGgRZFEgQh2TLR2VMKhxk
	oK98wM9PPQ4ZRrewxmSmDnjCNOOgNJXZxkDeM=
X-Received: by 2002:a05:651c:e10c:10b0:3a9:decc:71d8 with SMTP id
 38308e7fff4ca-3c25472b784mr5154911fa.20.1797966734426; Tue, 22 Dec 2026
 11:12:14 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221030820.2624632-1-jameswidner2@gmail.com>
 <20261221030820.2624632-2-jameswidner2@gmail.com> <ff417391-c94a-8388-18dc-ad473708f99e@huawei.com>
In-Reply-To: <ff417391-c94a-8388-18dc-ad473708f99e@huawei.com>
From: James Widner <jameswidner2@gmail.com>
Date: Tue, 22 Dec 2026 14:12:03 -0500
X-Gm-Features: Aa3M54qg5GtvKYaBjutnIgXTh8i4dRyJFXTFTnHKZsRZAEroHzqJ2T1hye4oNtw
Message-ID: <CANY+HFf=5=tURnt7Bo=ayPVdHgh+4Yh4+mSLTCLDa4OJGx7C2Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] hisi_acc_vfio_pci: Only restore migration data that
 passed the match check
To: liulongfang <liulongfang@huawei.com>
Cc: Alex Williamson <alex@shazbot.org>, Jason Gunthorpe <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Giovanni Cabiddu <giovanni.cabiddu@intel.com>
Content-Type: text/plain; charset="UTF-8"

Hi Longfang,

Thank you for reading the patches so carefully.

> In `void hisi_acc_vf_disable_fd()`,
> a line `migf->match_done = false;` needs to be added.

You are right, I missed that. When the file is disabled its data is
dropped, so the result of the check should not outlive it. I've added
that in and sent a new patch through as v2.

James
